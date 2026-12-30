---
name: presentation-builder
description: Comprehensive framework for creating interactive, projector-optimized HTML slide presentations and pixel-perfect PDF exports for EEE/CSE engineering courses. Use when building new presentation decks, refining slide layouts, adding interactive concept checks, creating SVG flowcharts, or configuring PDF export scripts.
version: 1.2.0
---

# Presentation Builder Skill

This skill defines the pedagogical, visual, architectural, and technical standards for generating engineering lecture slide presentations (`.html`), upgrading existing HTML presentations to full feature parity, and producing matching print handouts (`.pdf`).

---

## 1. Core Principles & Pedagogical Rules

1. **Projector Readability Standard**: All text sizes must be large enough to be easily read from the very back of a large lecture hall. Main titles are `4.2rem`, slide titles `2.8rem`, and body text/lists `1.55rem`–`1.6rem`.
2. **Zero Content Gaps**: Cover topics exhaustively — including formal definitions, intuitive metaphors, analogies, step-by-step execution mechanics, standard examples, and common programming pitfalls.
3. **Decoupled & Generic Titling Standard**: **NEVER** hardcode deck sequence numbers (e.g. `"Deck 05 Review"`, `"Deck 04"`, `"Part 1"`) inside slide titles, subtitles, headers, footers, or comments. Use generic, modular subtitles (e.g. `"Topic Review & Takeaways"`, `"Module Summary"`) so slides can be presented or reordered freely.
4. **Self-Contained Skill Independence**: The skill documentation must remain 100% self-contained and standalone. **NEVER** reference workspace-specific files, folder paths, syllabus markdown files, or local checklist documents in the skill file.
5. **Strict Terminology Constraint**: **NEVER** mention the word `"lab"` or similar lab-specific terms anywhere in the presentation slides or comments.
6. **Universal & Intuitive Example Framing**: Use simple, universally understandable real-world examples (e.g. Vehicles, Animals, Bank Accounts, Payment Gateways, Calculators, Shapes) rather than domain-specific hardware jargon so that any programming student can easily grasp the concept. Use clean, generic table header labels (e.g., `"Example"` or `"Concept"` instead of `"Hardware Example"`). Remove any extra note blocks (such as "Hardware Note" or "System Architecture Note") from Learning Outcome cards.
7. **Neutral Comparison Iconography Standard**: **NEVER** use red cross (❌) or green tick (✅) icons for valid alternative programming styles (such as constructor body assignment vs member initializer list syntax, or struct declaration vs typedef). Use neutral, professional icons (e.g. 📝, ⚡, ⚙️, 🛠️) and neutral card themes (`secondary` or `accent` instead of `danger`) so students do not mistakenly believe standard syntax is illegal or wrong.
8. **HTML Character Escaping Standard**: **NEVER** use raw backticks (`` `code` ``) inside HTML slide content. Always wrap code terms in `<code>code</code>` tags. **ALWAYS** escape C/C++ header brackets (e.g. `<code>&lt;stdio.h&gt;</code>`) to prevent browsers from stripping them as invalid HTML tags.
9. **Interactive Question Strategy & Visual Craft (Flow State)**: Place a Concept Check or Coding Challenge every **4–5 slides**. Quiz cards must feature a distinct dark navy header container (`.quiz-card-header`), high-contrast left-accent option cards (`border-left: 5px solid ...`), circular gradient option badges (`.option-label`), and animated explanation callouts (`💡 Explanation: ...`).
10. **Vector Flowcharts**: ALWAYS draw flowcharts using inline ANSI-standard SVG vector graphics (Dark pills for Start/Stop, Amber diamonds for Decisions, Soft blue rectangles for Process/Body, 3px color-coded arrow lines).
11. **Clean Keyboard Interaction Rules**:
   - `ArrowRight` / `Space` / `PageDown`: Next slide
   - `ArrowLeft` / `Backspace` / `PageUp`: Previous slide
   - `F` / `f`: Toggle Fullscreen mode
   - `ArrowDown`: **Reveal / Show** the answer/solution on the active slide (selects correct quiz option, unveils code solution box `[id^="solution"]`, shows explanation).
   - `ArrowUp`: **Hide / Reset** the answer/solution on the active slide.
   - `Ctrl+Alt+D`: Toggle Code Block Light/Dark Theme (Atom Light `#fafafa` ↔ Deep Slate `#0b132b`).

---

### Exhaustive Topic Audit & Content Completion Loop
Before certifying any presentation deck as complete, you MUST execute the following iterative self-reflection loop:

1. **Curriculum & Depth Audit**: Review the complete topic specification and ask:
   > *"Is there any concept, sub-topic, syntax nuance, compiler behavior, memory pitfall, or practical application in this topic that engineering students ought to know, but has been omitted or glossed over in the current slide deck?"*
2. **Missing Topic Identification & Slide Insertion**: If any missing concept, edge case, or pitfall is discovered:
   - Design a dedicated, beautifully styled slide for it.
   - Pair the concept with a catchy, intuitive analogy or a relatable real-world engineering scenario.
   - Insert it into its proper logical, chronological position in the deck structure.
