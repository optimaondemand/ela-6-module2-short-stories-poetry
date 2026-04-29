<#
.SYNOPSIS
    Deploys Module 2 HTML pages to Canvas LMS via the Canvas API.

.DESCRIPTION
    Reads every .html file in the pages/ folder and creates (or updates) a
    corresponding Canvas Page in the specified course. Pages are titled from
    the file's <title> tag if present, otherwise from the filename.

.PREREQUISITES
    - Canvas API token with Teacher or Designer role in the target course
    - Canvas course ID (found in the course URL: .../courses/XXXXXX)

.USAGE
    # Option 1 — set environment variables before running:
    $env:CANVAS_TOKEN   = "your-api-token"
    $env:CANVAS_COURSE_ID = "123456"
    $env:CANVAS_BASE_URL  = "https://yourschool.instructure.com"
    .\deploy-to-canvas.ps1

    # Option 2 — pass parameters directly:
    .\deploy-to-canvas.ps1 -Token "your-token" -CourseId "123456" -BaseUrl "https://yourschool.instructure.com"

.NOTES
    - The script uses the Canvas Pages API endpoint:
        PUT /api/v1/courses/:course_id/pages/:url
      which creates the page if it does not exist, or updates it if it does.
    - Page URL slugs are derived from the filename (lowercase, hyphens).
    - HTML content is URL-encoded before transmission (required by Canvas API
      when sending application/x-www-form-urlencoded — do NOT use ConvertTo-Json
      for HTML payloads as it corrupts them into {"value":"..."} objects).
    - Run the script again at any time to re-deploy updated files.
#>

param(
    [string]$Token   = $env:CANVAS_TOKEN,
    [string]$CourseId = $env:CANVAS_COURSE_ID,
    [string]$BaseUrl  = $env:CANVAS_BASE_URL
)

# ── Validation ────────────────────────────────────────────────────────────────
if (-not $Token)    { Write-Error "CANVAS_TOKEN is required. Set the env variable or pass -Token."; exit 1 }
if (-not $CourseId) { Write-Error "CANVAS_COURSE_ID is required. Set the env variable or pass -CourseId."; exit 1 }
if (-not $BaseUrl)  { Write-Error "CANVAS_BASE_URL is required (e.g. https://school.instructure.com)."; exit 1 }
$BaseUrl = $BaseUrl.TrimEnd('/')

# ── Helpers ───────────────────────────────────────────────────────────────────
function Get-PageTitle($content, $filename) {
    # Try to extract a title from <!-- Page Title: ... --> comment
    if ($content -match '<!--\s*Page Title:\s*(.+?)\s*-->') { return $Matches[1] }
    # Fallback: humanize the filename
    $name = [System.IO.Path]::GetFileNameWithoutExtension($filename)
    $name = $name -replace '-', ' '
    $name = (Get-Culture).TextInfo.ToTitleCase($name)
    return $name
}

function Publish-CanvasPage($title, $htmlContent, $pageUrlSlug) {
    $apiUrl = "$BaseUrl/api/v1/courses/$CourseId/pages/$pageUrlSlug"
    $headers = @{ Authorization = "Bearer $Token" }

    # URL-encode the HTML body — Canvas requires form-encoded HTML, not JSON
    $encodedTitle   = [System.Uri]::EscapeDataString($title)
    $encodedContent = [System.Uri]::EscapeDataString($htmlContent)
    $body = "wiki_page[title]=$encodedTitle&wiki_page[body]=$encodedContent&wiki_page[published]=false&wiki_page[editing_roles]=teachers"

    try {
        $response = Invoke-RestMethod -Uri $apiUrl -Method Put `
            -Headers $headers `
            -ContentType "application/x-www-form-urlencoded" `
            -Body $body
        return @{ Success = $true; PageUrl = $response.html_url }
    } catch {
        return @{ Success = $false; Error = $_.Exception.Message }
    }
}

# ── Discover HTML files ───────────────────────────────────────────────────────
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$pagesDir  = Join-Path $scriptDir "pages"

if (-not (Test-Path $pagesDir)) {
    Write-Error "pages/ directory not found at: $pagesDir"
    exit 1
}

$htmlFiles = Get-ChildItem $pagesDir -Recurse -Filter "*.html"
Write-Host ""
Write-Host "Canvas Page Deployment — Module 2: Short Stories and Poetry" -ForegroundColor Cyan
Write-Host "Course ID : $CourseId" -ForegroundColor Gray
Write-Host "Base URL  : $BaseUrl" -ForegroundColor Gray
Write-Host "Files     : $($htmlFiles.Count) HTML pages found" -ForegroundColor Gray
Write-Host "Pages will be created as UNPUBLISHED drafts. Publish manually in Canvas." -ForegroundColor Yellow
Write-Host ""

$results = @()

foreach ($file in $htmlFiles) {
    $content   = Get-Content $file.FullName -Raw -Encoding UTF8
    $title     = Get-PageTitle $content $file.Name

    # Build a URL slug: relative path from pages/, replace slashes and dots with hyphens
    $relPath   = $file.FullName.Replace($pagesDir, '').TrimStart('\').TrimStart('/')
    $slug      = $relPath -replace '[\\\/]', '--' -replace '\.html$', '' -replace '[^a-zA-Z0-9\-]', '-'
    $slug      = $slug.ToLower() -replace '-+', '-'

    Write-Host "Deploying: $relPath" -NoNewline
    $result = Publish-CanvasPage $title $content $slug

    if ($result.Success) {
        Write-Host " ✓" -ForegroundColor Green
        $results += [PSCustomObject]@{ File = $relPath; Status = "OK"; Slug = $slug; Url = $result.PageUrl }
    } else {
        Write-Host " ✗ $($result.Error)" -ForegroundColor Red
        $results += [PSCustomObject]@{ File = $relPath; Status = "FAILED"; Slug = $slug; Error = $result.Error }
    }
}

# ── Summary ───────────────────────────────────────────────────────────────────
$ok     = ($results | Where-Object { $_.Status -eq "OK" }).Count
$failed = ($results | Where-Object { $_.Status -eq "FAILED" }).Count

Write-Host ""
Write-Host "────────────────────────────────────────" -ForegroundColor Gray
Write-Host "Deployment complete: $ok succeeded, $failed failed" -ForegroundColor $(if ($failed -eq 0) { "Green" } else { "Yellow" })

if ($failed -gt 0) {
    Write-Host ""
    Write-Host "Failed pages:" -ForegroundColor Red
    $results | Where-Object { $_.Status -eq "FAILED" } | ForEach-Object {
        Write-Host "  $($_.File) — $($_.Error)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. In Canvas, open your course and go to Pages."
Write-Host "  2. Review each page — all pages are created as UNPUBLISHED drafts."
Write-Host "  3. Fill in all [Teacher: insert ...] placeholders before publishing."
Write-Host "  4. Add pages to your Module in the correct order (see README.md)."
Write-Host "  5. Add Canvas Quizzes manually using the files in canvas-quizzes/."
Write-Host ""
