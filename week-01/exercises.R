# =============================================================================
# Week 1 — Exercises
#
# Ten problems on the qPCR dataset. No solutions are provided, on purpose.
#
# THE RULES
#   1. Attempt every one before asking me for anything.
#   2. Type your answer under each problem. Leave your wrong attempts in place —
#      commit them. The history of what you tried is the useful part.
#   3. Each problem states the expected answer or shape so you can self-check.
#   4. When stuck for more than ~15 minutes: commit what you have, then tell me
#      what you expected and what actually happened. Not "it doesn't work".
#
# THE EXPERIMENT
#   mESCs differentiated toward cardiac lineage via embryoid bodies. Sampled at
#   days 0, 4, 8, 12. Three conditions: DMSO vehicle, MEHP 50 uM, MEHP 200 uM.
#   Four genes: Actb (housekeeping), Nkx2-5 (cardiac progenitor), Tnnt2 and
#   Myh6 (cardiomyocyte). Three biological replicates. Ct values by RT-qPCR.
#
#   The data is deliberately messy in the ways real exported qPCR data is messy.
# =============================================================================

library(tidyverse)

qpcr <- read_csv("week-01/data/qpcr_cardiac_diff.csv")


# -----------------------------------------------------------------------------
# 1. How big is it, really?
#    Report the number of rows and columns, and the class of every column.
#    Expected: 146 rows, 9 columns.
#    Then answer in a comment: which columns have the WRONG type, and why?
# -----------------------------------------------------------------------------




# -----------------------------------------------------------------------------
# 2. The treatment column is a mess.
#    How many distinct values does `treatment` contain? How many SHOULD it
#    contain? List the distinct values.
#    Expected: you should find more than 2.
# -----------------------------------------------------------------------------




# -----------------------------------------------------------------------------
# 3. Clean the treatment column.
#    Produce a version with exactly two values: "DMSO" and "MEHP".
#    Hint: look up str_trim() and str_to_upper() from stringr (part of tidyverse).
#    Assign the result back into the data frame as a new column `treatment_clean`.
#    Check your work with table(qpcr$treatment_clean).
#    Expected counts: DMSO 48-ish, MEHP 98-ish (they won't be exactly even —
#    work out why from the experimental design and say so in a comment).
# -----------------------------------------------------------------------------




# -----------------------------------------------------------------------------
# 4. The gene column has the same problem in a subtler form.
#    Find it and fix it. How many genes are there actually?
#    Expected: 4.
# -----------------------------------------------------------------------------




# -----------------------------------------------------------------------------
# 5. ct_value is character, not numeric. Fix it — but think first.
#
#    Non-numeric entries you'll hit: "Undetermined" (13), "n/a" (2), "-" (1),
#    and 2 genuinely empty cells. Note that read_csv() already turned the empty
#    ones into NA for you, but left the other three as text — check why by
#    reading ?read_csv and looking at its `na` argument.
#
#    "Undetermined" is NOT the same thing as a missing measurement. It means
#    the machine ran 40 cycles and never saw amplification. A missing value
#    means no data. These deserve different treatment.
#
#    Decide what to do with each, DO it, and write two or three sentences in a
#    comment justifying your choice. There is no single right answer here, and
#    the justification is worth more than the code.
#
#    Expected: a numeric ct column, plus you should be able to say how many
#    values were "Undetermined" and how many were genuinely missing.
# -----------------------------------------------------------------------------




# -----------------------------------------------------------------------------
# 6. There is one duplicated row and one row with a corrupted `day` value.
#    Find both. Remove or repair them, and say which you chose and why.
#    Hint: duplicated() and janitor::get_dupes() both work. So does
#    unique(qpcr$day) for the second problem.
# -----------------------------------------------------------------------------




# -----------------------------------------------------------------------------
# 7. Housekeeping sanity check.
#    Compute the mean Actb Ct for each combination of day and treatment.
#    Actb is the loading control — it should be roughly flat across everything.
#    Is it? Report the range.
#    Expected: all means should sit within about 1 Ct of each other. If yours
#    don't, something in steps 3-6 went wrong — go back.
# -----------------------------------------------------------------------------




# -----------------------------------------------------------------------------
# 8. Delta-Ct.
#    For every sample, compute dCt = Ct(gene) - Ct(Actb), matching on day,
#    treatment, dose and replicate.
#
#    This is the hardest problem in the set and it's where you'll actually
#    learn something. You need to get the Actb value onto the same row as each
#    target gene. Two routes: reshape the table wider, or join it to itself.
#    Either is fine. Struggle with it before asking.
#
#    Expected: a table with one row per non-Actb measurement and a `dct` column.
# -----------------------------------------------------------------------------




# -----------------------------------------------------------------------------
# 9. The biological question.
#    Using your dCt values: does MEHP change the induction of the cardiac
#    genes across the differentiation time course, relative to DMSO?
#
#    Answer it numerically — a summary table is fine, you don't have ggplot2
#    yet. State the direction of the effect and whether it looks dose-dependent.
#    Then check Actb behaves differently to the cardiac genes, and say why that
#    matters for the interpretation.
#
#    Write your conclusion as a comment, in one or two sentences, the way you'd
#    write it in a results section.
# -----------------------------------------------------------------------------




# -----------------------------------------------------------------------------
# 10. Make it reproducible.
#     Take everything above and write a single clean script, top to bottom,
#     that goes from reading the raw CSV to the summary table in exercise 9,
#     with no dead ends and no exploratory junk.
#
#     Save it as week-01/clean-analysis.R. Restart R (Session > Restart R,
#     Ctrl+Shift+F10), source the file, and confirm it runs start to finish
#     without error on a fresh session.
#
#     This is the actual deliverable. A script that only works because of
#     objects lingering in your environment is the most common way analyses
#     silently break — and the reason you turned off "Restore .RData" in setup.
# -----------------------------------------------------------------------------




# =============================================================================
# When you're done:
#   git add -A
#   git commit -m "Week 1: exercises 1-10"
#   git push
#
# Then tell me it's up and I'll review it. Ask me to explain anything that
# fought you — especially exercise 8.
# =============================================================================
