# ELA 6 — Module 2: Short Stories and Poetry
## *What If the Author Is Wrong?*
**Optima Academy Online · 6th Grade ELA · Quarter 1 · Unit 2 · 4 Weeks**

---

### Module Overview

Students read three texts — a comic narrative poem, a villanelle of grief, and a moral fable — then argue against one author's central claim in a 2-page fictional dialogue. The essential question throughout: *Can an author's message be wrong?*

| Week | Text | Central Claim to Dispute |
|------|------|--------------------------|
| 1 | "The Tale of Custard the Dragon" — Ogden Nash (1936) | True heroes are known by their actions, not their bragging |
| 2 | "Do Not Go Gentle into That Good Night" — Dylan Thomas (1947) | A good life is one where you fight to the end, refusing decline |
| 3 | "The Golden Touch" — Nathaniel Hawthorne (1851) | Happiness comes from having less; true joy lies in simplicity |
| 4 | Writing Week | Module Project: *Dear Author, I Disagree* |

**Module Project:** A 2-page fictional dialogue between the student and one of the three authors, arguing against the author's central claim with textual evidence. (20 pts)

**Module Total: 335 pts**

---

### Repository Structure

```
canvas-module/
├── pages/
│   ├── m365-guide.html                    — Pinned in every module
│   ├── module-organizer-instructions.html — Module organizer setup
│   ├── week1/
│   │   ├── 1.01-listening-reading.html
│   │   ├── 1.02-poetic-techniques.html       (paired: Annotated Poem, 20 pts)
│   │   ├── 1.03-evaluate-message.html
│   │   ├── 1.04-grammar-nouns.html
│   │   ├── 1.05-grammar-titles.html
│   │   ├── vr-1a-vocab-spelling.html         (15 pts)
│   │   └── vr-1b-friday-workshop.html        (20 pts)
│   ├── week2/
│   │   ├── 2.01-intro-good-night.html
│   │   ├── 2.02-villanelle-form.html          (paired: Annotated Poem, 20 pts)
│   │   ├── 2.03-evaluate-good-night.html
│   │   ├── 2.04-grammar-verbs.html
│   │   ├── 2.05-grammar-apostrophe.html
│   │   ├── vr-2a-vocab-spelling.html          (15 pts)
│   │   └── vr-2b-friday-workshop.html         (20 pts)
│   ├── week3/
│   │   ├── 3.01-intro-golden-touch.html
│   │   ├── 3.02-golden-touch-reading.html     (paired: Oral Narration, 15 pts)
│   │   ├── 3.03-evaluate-golden-touch.html
│   │   ├── 3.04-grammar-adjectives.html
│   │   ├── 3.05-grammar-complex-sentences.html
│   │   ├── vr-3a-vocab-spelling.html          (15 pts)
│   │   └── vr-3b-counter-argument-workshop.html (30 pts)
│   └── week4/
│       ├── 4.01-organizing-project.html       (paired: Project Organizer, 10 pts)
│       ├── 4.02-begin-drafting.html            (paired: Draft 1, 10 pts)
│       ├── 4.03-strengthen-draft.html          (paired: Draft 2, 10 pts)
│       ├── 4.04-grammar-transitions.html
│       ├── 4.05-grammar-quoting.html
│       ├── vr-4a-solo-rhetoric-workshop.html   (20 pts)
│       └── vr-4b-live-debate.html              (30 pts — LIVE/SYNCHRONOUS)
├── assignments/
│   ├── quickwrite-1.html      (15 pts)
│   ├── quickwrite-2.html      (20 pts)
│   ├── quickwrite-3.html      (15 pts)
│   ├── quickwrite-4.html      (15 pts)
│   └── module-project.html    (20 pts)
└── canvas-quizzes/
    ├── module-intro-quiz.md   — Survey mode, 5 pts completion
    ├── module-outro-quiz.md   — Survey mode, 5 pts completion
    ├── week1-quiz.md          — Auto-graded, 10 pts
    ├── week2-quiz.md          — Auto-graded, 10 pts
    ├── week3-quiz.md          — Auto-graded, 10 pts
    └── week4-quiz.md          — Auto-graded, 10 pts
```

---

### Deployment

#### HTML Pages → Canvas

Use the included `deploy-to-canvas.ps1` script to push all HTML pages as Canvas Pages via the Canvas API:

```powershell
# Set your credentials first:
$env:CANVAS_TOKEN = "your-api-token-here"
$env:CANVAS_COURSE_ID = "your-course-id-here"
$env:CANVAS_BASE_URL = "https://yourschool.instructure.com"

# Run the deployment script:
.\deploy-to-canvas.ps1
```

The script reads each `.html` file and creates (or updates) a corresponding Canvas Page in your course. Pages are titled from the filename and placed in the module via Canvas API.

#### Canvas Quizzes → Manual Entry

The `.md` files in `canvas-quizzes/` are structured for manual entry into Canvas Quizzes:
- Open each `.md` file
- Create a new Quiz in Canvas
- Copy the quiz description HTML into the quiz description field
- Enter each question as specified (question type, points, answer choices, correct answer)
- The intro and outro quizzes use **Survey** mode (set in Quiz Settings)

#### Teacher Placeholders

Before publishing any page, search for `[Teacher:` and fill in:
- Audio recording links (Week 1 and Week 2 poem recordings)
- PDF links for all three texts
- ENGAGE Session IDs for each VR assignment
- ENGAGE Location names for each VR assignment
- Monday Recap podcast link (Week 4, Lesson 4.01)
- Module Organizer Word doc link

---

### VR Assignment Schedule

| Week | Day | Activity | Duration | Points |
|------|-----|----------|----------|--------|
| 1 | Wednesday | VR 1A — Vocab & Spelling Workshop | 20–25 min | 15 |
| 1 | Friday | VR 1B — Morals & Counter-Claims Workshop | 25–30 min | 20 |
| 2 | Wednesday | VR 2A — Vocab & Spelling Workshop | 25–30 min | 15 |
| 2 | Friday | VR 2B — Villanelle Imitation Workshop | 25–30 min | 20 |
| 3 | Wednesday | VR 3A — Vocab & Spelling Workshop | 25–30 min | 15 |
| 3 | Friday | VR 3B — Counter-Argument Workshop | 35–40 min | 30 |
| 4 | Wednesday | VR 4A — Solo Rhetoric Workshop | 25–30 min | 20 |
| 4 | Friday | VR 4B — **Live Debate Day** (synchronous, required) | 45–60 min | 30 |

---

### Point Summary

| Category | Items | Total |
|----------|-------|-------|
| Annotated Poems / Oral Narration | 3 assignments | 55 pts |
| VR Activities (solo) | 7 assignments | 130 pts |
| VR Live Debate | 1 (synchronous) | 30 pts |
| Quick Writes | 4 assignments | 65 pts |
| Weekly Quizzes | 4 quizzes | 40 pts |
| Week 4 Drafting | 3 drafts + organizer | 40 pts |
| Module Project (Final) | 1 | 20 pts |
| Module Wrappers | Intro + Outro | 10 pts |
| **TOTAL** | | **390 pts** |

> Note: the module-intro-quiz.md checklist shows 335 pts — the 55-pt difference is the intro/outro surveys (10 pts) and the oral narration (15 pts) which were added after the checklist was drafted. Use 390 pts as the authoritative total and update the intro quiz checklist before publishing.

---

### Canvas Assignment Architecture (Tier Ratios)

| Tier | Items | Approx % |
|------|-------|----------|
| Tier 1 — Auto-graded (Student & Material) | 4 weekly quizzes | ~10% |
| Tier 2 — Light-touch (Student & Community) | VR workshops, Quick Writes, module wrappers | ~55% |
| Tier 3 — Deep feedback (Student & Teacher) | Annotated poems, oral narration, module project, drafts | ~35% |

> The tier-3 percentage is above the 15% guideline because of the 3-draft scaffolding in Week 4. Consider making Draft 1 and Draft 2 completion-only grades (Tier 1) to rebalance if teacher workload is a concern.

---

### Source Texts

- **"The Tale of Custard the Dragon"** — Ogden Nash, 1936. Public domain.
- **"Do Not Go Gentle into That Good Night"** — Dylan Thomas, 1947. *In Memoriam*. Copyright estate — confirm licensing before distributing PDF.
- **"The Golden Touch"** — Nathaniel Hawthorne, 1851. *A Wonder-Book for Girls and Boys.* Public domain.

---

*Optima Academy Online · ELA 6 · Module 2 · Short Stories and Poetry*