3. **Repeat Loop**: Continue auditing the topic until you can truly certify:
   - **Zero Content Gaps**: No relevant concept or nuance is left untouched.
   - **Maximum Memorability**: Every complex idea is anchored with a catchy analogy and clear code/diagram example.
   - **Complete Comprehension**: Students will easily understand and retain the entire subject matter.

---

## 2. PDF Handout Setup & Usage Guide (Flexible for Any Deck)

To export any HTML presentation into a pixel-perfect 1920×1080 PDF handout where all quiz answers, explanations, and code solutions are automatically revealed:

### Step 1: One-Time Local Environment Setup
Run from inside your project directory (uses user-level NVM/Node.js, zero `sudo` or global installation required):

```bash
npm install puppeteer pdf-lib
```

### Step 2: Running the Exporter on Any Presentation File
Pass the target HTML file name as the argument:

```bash
# General syntax:
node export-pdf.js "<target-presentation-filename>.html"

# Examples:
node export-pdf.js "1-Algorithms and Flowcharts in Engineering.html"
node export-pdf.js "2-Branching Statements in C.html"
node export-pdf.js "3-Iteration and Flow Control.html"
node export-pdf.js "4-Custom Data Types in C.html"
```

Output: Creates a `.pdf` file with the exact matching base name in the same directory.

---

## 3. Protocol for Upgrading & Refactoring Existing HTML Presentations

When asked to audit, refine, or upgrade an existing presentation HTML file to achieve full feature parity:

### Step 1: Audit Phase
Inspect the existing file for missing features or non-standard styling:
- [ ] **Typography**: Are body fonts `1.55rem`–`1.6rem` and titles `2.8rem`?
- [ ] **Font Imports**: Are `Outfit`, `Inter`, and `Fira Code` imported in `<head>`?
- [ ] **Grids & Symmetry**: Are cards using `.layout-2col`, `.layout-3col`, or `.layout-2x2` without awkward vertical empty spaces?
- [ ] **Code Theme Support**: Are `body.code-light-mode pre` CSS rules present?
- [ ] **Keybindings**: Are `ArrowDown` (reveal answer), `ArrowUp` (hide answer), and `Ctrl+Alt+D` (theme switch) present in the keydown listener?
- [ ] **Vector SVGs**: Are flowcharts using inline scalable ANSI-standard SVGs instead of plain CSS flexboxes or small images?
- [ ] **Print Rules**: Are `@media print` rules configured with `@page { size: 16in 9in; margin: 0; }`?

### Step 2: Non-Breaking Upgrade Execution
1. **Inject CSS Rules**: Add missing `.code-light-mode pre`, `@media print`, and grid utility classes into the `<style>` block without touching existing custom slide styles.
2. **Update JavaScript Runtime**: Replace or update the keydown event listener and interaction functions to include `ArrowDown` / `ArrowUp` handling and `Ctrl+Alt+D` theme toggling.
3. **Refactor Slide Layouts**: Convert single-column or cramped cards into symmetric `layout-2col` or `layout-2x2` grids.
4. **Upgrade Flowcharts**: Convert HTML box diagrams into ANSI SVG vector flowcharts with scalable `viewBox` coordinates.
5. **Verify**: Test keyboard shortcuts (`ArrowDown`, `ArrowUp`, `Ctrl+Alt+D`, `F`) and run `node export-pdf.js "<filename>.html"` to verify output.

---

## 4. Deterministic Code Templates

Copy and use these exact code snippets to guarantee 100% deterministic layout, styling, and interactivity across all presentation decks.

