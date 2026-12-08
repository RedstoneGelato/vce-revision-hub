# Audit of the Units 3 & 4 full lessons

This file records the December 2026 audit of the five full-lesson courses in `content/course/`: what was checked, against which sources, what was wrong, and what was changed. It also covers the matching revision lessons where the same check applied.

| Course | Lessons | Questions | Typed (fresh numbers) | Worksheets |
|---|---|---|---|---|
| Accounting | 38 | 399 | 90 | 31 |
| Chemistry | 46 | 390 | 69 | 30 |
| Mathematical Methods | 43 | 387 | 143 | 42 |
| General Mathematics | 40 | 166 | 67 | 40 |
| English Language | 34 | 130 | 0 | 19 |

## Sources

- VCAA study designs: Accounting, Chemistry and English Language key knowledge from `content/vcaa.json`; the Mathematics Study Design (2023) document fetched from the VCAA site for Methods and General.
- VCAA examiners' reports, as summarised in the "From the VCAA examiners' reports" notes of the revision lessons (with years).
- VCE Chemistry Data Book 2026.
- Textbooks, used only to check conventions and terminology: Cambridge VCE Accounting Units 3&4; Heinemann Chemistry 2; Cambridge Mathematical Methods Units 3&4; Jacaranda Maths Quest 12 General Mathematics; Insight English Language Year 12.

## Checks

1. **Arithmetic.** Every worked-example number written while authoring was recomputed in Python (sympy, scipy, numpy, networkx). For each typed question, an automated check compared the last value in its worked steps with the answer it marks correct, over 40 random variants. Six flags were all steps ending with a secondary figure (for example the GST beside the sale); no wrong answers.
2. **Study design coverage.** Each key-knowledge point was matched against the lesson text, and weak matches were reviewed by hand.
3. **Examiners' reports.** The 50 report notes from the revision lessons were copied into the matching full lessons, so the advice is in both tabs.
4. **Data Book values.** Every electrode potential (E°), molar enthalpy, heat of combustion and constant in the Chemistry lessons was compared with the 2026 Data Book.
5. **Conventions.** Accounting account names and GST treatment (against the Cambridge textbook, as in the earlier fix), General conventions (quartiles, fences, loops in adjacency matrices, dominance and Leslie matrices) and English Language terminology (Jakobson's functions, face, accents, Aboriginal Australian Englishes) were checked against the textbooks.
6. **Rendering.** Every lesson was opened in a browser at desktop and phone widths (no maths errors, overflow or page errors), and every worksheet was filled with its answers and checked.

## Errors found and fixed

| Where | Problem | Fix |
|---|---|---|
| Chemistry revision, galvanic cells | Ni²⁺/Ni given as −0.25 V (the 2026 Data Book has −0.24 V), so a cell voltage of 0.59 V | −0.24 V and 0.58 V |
| Chemistry revision, galvanic cells | Table gave F₂ +2.87 V and Mg −2.37 V | +2.89 V and −2.36 V (2026 Data Book) |
| Methods | Study design points not explicitly taught: Bernoulli trials and the effect of parameters on distribution graphs; simulation of sampling; the definite integral as a limit of a sum; graphs of composite functions; exam conditions | New notes and questions in the binomial, normal, confidence interval, integral applications, composite functions and Exam 1 lessons |
| General | The study design's term "Euler's rule" was not used | Note added to the planar graphs lesson |
| General (while authoring) | Four worked-example slips (a compound interest value, a final loan payment, an investment's months to target, a number of payments) and one residual row | Corrected before publishing |
| English Language (while authoring) | Two weak examples ("yeah no worries" labelled as the "yeah no" marker; a nonsense line in a group chat) | Rewritten |

## Noted but not changed

- The English Language textbook says Modern Greek lacks the "th" sounds; Modern Greek has both /θ/ and /ð/. The lessons do not repeat this claim.
- Exam formats and weightings change; lessons give the study design's exam conditions and refer students to the current VCAA examination specifications for marks.

## Limits of this audit

- The checks compare the lessons with written sources and recompute the numbers; they cannot catch an error that the sources share, or judge teaching quality as an experienced teacher would.
- English Language content is largely interpretive; its check confirmed terminology and factual claims, not every analytical judgement.
- Typed questions are tested for consistency between steps and answers and for valid values; the question wording itself was reviewed by reading, not by an automated check.
