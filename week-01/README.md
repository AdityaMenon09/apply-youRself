# Week 1 — Setup, git, and R fundamentals

**Total: ~5 hours.** Split it across the week; two hours in one sitting is plenty.

Primary material this week:
- [HBC — Git and GitHub](https://hbctraining.github.io/Training-modules/Git-Github)
- [HBC — Introduction to R](https://hbctraining.github.io/Intro-to-R-flipped/schedule/links-to-lessons.html)

---

## Order of work

| # | File | Time | What it covers |
|---|---|---|---|
| 0 | [`00-setup.md`](00-setup.md) | 60 min | Install R, RStudio, configure git, fix RStudio's bad defaults |
| 1 | [`01-git-and-github.md`](01-git-and-github.md) | 75 min | HBC git module + getting this repo onto GitHub |
| 2 | [`02-r-fundamentals.R`](02-r-fundamentals.R) | 2 hr | Vectors, indexing, NA, factors, functions, data frames, reading real data |
| 3 | [`exercises.R`](exercises.R) | 90 min+ | Ten problems on the qPCR dataset. No solutions. |

Work them in order. Part 2 is annotated and meant to be run line by line — the
output is the lesson. Part 3 is where the actual learning happens.

## The dataset

`data/qpcr_cardiac_diff.csv` — 146 rows of RT-qPCR from an mESC cardiac differentiation
experiment with MEHP exposure. Days 0/4/8/12, DMSO vs MEHP at 50 and 200 µM, four genes
(Actb, Nkx2-5, Tnnt2, Myh6), three biological replicates.

It's synthetic, but the *mess* is real — inconsistent capitalisation, trailing whitespace,
two date formats, `Undetermined` in a numeric column, a duplicated row, and a `day`
recorded as `"eight"`. Every one of those is something you will hit in exported qPCR data.

There is a real biological result buried in it. Exercise 9 asks you to find it.

## What you should be able to do by Friday

- Read a CSV into R and immediately say what's wrong with it
- Explain the difference between `NA`, `"NA"`, and `"Undetermined"` in this dataset,
  and defend how you handled each
- Subset a data frame by a logical condition without looking anything up
- Write a function with a default argument
- Commit and push without thinking about it

## Checkpoint

- [ ] R and RStudio installed, `library(tidyverse)` loads clean
- [ ] `.RData` restore turned off
- [ ] Repo pushed to GitHub, visible at `github.com/AdityaMenon09/apply-youRself`
- [ ] `02-r-fundamentals.R` run end to end, with all five `>>> YOUR TURN` blanks filled in
- [ ] Exercises 1–7 attempted
- [ ] Exercise 8 attempted, even if it beat you
- [ ] `clean-analysis.R` written and runs from a fresh session
- [ ] At least four commits, with messages that say something

Push it, tell me, and I'll review.

## A note on pace

Five hours is the estimate for the material, not for you. If exercise 8 takes you two
hours on its own, that's normal and it's not wasted — reshaping data is the skill that
separates people who can use R from people who have completed an R tutorial.

If the whole week takes ten hours, you're still on schedule. The plan has eight months
in it. What matters is that you don't stop.
