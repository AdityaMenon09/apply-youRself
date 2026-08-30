# =============================================================================
# Week 1, Part 2 — R fundamentals
#
# HOW TO USE THIS FILE
#   Open it in RStudio. Put your cursor on a line and press Ctrl+Enter to run
#   just that line. Work top to bottom. Read the output every single time —
#   the output is the lesson, not the code.
#
#   Where you see  # >>> YOUR TURN  , stop and type your own answer in the
#   blank line below it before moving on. Don't skip these.
#
# Companion reading (do this alongside, not after):
#   HBC Introduction to R
#   https://hbctraining.github.io/Intro-to-R-flipped/schedule/links-to-lessons.html
#
# Time: ~2 hours, split over two sittings if you like.
# =============================================================================


# -----------------------------------------------------------------------------
# 1. Assignment, and the thing everyone gets wrong first
# -----------------------------------------------------------------------------

# `<-` is assignment. `=` also works but convention is `<-`. Keyboard: Alt+-
ct_value <- 24.6
ct_value

# R has no "declare a type" step. It infers.
class(ct_value)

gene <- "Nkx2-5"
class(gene)

is_induced <- TRUE
class(is_induced)

# Case matters. `Gene` and `gene` are different objects. This will bite you.
# Try running the next line — it errors, and that's the point. Read the error.
# Gene

# >>> YOUR TURN: assign your own name to an object called `operator`, then
#     print it and check its class.



# -----------------------------------------------------------------------------
# 2. Vectors — R's fundamental unit
# -----------------------------------------------------------------------------

# Almost nothing in R is a single value. `ct_value` above was secretly a
# vector of length 1:
length(ct_value)

# Build a vector with c() — "combine"
cts <- c(24.6, 25.1, 24.9, 31.2, 30.8)
cts
length(cts)

# Operations are VECTORISED — they apply to every element at once, no loop.
# This is the single most important idea in R.
cts - 18.5          # subtract a housekeeping Ct from all of them
cts * 2
round(cts, 1)

# Which is why this works and would need a for-loop in most languages:
dct_demo <- cts - 18.5
fc_demo  <- 2^(-dct_demo)
fc_demo

# A vector holds ONE type. Mix them and R silently coerces everything to the
# most permissive type. This is a classic source of silent bugs:
mixed <- c(24.6, 25.1, "Undetermined")
mixed
class(mixed)        # "character" — your numbers just became text

# ...which is exactly what will happen when you read the qPCR file later.

# >>> YOUR TURN: make a vector of the four gene names in this experiment
#     (Actb, Nkx2-5, Tnnt2, Myh6) and call it `genes`.



# -----------------------------------------------------------------------------
# 3. Indexing — getting things back out
# -----------------------------------------------------------------------------

# R counts from 1, not 0. (Python counts from 0. You will mix these up. Everyone does.)
cts[1]
cts[c(1, 3)]
cts[-1]             # NEGATIVE index means "everything except" — unusual, useful

# Logical indexing is where it gets powerful. First, a comparison:
cts > 28            # returns a logical vector, one TRUE/FALSE per element

# Then use that as an index:
cts[cts > 28]       # keep only the elements where the test was TRUE

# Read that inner-to-outer: build a TRUE/FALSE mask, then apply it.
# Nearly all data filtering in R is this idea wearing different clothes.

# >>> YOUR TURN: return only the Ct values below 26.



# -----------------------------------------------------------------------------
# 4. Missing values
# -----------------------------------------------------------------------------

# NA is not zero, not empty string — it's "unknown". It's contagious:
with_na <- c(24.6, NA, 24.9)
mean(with_na)                    # NA — because the answer genuinely is unknown
mean(with_na, na.rm = TRUE)      # tell it to drop them, explicitly

# Test for NA with is.na(). NEVER with == :
is.na(with_na)
with_na == NA                    # all NA — this is the trap. Look at it, remember it.

sum(is.na(with_na))              # count missing — TRUE counts as 1


# -----------------------------------------------------------------------------
# 5. Factors — categorical variables, and a trap
# -----------------------------------------------------------------------------

