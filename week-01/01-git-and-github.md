# Week 1, Part 1 — Git and GitHub

**Time: ~60–75 minutes.**

Primary material:
**HBC — "Track Changes" for Your Code: An Introduction to Git and GitHub**
<https://hbctraining.github.io/Training-modules/Git-Github>

Work through their lessons. This file covers what you specifically need to do to get
*this* repository onto your GitHub, plus the four commands that carry 95% of daily use.

---

## Why bother, concretely

A repository with three months of commit history reads completely differently from one
with a single commit dated the night before a deadline. The history *is* the evidence —
it shows a person who worked at something steadily, which is exactly the claim your
application needs to make. That's worth more than any individual script in here.

## The mental model

Git tracks **snapshots** of a folder over time. Three places a file can be:

```
working directory  ──git add──▶  staging area  ──git commit──▶  repository
   (your edits)                  (what's next)                  (history)
                                                                     │
                                                                git push
                                                                     ▼
                                                                  GitHub
```

`add` chooses what goes in the next snapshot. `commit` takes the snapshot and attaches a
message. `push` copies snapshots to GitHub. That's it.

## The four commands

```bash
git status                     # what's changed — run this constantly
git add week-01/exercises.R    # stage one file  (git add -A stages everything)
git commit -m "Week 1: first attempt at exercises 1-4"
git push
```

`git status` is the one to over-use. When confused, run it. It usually tells you the
answer and often tells you the exact command you need next.

## Getting this repo onto GitHub

The local repository already exists with an initial commit. You need to create the
remote and connect it — **this part you do yourself**, since it publishes to your account.

1. Go to <https://github.com/new>
2. Repository name: `apply-youRself`
3. **Public** (the whole point is that it's visible) — or private for now if you'd rather
   wait until it has something in it. You can flip it later.
4. **Do not** tick "Add a README", "Add .gitignore", or "Choose a license". The repo
   already has these, and adding them creates a conflict on your first push.
5. Create, then copy the URL it shows you.

Then, in a terminal in this folder:

```bash
git remote add origin https://github.com/AdityaMenon09/apply-youRself.git
git branch -M main
git push -u origin main
```

If it asks you to authenticate, use the browser prompt or a personal access token — not
your account password, which GitHub stopped accepting for git operations.

After that first push, `git push` on its own is enough forever.

## Commit messages

Write what changed and why, not what file you touched. Compare:

```
❌ "update"
❌ "exercises.R"
✅ "Week 1: exercises 1-6, stuck on the Ct-to-numeric conversion"
✅ "Fix: treatment labels had trailing whitespace, str_trim before grouping"
```

The second style is a note to your future self, and to anyone reading the history.
Committing something broken is fine — say so in the message.

## How often to commit

Whenever a thought finishes. A commit per exercise is completely reasonable. Beginners
under-commit because it feels like the code should be "done" first. It shouldn't. The
history is more useful when it's granular.

---

## Checkpoint 1

- [ ] Worked through the HBC Git/GitHub module
- [ ] `apply-youRself` exists on your GitHub
- [ ] `git push` succeeded from this folder
- [ ] You can explain the difference between `add` and `commit` without looking

Then: [`02-r-fundamentals.R`](02-r-fundamentals.R).
