# apply-youRself

Learning R (and later Python) for computational biology, from a wet-lab starting point.

The name works three ways: the `apply()` family in R, the thing you have to do to
actually learn this, and the PhD applications this is all in service of. Rename it
whenever you like — nothing depends on the name.

---

## What this is

A structured, self-paced course built around the
[Harvard Chan Bioinformatics Core (HBC) training materials](https://hbctraining.github.io/main/),
with exercises on a dataset that looks like your own work: qPCR from an mESC cardiac
differentiation experiment with MEHP exposure.

The target is the **Embassy MEXT window in April–May 2027**, with the OIST application
in November 2026 as a side bet. By November you need *one finished small thing*. By
April you need two languages and a real analysis.

## The working contract

> **I set the problem. You attempt it. I review and explain.**
> Not: I write it, you read it.

This matters more than it sounds. The failure mode of learning to code with an AI is
ending up with working code and no mental model — which collapses the first time someone
at an admissions interview asks *why you chose that parameter*. So:

- **Type the code yourself.** Don't paste. Typing is where the syntax sticks.
- **Attempt every exercise before asking for help.** A wrong attempt you can explain is
  worth more than a correct answer you were handed.
- **When you're stuck, say what you expected and what happened.** That's the actual skill.
- Ask me to *review* your code, *explain* an error, or *set harder problems*. Those are
  the useful requests.

## Structure

```
apply-youRself/
├── README.md            you are here
├── resources.md         every link you need, organised by phase
├── progress.md          checkpoint tracker — update it as you go
└── week-01/
    ├── README.md        this week's plan
    ├── 00-setup.md      install R, RStudio, git (Windows)
    ├── 01-git-and-github.md
    ├── 02-r-fundamentals.R    annotated — run it line by line
    ├── exercises.R      10 problems, no solutions
    └── data/
        └── qpcr_cardiac_diff.csv
```

## Getting started

1. Work through [`week-01/00-setup.md`](week-01/00-setup.md) first — R isn't installed on
   this machine yet.
2. Then [`week-01/README.md`](week-01/README.md) for the week's plan.

## Where this is going

| Phase | Weeks | Focus |
|---|---|---|
| 0 | 1 | Setup, git, GitHub |
| 1 | 1–4 | R fundamentals, tidyverse, ggplot2 |
| 2 | 3–6 | The statistics you can't skip |
| 3 | 5–10 | Single-cell analysis in R |
| 4 | 8–12 | The portfolio project |
| 5 | Month 4+ | Python and Scanpy |
| 6 | ongoing | Reproducibility |

Full plan and rationale: see the roadmap artifact.