treatment <- c("DMSO", "MEHP", "MEHP", "DMSO")
treatment_f <- factor(treatment)
treatment_f
levels(treatment_f)              # the allowed categories, alphabetical by default

# Order matters for plotting and modelling. R picks the FIRST level as the
# reference — here "DMSO", which happens to be what you want. It won't always be.
treatment_f <- factor(treatment, levels = c("DMSO", "MEHP"))
levels(treatment_f)

# The classic factor trap: converting a factor straight to numeric gives you
# the LEVEL CODES, not the values. Watch:
days_f <- factor(c(0, 4, 8, 12))
as.numeric(days_f)                          # 1 2 3 4  <- WRONG, these are codes
as.numeric(as.character(days_f))            # 0 4 8 12 <- correct

# Remember that one. It has silently ruined a lot of analyses.


# -----------------------------------------------------------------------------
# 6. Functions
# -----------------------------------------------------------------------------

# You've been calling them all along: c(), length(), mean(), round().
# Arguments can be positional or named. Named is clearer and order-independent:
round(3.14159, digits = 2)
round(digits = 2, x = 3.14159)

# ?help is your first move when a function surprises you. Try it:
# ?round

# Writing one. A delta-Ct calculation you'll use repeatedly:
delta_ct <- function(gene_ct, ref_ct) {
  gene_ct - ref_ct
}

delta_ct(24.6, 18.5)
delta_ct(cts, 18.5)              # vectorised for free, because R is like that

# Default arguments:
fold_change <- function(dct, base = 2) {
  base^(-dct)
}

fold_change(6.1)
fold_change(6.1, base = 10)

# >>> YOUR TURN: write a function `ddct()` that takes a treated delta-Ct and a
#     control delta-Ct and returns 2^-(treated - control).



# -----------------------------------------------------------------------------
# 7. Data frames — the table
# -----------------------------------------------------------------------------

# A data frame is a list of equal-length vectors. Columns have types; rows don't.
df <- data.frame(
  gene = c("Actb", "Nkx2-5", "Tnnt2"),
  ct   = c(18.5, 24.6, 25.6),
  day  = c(8, 8, 8)
)
df

str(df)          # STRUCTURE — the single most useful function in R. Use it constantly.
dim(df)
nrow(df)
ncol(df)
names(df)
summary(df)

# Getting columns out — three equivalent ways:
df$ct
df[["ct"]]
df[, "ct"]

# Rows by condition:
df[df$ct > 20, ]        # note the comma: [rows, columns]

# >>> YOUR TURN: return only the row for Tnnt2, using a logical test on df$gene.



# -----------------------------------------------------------------------------
# 8. Reading real data — and meeting the mess
# -----------------------------------------------------------------------------

library(tidyverse)

# read_csv() (tidyverse) is better than read.csv() (base R): it's faster, it
# doesn't silently convert strings to factors, and it TELLS you what it guessed.
qpcr <- read_csv("week-01/data/qpcr_cardiac_diff.csv")

# Read that column-specification message carefully. It's a report on your data.
qpcr

# Now investigate. These four lines are what you run on any new dataset:
str(qpcr)
dim(qpcr)
summary(qpcr)
head(qpcr, 10)

# Look hard at `ct_value`. It should be a number. What type is it, and why?
class(qpcr$ct_value)

# Find out what non-numeric junk is in there:
unique(qpcr$ct_value[is.na(as.numeric(qpcr$ct_value))])

# And look at the categorical columns — how many distinct treatments are there
# REALLY, versus how many there should be?
unique(qpcr$treatment)
unique(qpcr$gene)
unique(qpcr$day)
unique(qpcr$dose_uM)

# Sit with that output for a minute before you move on. Everything you just
# found is a decision you have to make in the exercises: what does
# "Undetermined" mean numerically? Is "DMSO " the same as "DMSO"? Is a Ct of
# NA the same as a Ct that was never detected?
#
# These are not coding questions. They're experimental-design questions, and
# you already know the answers better than most people learning R do. That is
# your actual advantage here — use it.

# -----------------------------------------------------------------------------
# Done. Now: exercises.R
# -----------------------------------------------------------------------------
