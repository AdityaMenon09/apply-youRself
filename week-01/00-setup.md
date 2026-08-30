# Week 1, Part 0 — Setup

**Time: ~60 minutes. Do this first; nothing else works until it's done.**

Checked on this machine: `git` is installed, `python` is installed, **R is not**.

---

## 1. Install R

R is the language. Download from CRAN:

<https://cran.r-project.org/bin/windows/base/>

Click the big **"Download R-x.x.x for Windows"** link, run the installer, accept the
defaults. It'll land in `C:\Program Files\R\R-x.x.x\`.

## 2. Install RStudio

RStudio is the editor you'll actually live in. R is the engine; RStudio is the car.

<https://posit.co/download/rstudio-desktop/>

The page auto-detects Windows. Install with defaults. Open it — it should find R by itself.

**Sanity check.** In the RStudio *Console* pane (bottom left), type this and press Enter:

```r
R.version.string
sessionInfo()
```

If you get a version string back, you're done. If RStudio says it can't find R, restart it.

## 3. Install the packages you'll need this month

In the Console:

```r
install.packages(c("tidyverse", "here", "janitor"))
```

This takes a few minutes and prints a lot of noise. Warnings are usually fine; errors
in red that stop the install are not — send them to me if they happen.

Then check it worked:

```r
library(tidyverse)
```

You should see a "conflicts" message listing `dplyr::filter()` masking `stats::filter()`.
That message is normal and is not an error.

## 4. Configure git

You have git, but it needs to know who you are. Open **Git Bash** (or PowerShell) and run:

```bash
git config --global user.name "Aditya Menon"
git config --global user.email "your-github-email@example.com"
```

Use the email tied to your GitHub account, or your commits won't be linked to your
profile — which matters, because the point of this is that someone can look at it.

Check:

```bash
git config --global --list
```

## 5. Make RStudio behave

RStudio has one genuinely bad default. Turn it off:

**Tools → Global Options → General**

- **Uncheck** "Restore .RData into workspace at startup"
- Set "Save workspace to .RData on exit" to **Never**

Why: leaving these on means your session silently remembers objects from last time, so
your script appears to work when it actually doesn't. This is the single most common
reason a beginner's analysis isn't reproducible. Turn it off now and never think about
it again.

While you're in there: **Code → Editing → check "Insert native pipe operator"** so
`Ctrl+Shift+M` gives you `|>`.

---

## Checkpoint 0

- [ ] `R.version.string` returns a version
- [ ] `library(tidyverse)` loads without an error
- [ ] `git config --global --list` shows your name and email
- [ ] "Restore .RData" is unchecked

Once all four are ticked, go to [`01-git-and-github.md`](01-git-and-github.md).