### A. Full HTML Header & CSS Boilerplate

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Course Presentation - CSE-1209</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Fira+Code:wght@400;500;600;700&family=Inter:wght@400;500;600;700;800&family=Outfit:wght@500;600;700;800;900&display=swap" rel="stylesheet">
  <style>
    :root {
      --primary: #0b132b;       /* Deep slate navy */
      --primary-light: #eff6ff; /* Soft sky tint */
      --primary-mid: #2563eb;   /* Vibrant blue */
      --secondary: #0284c7;     /* Cyan accent */
      --accent: #d97706;        /* Warm amber */
      --accent-light: #fffbeb;
      --success: #16a34a;       /* Forest green */
      --success-light: #f0fdf4;
      --danger: #dc2626;        /* Crimson */
      --danger-light: #fef2f2;
      --bg: #f8fafc;            /* Clean light slate background */
      --card: #ffffff;
      --text: #0f172a;          /* High contrast text */
      --text-muted: #475569;    /* Readable secondary text */
      --border: #cbd5e1;
      --border-strong: #94a3b8;
      --shadow-sm: 0 2px 4px rgba(11, 19, 43, 0.05);
      --shadow-md: 0 6px 20px -3px rgba(11, 19, 43, 0.08), 0 3px 8px -2px rgba(11, 19, 43, 0.04);
      --shadow-lg: 0 14px 36px -4px rgba(11, 19, 43, 0.12);
      --radius: 14px;
      --radius-lg: 18px;
      --transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
    }

    * { box-sizing: border-box; margin: 0; padding: 0; }

    body {
      font-family: 'Inter', system-ui, -apple-system, sans-serif;
      background: #cbd5e1;
      color: var(--text);
      overflow: hidden;
      height: 100vh;
      width: 100vw;
      display: flex;
      align-items: center;
      justify-content: center;
      user-select: none;
      -webkit-font-smoothing: antialiased;
    }

    .presentation-container {
      width: 100%;
      height: 100%;
      max-width: 1920px;
      max-height: 1080px;
      position: relative;
      background: var(--bg);
      box-shadow: var(--shadow-lg);
      overflow: hidden;
      display: flex;
      flex-direction: column;
    }
    .presentation-container:fullscreen { max-width: none; max-height: none; width: 100vw; height: 100vh; box-shadow: none; }
    .slides-wrapper { flex: 1; position: relative; width: 100%; overflow: hidden; }

    .slide {
      position: absolute;
      top: 0; left: 0;
      width: 100%; height: 100%;
      opacity: 0;
      visibility: hidden;
      transform: translateX(35px);
      transition: opacity 0.3s var(--transition), transform 0.3s var(--transition), visibility 0.3s;
      padding: 2.2rem 4rem;
      display: flex;
      flex-direction: column;
      background: #ffffff;
    }
    .slide.active { opacity: 1; visibility: visible; transform: translateX(0); z-index: 10; }
    .slide.previous { transform: translateX(-35px); }
    .card {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: var(--radius-lg);
      padding: 1.8rem;
      box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05), 0 4px 6px -2px rgba(0, 0, 0, 0.02);
      display: flex; flex-direction: column; justify-content: flex-start;
      position: relative;
      transition: var(--transition);
    }
    .card:hover {
      transform: translateY(-3px);
      box-shadow: 0 16px 30px -10px rgba(0, 0, 0, 0.08);
    }
    .card.primary { border-top: 5px solid var(--primary-mid); }
    .card.accent { border-top: 5px solid var(--accent); }
    .card.secondary { border-top: 5px solid var(--secondary); }
    .card.success { border-top: 5px solid var(--success); }
    .card.danger { border-top: 5px solid var(--danger); }
    .card.warning { border-top: 5px solid var(--warning); }

    .card-title {
      font-family: 'Outfit', sans-serif;
      font-size: 1.85rem; font-weight: 700; color: var(--primary);
      margin-bottom: 0.9rem;
      display: flex; align-items: center; gap: 0.6rem;
    }

    p, li { font-size: 1.55rem; line-height: 1.5; color: var(--text); font-weight: 400; }
    ul, ol { padding-left: 1.8rem; }
    li { margin-bottom: 0.6rem; }
    li strong { color: var(--primary); font-weight: 700; }

    .slide.section-divider {
      background-color: #0b132b;
      background-image: radial-gradient(circle at 50% 30%, rgba(37, 99, 235, 0.18) 0%, transparent 65%), linear-gradient(135deg, #0b132b 0%, #1c2541 100%);
      color: white;
      justify-content: center; align-items: center; text-align: center;
      padding: 3rem 4rem;
    }
    .slide.section-divider .section-badge {
      display: inline-block;
      background: rgba(255, 255, 255, 0.12);
      color: #93c5fd;
      padding: 0.5rem 1.6rem;
      border-radius: 50px;
      font-weight: 700;
      font-size: 1.15rem;
      letter-spacing: 0.15em;
      margin-bottom: 1.8rem;
      border: 1px solid rgba(255, 255, 255, 0.2);
    }
    .slide.section-divider h2 { font-family: 'Outfit', sans-serif; font-size: 4rem; color: white; margin-bottom: 1.2rem; line-height: 1.12; font-weight: 800; }
    .slide.section-divider p { color: #94a3b8; font-size: 1.6rem; max-width: 850px; font-weight: 400; line-height: 1.5; }

    h1, h2, h3, h4 { font-family: 'Outfit', sans-serif; color: var(--primary); font-weight: 700; }

    .slide-header {
      margin-bottom: 1.2rem;
      border-bottom: 2px solid var(--border);
      padding-bottom: 0.6rem;
      display: flex;
      justify-content: space-between;
      align-items: flex-end;
      flex-shrink: 0;
    }
    .slide-title { font-size: 2.8rem; letter-spacing: -0.02em; line-height: 1.15; font-weight: 800; color: var(--primary); }
    .slide-subtitle { font-size: 1.35rem; color: var(--primary-mid); font-weight: 700; text-transform: uppercase; letter-spacing: 0.08em; }

    .slide-content {
      flex: 1;
      font-size: 1.55rem;
      line-height: 1.55;
      display: flex;
      flex-direction: column;
      justify-content: center;
      min-height: 0;
    }
    p { margin-bottom: 0.8rem; }

    .layout-2col {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 2rem;
      align-items: stretch;
      flex: 1;
      min-height: 0;
    }
    .layout-3col {
      display: grid;
      grid-template-columns: 1fr 1fr 1fr;
      gap: 1.5rem;
      align-items: stretch;
      flex: 1;
      min-height: 0;
    }
    .layout-2x2 {
      display: grid;
      grid-template-columns: 1fr 1fr;
      grid-template-rows: 1fr 1fr;
      gap: 1.5rem;
      align-items: stretch;
      flex: 1;
      min-height: 0;
    }
    .layout-center {
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      min-height: 0;
    }

    .card {
      background: var(--card);
      border: 1px solid var(--border);
      border-top: 4px solid var(--primary);
      padding: 2rem 2.4rem;
      border-radius: var(--radius-lg);
      box-shadow: var(--shadow-md);
      transition: var(--transition);
      display: flex;
      flex-direction: column;
      justify-content: flex-start;
    }
    .card:hover { box-shadow: var(--shadow-lg); border-color: var(--border-strong); }
    .card.accent { border-top-color: var(--accent); background: #fffdfa; }
    .card.secondary { border-top-color: var(--primary-mid); background: #fafbff; }
    .card.success { border-top-color: var(--success); background: #fafdfb; }
    .card.danger { border-top-color: var(--danger); background: #fffcfc; }

    .card-title {
      font-size: 2rem;
      margin-bottom: 1rem;
      color: var(--primary);
      display: flex;
      align-items: center;
      gap: 0.6rem;
      flex-shrink: 0;
      font-weight: 700;
    }
    .card p { font-size: 1.6rem; line-height: 1.5; color: var(--text); }
    ul, ol { margin-left: 1.5rem; margin-bottom: 0.7rem; }
    li { margin-bottom: 0.5rem; line-height: 1.45; color: var(--text); font-size: 1.6rem; }

    pre, code, .code-pill {
      font-family: 'Fira Code', monospace;
      font-variant-ligatures: none;
    }
    pre {
      background: #0b132b;
      color: #f8fafc;
      padding: 1.4rem 1.6rem;
      border-radius: var(--radius);
      font-size: 1.45rem;
      overflow-x: auto;
      box-shadow: 0 4px 16px rgba(11, 19, 43, 0.15);
      border: 1px solid #1e293b;
      line-height: 1.5;
      margin-bottom: 0.5rem;
    }
    code {
      background: #f1f5f9;
      color: #0f172a;
      padding: 0.2rem 0.5rem;
      border-radius: 6px;
      font-size: 0.95em;
      font-weight: 600;
    }
    pre code { background: transparent; color: inherit; padding: 0; border-radius: 0; }

    .kw { color: #f472b6; font-weight: bold; }
    .st { color: #38bdf8; }
    .cm { color: #94a3b8; font-style: italic; }
    .num { color: #fbbf24; font-weight: bold; }

    .code-pill {
      display: inline-block;
      background: rgba(37, 99, 235, 0.1);
      color: var(--primary-mid);
      padding: 0.15rem 0.55rem;
      border-radius: 6px;
      font-size: 0.92em;
      font-weight: 700;
      border: 1px solid rgba(37, 99, 235, 0.25);
    }

    /* Interaction Card & Quiz Styling (Seamless Impeccable Craft & Zero Collision Budgeting) */
    .interaction-card {
      background: #ffffff;
      border: 1px solid var(--border);
      border-top: 4px solid var(--primary-mid);
      border-radius: var(--radius-lg);
      padding: 1.25rem 1.8rem;
      box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.06), 0 4px 6px -2px rgba(0, 0, 0, 0.02);
      display: flex; flex-direction: column; gap: 0.55rem;
      max-height: calc(100% - 0.4rem); width: 100%; max-width: 980px;
      justify-content: space-evenly;
    }
    .interaction-badge {
      display: inline-flex; align-items: center; gap: 0.5rem;
      background: var(--primary-light); color: var(--primary-mid);
      padding: 0.2rem 0.8rem; border-radius: 50px;
      font-weight: 800; font-size: 0.8rem; letter-spacing: 0.08em;
      text-transform: uppercase; width: fit-content;
      border: 1px solid rgba(37, 99, 235, 0.2);
    }
    .quiz-container { width: 100%; display: flex; flex-direction: column; gap: 0.55rem; }
    .quiz-question { font-size: 1.45rem; color: var(--primary); font-weight: 700; line-height: 1.35; width: 100%; text-align: left; }
    .quiz-question code, .quiz-option code, .quiz-explanation code {
      background: rgba(37, 99, 235, 0.08); color: var(--primary-mid);
      padding: 0.15rem 0.45rem; border-radius: 6px;
      font-family: 'Fira Code', monospace; font-size: 0.88em; font-weight: 600;
      border: 1px solid rgba(37, 99, 235, 0.2);
    }
    .quiz-question pre {
      background: #0b132b; color: #f8fafc;
      padding: 0.6rem 1.1rem; border-radius: 8px; font-size: 1.2rem;
      margin: 0.3rem 0; border: 1px solid #1e293b; border-left: 4px solid #2563eb; box-shadow: var(--shadow-sm);
      text-align: left; line-height: 1.3;
    }
    .quiz-options { display: flex; flex-direction: column; gap: 0.5rem; width: 100%; }
    .quiz-option {
      background: var(--card); border: 1px solid var(--border);
      border-left: 5px solid #cbd5e1;
      padding: 0.65rem 1.15rem; border-radius: 10px; cursor: pointer;
      transition: var(--transition); font-size: 1.25rem; font-weight: 500;
      display: flex; align-items: center; gap: 0.8rem; box-shadow: var(--shadow-sm);
      color: var(--text); text-align: left;
    }
    .quiz-option:hover {
      background: var(--primary-light);
      border-color: var(--accent-light);
      border-left-color: var(--accent);
      transform: translateX(6px);
      box-shadow: 0 4px 14px rgba(37, 99, 235, 0.1);
    }
    .quiz-option .option-label {
      display: inline-flex; align-items: center; justify-content: center;
      width: 28px; height: 28px; border-radius: 50%;
      background: var(--primary-light); color: var(--primary-mid);
      font-weight: 800; font-size: 0.85rem; flex-shrink: 0;
      border: 1px solid rgba(37, 99, 235, 0.2);
    }
    .quiz-option:hover .option-label {
      background: var(--accent); color: white; border-color: var(--accent);
    }
    .quiz-option.correct {
      background: #f0fff4 !important;
      border-color: #bbf7d0 !important;
      border-left: 5px solid var(--success) !important;
    }
    .quiz-option.correct .option-label { background: var(--success) !important; color: white !important; border-color: var(--success) !important; }
    .quiz-option.incorrect {
      background: #fff5f5 !important;
      border-color: #fecaca !important;
      border-left: 5px solid var(--danger) !important;
    }
    .quiz-option.incorrect .option-label { background: var(--danger) !important; color: white !important; border-color: var(--danger) !important; }
    .quiz-option.disabled { pointer-events: none; opacity: 0.9; }

    @keyframes fadeSlideUp { from { opacity: 0; transform: translateY(6px); } to { opacity: 1; transform: translateY(0); } }

    .quiz-explanation {
      margin-top: 0.3rem; padding: 0.75rem 1.25rem;
      background: #f8fafc; border-radius: 10px; border: 1px solid #cbd5e1;
      border-left: 4px solid var(--accent);
      font-size: 1.18rem; display: none !important; line-height: 1.4; color: var(--text);
      animation: fadeSlideUp 0.3s cubic-bezier(0.4, 0, 0.2, 1);
      box-shadow: 0 2px 8px rgba(0,0,0,0.03);
      text-align: left;
    }
    .quiz-explanation.visible { display: block !important; }
    .scenario-result {
      font-weight: 600;
      font-size: 1.25rem;
      display: none !important;
      margin-top: 0.4rem;
      animation: fadeSlideUp 0.3s ease;
    }
    .scenario-result.visible { display: block !important; }
    .scenario-result.correct { color: var(--success); }
    .scenario-result.incorrect { color: var(--danger); }
    .quiz-feedback { margin-top: 0.15rem; font-weight: 800; font-size: 1.2rem; min-height: 1.1rem; animation: fadeSlideUp 0.25s ease; text-align: left; }
    .quiz-feedback.correct { color: var(--success); }
    .quiz-feedback.incorrect { color: var(--danger); }

    .presentation-footer {
      height: 54px;
      background: #0b132b;
      color: white;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 0 2.5rem;
      z-index: 100;
      flex-shrink: 0;
    }
    .footer-left { font-size: 1rem; opacity: 0.85; font-weight: 500; }
    .footer-center { display: flex; gap: 1rem; align-items: center; }
    .nav-btn {
      background: rgba(255, 255, 255, 0.15);
      border: none;
      color: white;
      width: 36px; height: 36px;
      border-radius: 50%;
      cursor: pointer;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1.1rem;
      transition: var(--transition);
    }
    .nav-btn:hover { background: var(--primary-mid); transform: scale(1.08); }
    .footer-right { font-family: 'Outfit', sans-serif; font-size: 1.05rem; font-weight: 700; }

    .progress-bar-container {
      width: 100%;
      height: 4px;
      background: rgba(255, 255, 255, 0.15);
      position: absolute;
      bottom: 54px;
      left: 0;
      z-index: 101;
    }
    .progress-bar-fill { height: 100%; background: var(--primary-mid); width: 0%; transition: width 0.35s ease; }
    
    @page { size: 16in 9in; margin: 0; }
    @media print {
      html, body { width: 16in !important; height: 9in !important; overflow: visible !important; background: white !important; margin: 0 !important; padding: 0 !important; }
      .presentation-container { width: 16in !important; height: 9in !important; max-width: none !important; max-height: none !important; box-shadow: none !important; border: none !important; display: block !important; overflow: visible !important; }
      .slides-wrapper { width: 16in !important; height: 9in !important; overflow: visible !important; }
      .slide { position: relative !important; display: flex !important; opacity: 1 !important; visibility: visible !important; transform: none !important; page-break-after: always !important; page-break-inside: avoid !important; width: 16in !important; height: 9in !important; background: white !important; padding: 2rem 3.5rem !important; box-sizing: border-box !important; }
      .presentation-footer, .progress-bar-container, .nav-btn, .reveal-btn { display: none !important; }
      .slide.section-divider { background: #0b132b !important; -webkit-print-color-adjust: exact !important; print-color-adjust: exact !important; }
      .slide.section-divider h2, .slide.section-divider p, .slide.section-divider .section-badge { color: white !important; }
      .reveal-content { display: block !important; opacity: 1 !important; }
      .quiz-container .card { max-width: 100% !important; width: 100% !important; padding: 1.4rem 2rem !important; }
      .quiz-explanation { display: block !important; opacity: 1 !important; }
      .quiz-option.correct-answer { background: #f0fff4 !important; border-color: var(--success) !important; -webkit-print-color-adjust: exact !important; print-color-adjust: exact !important; }
      .quiz-option.correct-answer .option-label { background: var(--success) !important; color: white !important; }
      [id^="solution"], [id^="sol"] { display: block !important; }
      .reveal-btn { display: none !important; }
      pre, .card, .badge { -webkit-print-color-adjust: exact !important; print-color-adjust: exact !important; }
      pre { background: #0b132b !important; color: #f8fafc !important; }
    }

    /* CODE BLOCK LIGHT MODE (Atom Light Theme - Ctrl+Alt+D) */
    body.code-light-mode pre {
      background: #fafafa !important;
      color: #24292e !important;
      border: 1px solid #e1e4e8 !important;
      box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06) !important;
    }
    body.code-light-mode pre .kw { color: #d73a49 !important; font-weight: 700; }
    body.code-light-mode pre .st { color: #032f62 !important; font-weight: 600; }
    body.code-light-mode pre .cm { color: #6a737d !important; font-style: italic; }
    body.code-light-mode pre .num { color: #005cc5 !important; font-weight: 700; }
    body.code-light-mode .code-pill {
      background: rgba(3, 102, 214, 0.1) !important;
      color: #0366d6 !important;
      border-color: rgba(3, 102, 214, 0.3) !important;
    }
  </style>
</head>
```

---

### B. JavaScript Runtime Block (Navigation, Shortcuts, Theme, Quizzes)

Place this exact `<script>` block before `</body>`:

```html
<script>
  var slides = document.querySelectorAll('.slide');
  var progressBar = document.getElementById('progressBar');
  var slideCounter = document.getElementById('slideCounter');
  var currentSlide = 0;

  function updateSlides() {
    for (var i = 0; i < slides.length; i++) {
      slides[i].classList.remove('active', 'previous');
      if (i === currentSlide) { slides[i].classList.add('active'); }
      else if (i < currentSlide) { slides[i].classList.add('previous'); }
    }
    var pct = slides.length > 1 ? (currentSlide / (slides.length - 1)) * 100 : 0;
    if (progressBar) progressBar.style.width = pct + '%';
    if (slideCounter) slideCounter.innerText = (currentSlide + 1) + ' / ' + slides.length;
  }

  function nextSlide() { if (currentSlide < slides.length - 1) { currentSlide++; updateSlides(); } }
  function prevSlide() { if (currentSlide > 0) { currentSlide--; updateSlides(); } }

  function toggleFullScreen() {
    if (!document.fullscreenElement) { document.documentElement.requestFullscreen().catch(function(){}); }
    else { document.exitFullscreen(); }
  }

  // Universal Key Bindings & Shortcuts
  document.addEventListener('keydown', function(e) {
    if (e.target.tagName === 'INPUT' || e.target.tagName === 'TEXTAREA') return;
    
    // Slide Navigation
    if (e.key === 'ArrowRight' || e.key === ' ' || e.key === 'PageDown') { e.preventDefault(); nextSlide(); }
    else if (e.key === 'ArrowLeft' || e.key === 'Backspace' || e.key === 'PageUp') { e.preventDefault(); prevSlide(); }
    
    // Reveal Answer & Explanation (Down Arrow)
    else if (e.key === 'ArrowDown') { e.preventDefault(); revealActiveSlideContent(); }
    
    // Hide Answer & Explanation (Up Arrow)
    else if (e.key === 'ArrowUp') { e.preventDefault(); hideActiveSlideContent(); }
    
    // Fullscreen Toggle (F or Esc)
    else if (e.key === 'f' || e.key === 'F') { e.preventDefault(); toggleFullScreen(); }
    
    // Silent Atom Light / Dark Code Theme Switcher (Ctrl+Alt+D)
    else if (e.ctrlKey && e.altKey && (e.key === 'd' || e.key === 'D')) {
      e.preventDefault();
      document.body.classList.toggle('code-light-mode');
    }
  });

  function revealActiveSlideContent() {
    var activeSlide = document.querySelector('.slide.active');
    if (!activeSlide) return;

    // A. Scenario boxes (Reveal step-by-step)
    var scenarioBoxes = activeSlide.querySelectorAll('.scenario-box');
    if (scenarioBoxes.length > 0) {
      for (var s = 0; s < scenarioBoxes.length; s++) {
        var box = scenarioBoxes[s];
        var res = box.querySelector('.scenario-result');
        if (res && (!res.classList.contains('visible') || res.style.display === 'none')) {
          var correctBtn = box.querySelector('.choice-btn.correct-choice');
          if (correctBtn) correctBtn.classList.add('selected-correct');
          if (!res.textContent.trim()) res.textContent = '✔ Correct choice verified.';
          res.classList.add('visible', 'correct');
          res.style.display = 'block';
          return;
        }
      }
    }

    // B. Quiz explanations (Reveal step-by-step)
    var quizExps = activeSlide.querySelectorAll('.quiz-explanation:not(.visible)');
    if (quizExps.length > 0) {
      var exp = quizExps[0];
      exp.classList.add('visible');
      exp.style.display = 'block';

      var card = exp.closest('.card, .quiz-container, .interaction-card');
      if (card) {
        var correctOpts = card.querySelectorAll('.quiz-option.correct-answer');
        correctOpts.forEach(function(opt) { opt.classList.add('correct'); });
      }
      return;
    }

    // C. General reveal elements (.reveal-content, solution boxes)
    var reveals = activeSlide.querySelectorAll('.reveal-content:not(.visible), [id^="solution"]:not(.visible), [id^="sol"]:not(.visible)');
    if (reveals.length > 0) {
      var item = reveals[0];
      item.classList.add('visible');
      item.style.display = 'block';
      return;
    }

    // D. Fallback: Highlight all correct answers on slide
    var allCorrectOpts = activeSlide.querySelectorAll('.quiz-option.correct-answer');
    allCorrectOpts.forEach(function(opt) { opt.classList.add('correct'); });
    var allScenarioBtns = activeSlide.querySelectorAll('.choice-btn.correct-choice');
    allScenarioBtns.forEach(function(b) { b.classList.add('selected-correct'); });
  }

  function hideActiveSlideContent() {
    var activeSlide = document.querySelector('.slide.active');
    if (!activeSlide) return;

    // A. Scenario boxes (Hide step-by-step in reverse)
    var scenarioBoxes = activeSlide.querySelectorAll('.scenario-box');
    if (scenarioBoxes.length > 0) {
      for (var s = scenarioBoxes.length - 1; s >= 0; s--) {
        var box = scenarioBoxes[s];
        var res = box.querySelector('.scenario-result');
        if (res && (res.classList.contains('visible') || res.style.display === 'block')) {
          res.classList.remove('visible', 'correct', 'incorrect');
          res.style.display = 'none';
          var btns = box.querySelectorAll('.choice-btn');
          btns.forEach(function(b) { b.classList.remove('selected-correct', 'selected-incorrect'); });
          return;
        }
      }
    }

    // B. Quiz explanations (Hide step-by-step in reverse)
    var visibleExps = activeSlide.querySelectorAll('.quiz-explanation.visible');
    if (visibleExps.length > 0) {
      var lastExp = visibleExps[visibleExps.length - 1];
      lastExp.classList.remove('visible');
      lastExp.style.display = 'none';

      var card = lastExp.closest('.card, .quiz-container, .interaction-card');
      if (card) {
        var remainingVisible = card.querySelector('.quiz-explanation.visible');
        if (!remainingVisible) {
          var opts = card.querySelectorAll('.quiz-option');
          opts.forEach(function(opt) { opt.classList.remove('correct', 'incorrect', 'disabled'); });
        }
      }
      return;
    }

    // C. General reveal elements
    var visibleReveals = activeSlide.querySelectorAll('.reveal-content.visible, [id^="solution"].visible, [id^="sol"].visible');
    if (visibleReveals.length > 0) {
      var lastItem = visibleReveals[visibleReveals.length - 1];
      lastItem.classList.remove('visible');
      lastItem.style.display = 'none';
      return;
    }

    // D. Reset all options on slide
    var options = activeSlide.querySelectorAll('.quiz-option');
    options.forEach(function(opt) { opt.classList.remove('correct', 'incorrect', 'disabled'); });
    var scenarioBtns = activeSlide.querySelectorAll('.choice-btn');
    scenarioBtns.forEach(function(b) { b.classList.remove('selected-correct', 'selected-incorrect'); });
  }

  // Touch Swipe Support
  var touchStartX = 0;
  document.addEventListener('touchstart', function(e) { touchStartX = e.changedTouches[0].screenX; }, false);
  document.addEventListener('touchend', function(e) {
    var dx = e.changedTouches[0].screenX - touchStartX;
    if (dx < -50) nextSlide();
    if (dx > 50) prevSlide();
  }, false);

  // Solution Toggle Logic
  function toggleReveal(id) {
    var elem = document.getElementById(id);
    if (elem) {
      if (elem.style.display === 'none') { elem.style.display = 'block'; }
      else { elem.style.display = 'none'; }
    }
  }

  // Concept Check Quiz Logic
  function checkAnswer(btn, isCorrect, qId) {
    var parent = btn.parentElement;
    var opts = parent.querySelectorAll('.quiz-option');
    var fb = document.getElementById('fb-' + qId);
    var exp = document.getElementById('exp-' + qId);
    
    opts.forEach(function(o) { o.classList.add('disabled'); });
    
    if (isCorrect) {
      btn.classList.add('correct');
      if (fb) { fb.textContent = '✔ Correct!'; fb.className = 'quiz-feedback correct'; }
    } else {
      btn.classList.add('incorrect');
      if (fb) { fb.textContent = '✖ Incorrect! Keep trying.'; fb.className = 'quiz-feedback incorrect'; }
      opts.forEach(function(o) {
        if (o.classList.contains('correct-answer')) {
          o.classList.add('correct');
        }
      });
    }
    if (exp) { exp.classList.add('visible'); }
  }

  // Initialize presentation
  updateSlides();
</script>
```

---

### C. Node.js PDF Export Script (`export-pdf.js`)

Save this exact code as `export-pdf.js` in your workspace directory:

```javascript
/**
 * export-pdf.js
 * Generates a pixel-perfect PDF from the HTML presentation.
 * Uses Puppeteer for screenshots and pdf-lib for direct PDF composition.
 */

const puppeteer = require('puppeteer');
const { PDFDocument } = require('pdf-lib');
const path = require('path');
const fs = require('fs');

(async () => {
  const htmlFile = process.argv[2] || '3-Iteration and Flow Control.html';
  const htmlPath = path.resolve(__dirname, htmlFile);
  const outputPdf = htmlPath.replace(/\.html$/i, '.pdf');
  const WIDTH = 1920;
  const HEIGHT = 1080;

  if (!fs.existsSync(htmlPath)) {
    console.error(`❌ File not found: ${htmlPath}`);
    process.exit(1);
  }

  console.log(`📄 Source : ${htmlPath}`);
  console.log(`📦 Output : ${outputPdf}`);
  console.log(`🖥  Size   : ${WIDTH} x ${HEIGHT}`);

  const browser = await puppeteer.launch({
    headless: 'new',
    args: ['--no-sandbox', '--disable-setuid-sandbox', `--window-size=${WIDTH},${HEIGHT}`],
  });

  const page = await browser.newPage();
  await page.setViewport({ width: WIDTH, height: HEIGHT, deviceScaleFactor: 1 });

  await page.goto(`file://${htmlPath}`, { timeout: 0 });
  await new Promise((r) => setTimeout(r, 1500));

  const totalSlides = await page.evaluate(() => document.querySelectorAll('.slide').length);
  console.log(`🎞  Slides : ${totalSlides}`);

  const pdfDoc = await PDFDocument.create();

  for (let i = 0; i < totalSlides; i++) {
    await page.evaluate((idx) => {
      window.currentSlide = idx;
      if (typeof window.updateSlides === 'function') window.updateSlides();

      // Trigger all interactive elements into revealed/solved state for PDF
      const activeSlide = document.querySelectorAll('.slide')[idx];
      if (activeSlide) {
        activeSlide.querySelectorAll('[id^="solution"], [id^="sol"]').forEach((el) => {
          el.style.display = 'block';
        });
        activeSlide.querySelectorAll('.reveal-btn, button[onclick*="toggleReveal"]').forEach((btn) => {
          btn.style.display = 'none';
        });
        activeSlide.querySelectorAll('.correct-answer, .correct-choice').forEach((btn) => {
          btn.click();
        });
        activeSlide.querySelectorAll('.quiz-explanation, .quiz-feedback, .scenario-result').forEach((el) => {
          el.classList.add('visible');
          el.style.display = 'block';
        });
      }
    }, i);

    await new Promise((r) => setTimeout(r, 300));

    const pngBuffer = await page.screenshot({
      type: 'png',
      clip: { x: 0, y: 0, width: WIDTH, height: HEIGHT },
    });

    const pngImage = await pdfDoc.embedPng(pngBuffer);
    const pdfPage = pdfDoc.addPage([WIDTH, HEIGHT]);
    pdfPage.drawImage(pngImage, {
      x: 0,
      y: 0,
      width: WIDTH,
      height: HEIGHT,
    });

    process.stdout.write(`  Processed slide ${i + 1} / ${totalSlides}\r`);
  }

  await browser.close();

  const pdfBytes = await pdfDoc.save();
  fs.writeFileSync(outputPdf, pdfBytes);

  console.log(`\n✅ Done! PDF generated successfully:\n    ${outputPdf}`);
})();
```
