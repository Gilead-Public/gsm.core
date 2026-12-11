# Category Distributions with Input_Rate_Dist()

## Introduction

A metric such as the adverse event (AE) rate is a ratio of a numerator
and a denominator per group (e.g. per site).
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md)
calculates those two numbers.
[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
explains them: it breaks the numerator and/or the denominator down by
one or more category columns, so a reviewer can see, for example, how
many of a site’s AEs were serious, or which reasons participants gave
for stopping treatment. These breakdowns feed the category widgets in
the CTQ Oversight Dashboard (COD) Study View.

This article covers:

- what
  [`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
  computes and how it relates to
  [`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md),
- the structure of its output,
- worked examples using `lSource`,
- how its output reconciles with
  [`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md),
  and
- how to add it to a metric workflow to produce
  `Analysis_Distributions`.

[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
is experimental, so its arguments and output may change.

## Relationship to `Input_Rate()`

[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
takes every argument of
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md),
with the same meaning, plus three new ones:

| Argument | Description |
|----|----|
| `dfSubjects`, `dfNumerator`, `dfDenominator`, `strGroupCol`, `strGroupLevel`, `strSubjectCol`, `strNumeratorMethod`, `strDenominatorMethod`, `strNumeratorCol`, `strDenominatorCol` | Same as [`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md). |
| `strNumeratorCatCols` | Column(s) in `dfNumerator` to break the numerator down by. `NULL` (default) gives no numerator breakdowns. |
| `strDenominatorCatCols` | Column(s) in `dfDenominator` to break the denominator down by. `NULL` (default) gives no denominator breakdowns. |
| `strCatDelim` | Delimiter for splitting multi-value cells (e.g. `","` for `"Adverse Event, Lack of Efficacy"`). `NULL` (default) means no splitting. It applies to every category column. |

Internally,
[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
calls
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md)
with the shared arguments. It applies the same input checks and drops
the same participants (those not in `dfSubjects` or without a group).
Each group’s numerator and denominator from
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md)
become the `Total` of that group’s breakdowns, so **`Total` always
matches the metric’s `Analysis_Input`**.

The diagram below shows the steps. Purple steps reuse
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md);
orange steps are specific to
[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md).
The numbers are from the small example in the next section.

Reused:
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md)
and tables built from its output New in
[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
Repeated for every side × category column

**① Check the arguments**

Do the category columns exist? Is `strCatDelim` a single, non-empty
string?

**② Run
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md)**

Same arguments → one row per participant with `Numerator` and
`Denominator`.  
Same input checks, and the same participants dropped, as the metric.

**③a Group totals**

Sum per group → each breakdown's `Total`

| GroupID | Numerator | Denominator |
|---------|-----------|-------------|
| 001     | 2         | 6           |
| 002     | 1         | 3           |
| 003     | 0         | 2           |

**③b Participant → group**

From the
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md)
output, so breakdowns keep exactly the metric's participants

| SubjectID | GroupID |
|-----------|---------|
| S01 … S06 | 001     |
| S07 … S09 | 002     |
| S10, S11  | 003     |

④ For each side (Numerator, Denominator) × each category column

1**Weight**`"Count"` → 1 per record  
`"Sum"` → the value column (missing → 0)

2**Split**Split on `strCatDelim`, trim, de-duplicate; missing or blank →
`"Not recorded"`

3**Join to group**Inner join to ③b; one row per record × category

4**Count**Per group × category:  
`Count` = Σ weight  
`Participants` = distinct IDs

5**Fill the grid**Every group × every category seen; missing → 0; add
`Total` and `Percent`

**⑤ Stack the breakdowns**

One table with fixed columns and types; empty (zero rows) when no
category columns are given.

## A small example

Here is a small, made-up ineligibility metric: 11 enrolled participants
at 3 sites. The numerator is the ineligible participants, broken down by
the inclusion/exclusion criteria they failed (a multi-value column,
delimited by `"|"`). The denominator is all enrolled participants,
broken down by eligibility status.

``` r

dfSubjects <- data.frame(
  subjid = sprintf("S%02d", 1:11),
  invid = rep(c("001", "002", "003"), times = c(6, 3, 2))
)

dfNumerator <- data.frame(
  subjid = c("S01", "S02", "S07"),
  ietestcd_concat = c("EXCL07 | INCL06", "EXCL07", "INCL03|INCL03")
)

dfDenominator <- dfSubjects %>%
  mutate(eligibility_status = c(
    "Ineligible", "Ineligible", "Eligible", "Eligible", "Eligible", "Eligible", # site 001
    "Ineligible", "Eligible", NA, # site 002
    "Eligible", "Eligible" # site 003
  ))
```

``` r

dfMockDist <- Input_Rate_Dist(
  dfSubjects = dfSubjects,
  dfNumerator = dfNumerator,
  dfDenominator = dfDenominator,
  strSubjectCol = "subjid",
  strGroupCol = "invid",
  strGroupLevel = "Site",
  strNumeratorCatCols = "ietestcd_concat",
  strDenominatorCatCols = "eligibility_status",
  strCatDelim = "|"
)
```

Step ④ first turns each cell into a set of categories:

SubjectCellCategories S01"EXCL07 \| INCL06"→EXCL07INCL06split and
trimmed S02"EXCL07"→EXCL07 S07"INCL03\|INCL03"→INCL03a repeated value
counts once S09NA→Not recordedmissing or blank (denominator)

It then counts the categories per site and fills in every site ×
category combination:

``` r

knitr::kable(dfMockDist, digits = 3)
```

| GroupID | GroupLevel | Source | Variable | Category | Count | Participants | Total | Percent |
|:---|:---|:---|:---|:---|---:|---:|---:|---:|
| 001 | Site | Numerator | ietestcd_concat | EXCL07 | 2 | 2 | 2 | 1.000 |
| 001 | Site | Numerator | ietestcd_concat | INCL03 | 0 | 0 | 2 | 0.000 |
| 001 | Site | Numerator | ietestcd_concat | INCL06 | 1 | 1 | 2 | 0.500 |
| 002 | Site | Numerator | ietestcd_concat | EXCL07 | 0 | 0 | 1 | 0.000 |
| 002 | Site | Numerator | ietestcd_concat | INCL03 | 1 | 1 | 1 | 1.000 |
| 002 | Site | Numerator | ietestcd_concat | INCL06 | 0 | 0 | 1 | 0.000 |
| 003 | Site | Numerator | ietestcd_concat | EXCL07 | 0 | 0 | 0 | NA |
| 003 | Site | Numerator | ietestcd_concat | INCL03 | 0 | 0 | 0 | NA |
| 003 | Site | Numerator | ietestcd_concat | INCL06 | 0 | 0 | 0 | NA |
| 001 | Site | Denominator | eligibility_status | Eligible | 4 | 4 | 6 | 0.667 |
| 001 | Site | Denominator | eligibility_status | Ineligible | 2 | 2 | 6 | 0.333 |
| 001 | Site | Denominator | eligibility_status | Not recorded | 0 | 0 | 6 | 0.000 |
| 002 | Site | Denominator | eligibility_status | Eligible | 1 | 1 | 3 | 0.333 |
| 002 | Site | Denominator | eligibility_status | Ineligible | 1 | 1 | 3 | 0.333 |
| 002 | Site | Denominator | eligibility_status | Not recorded | 1 | 1 | 3 | 0.333 |
| 003 | Site | Denominator | eligibility_status | Eligible | 2 | 2 | 2 | 1.000 |
| 003 | Site | Denominator | eligibility_status | Ineligible | 0 | 0 | 2 | 0.000 |
| 003 | Site | Denominator | eligibility_status | Not recorded | 0 | 0 | 2 | 0.000 |

The output shows each of the rules:

- **Multi-value cells are split.** Site 001 has 2 ineligible
  participants (`Total = 2`), but 3 criterion rows: S01 failed `EXCL07`
  and `INCL06`, and S02 failed `EXCL07`. The numerator `Count`s add up
  to 3, more than `Total`.
- **Missing values are `"Not recorded"`.** S09’s missing eligibility
  status is counted in the `"Not recorded"` category instead of being
  dropped, so the denominator breakdown still adds up to `Total`.
- **Every group gets every category.** Each site has a row for each of
  the 3 criteria and each of the 3 eligibility statuses, with
  `Count = 0` and `Participants = 0` where it has none. Categories are
  sorted alphabetically, with `"Not recorded"` last.
- **`Percent` is `NA` when `Total` is 0.** Site 003 has no ineligible
  participants, so its numerator rows have `Total = 0` and
  `Percent = NA`.

## Output structure

[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
returns one row per group × source × variable × category:

| Column | Description |
|----|----|
| `GroupID` | The group ID (e.g. the site). |
| `GroupLevel` | The group type (e.g. `"Site"`), from `strGroupLevel`. |
| `Source` | `"Numerator"` or `"Denominator"`: which side of the metric the row breaks down. |
| `Variable` | The category column name (from `strNumeratorCatCols` or `strDenominatorCatCols`). |
| `Category` | The category value; `"Not recorded"` when missing or blank. |
| `Count` | With the `"Count"` method, the number of records in the category. With `"Sum"`, the sum of `strNumeratorCol` / `strDenominatorCol` in the category. |
| `Participants` | The number of distinct participants with a record in the category. |
| `Total` | The group’s numerator or denominator from [`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md). |
| `Percent` | `Count / Total`; `NA` when `Total` is 0. |

When no category columns are given, the result is an empty data frame
with these columns.

`Count` and `Participants` differ when a participant has more than one
record in a category (e.g. several serious AEs), or with the `"Sum"`
method, where `Count` is a sum of values (e.g. days) rather than a
number of records.

## Worked examples with `lSource`

The examples below use `lSource`, the example raw data served by
[gsm.core](https://gilead-public.github.io/gsm.core) (see [Using the gsm
Test
Data](https://gilead-public.github.io/gsm.core/dev/articles/TestData.md)).
`lSource$Raw_SUBJ` has the participant-level columns that the gsm.kri
metrics read from the mapped `Mapped_SUBJ` table, so it can stand in for
it.

### A single-value column: AEs by seriousness

The AE metric (gsm.kri `kri0001`) counts AE records per site and divides
by the participants’ total days on study (`timeonstudy`, summed with the
`"Sum"` method). To see how many of each site’s AEs were serious, break
the numerator down by `aeser`:

``` r

dfSubj <- gsm.core::lSource$Raw_SUBJ
dfAE <- gsm.core::lSource$Raw_AE

dfAEDist <- Input_Rate_Dist(
  dfSubjects = dfSubj,
  dfNumerator = dfAE,
  dfDenominator = dfSubj,
  strSubjectCol = "subjid",
  strGroupCol = "invid",
  strGroupLevel = "Site",
  strNumeratorMethod = "Count",
  strDenominatorMethod = "Sum",
  strDenominatorCol = "timeonstudy",
  strNumeratorCatCols = "aeser"
)
```

For the site with the most AEs:

``` r

strAESite <- dfAEDist %>%
  slice_max(Total, n = 1, with_ties = FALSE) %>%
  pull(GroupID)

dfAEDist %>%
  filter(GroupID == strAESite) %>%
  knitr::kable(digits = 3)
```

| GroupID | GroupLevel | Source    | Variable | Category | Count | Participants | Total | Percent |
|:--------|:-----------|:----------|:---------|:---------|------:|-------------:|------:|--------:|
| 0X2516  | Site       | Numerator | aeser    | N        |    72 |           21 |    85 |   0.847 |
| 0X2516  | Site       | Numerator | aeser    | Y        |    13 |           10 |    85 |   0.153 |

Each AE has exactly one `aeser` value, so the `Count`s add up to
`Total`, the site’s number of AEs. `Participants` is the number of
participants at the site with at least one AE in the category.

### A multi-value column: premature treatment discontinuation reasons

The premature treatment discontinuation metric (gsm.kri `kri0007-2`)
uses dosed participants as the denominator and dosed participants who
did not complete study drug as the numerator. A participant can have
more than one discontinuation reason, stored in one comma-separated
cell:

``` r

dfDosed <- dfSubj %>% filter(drv_ip_dosed == "Y")
dfDiscontinued <- dfDosed %>% filter(drv_drg_completion == "N")

dfDiscontinued %>%
  count(drv_premature_discontinuation_reason, sort = TRUE) %>%
  head(10)
#>        drv_premature_discontinuation_reason  n
#> 1                                      <NA> 76
#> 2                        Protocol Deviation 22
#> 3                     Withdrawal by Subject 16
#> 4                        Physician Decision 14
#> 5                         Lost to Follow-up 13
#> 6                       Progressive Disease 13
#> 7                          Lack of Efficacy 12
#> 8                             Adverse Event 11
#> 9   Progressive Disease, Physician Decision  2
#> 10 Withdrawal by Subject, Lost to Follow-up  2
```

Split the reasons on `","` with `strCatDelim`, and break the denominator
down by the drug completion status `drv_drg_completion`:

``` r

dfDiscDist <- Input_Rate_Dist(
  dfSubjects = dfDosed,
  dfNumerator = dfDiscontinued,
  dfDenominator = dfDosed,
  strSubjectCol = "subjid",
  strGroupCol = "invid",
  strGroupLevel = "Site",
  strNumeratorMethod = "Count",
  strDenominatorMethod = "Count",
  strNumeratorCatCols = "drv_premature_discontinuation_reason",
  strDenominatorCatCols = "drv_drg_completion",
  strCatDelim = ","
)
```

For the site whose reason counts exceed its number of discontinued
participants by the most:

``` r

strDiscSite <- dfDiscDist %>%
  filter(Source == "Numerator") %>%
  group_by(GroupID) %>%
  summarise(Excess = sum(Count) - first(Total)) %>%
  slice_max(Excess, n = 1, with_ties = FALSE) %>%
  pull(GroupID)

dfDiscDist %>%
  filter(GroupID == strDiscSite) %>%
  knitr::kable(digits = 3)
```

| GroupID | GroupLevel | Source | Variable | Category | Count | Participants | Total | Percent |
|:---|:---|:---|:---|:---|---:|---:|---:|---:|
| 0X1347 | Site | Numerator | drv_premature_discontinuation_reason | Adverse Event | 0 | 0 | 4 | 0.000 |
| 0X1347 | Site | Numerator | drv_premature_discontinuation_reason | Lack of Efficacy | 0 | 0 | 4 | 0.000 |
| 0X1347 | Site | Numerator | drv_premature_discontinuation_reason | Lost to Follow-up | 0 | 0 | 4 | 0.000 |
| 0X1347 | Site | Numerator | drv_premature_discontinuation_reason | Physician Decision | 2 | 2 | 4 | 0.500 |
| 0X1347 | Site | Numerator | drv_premature_discontinuation_reason | Progressive Disease | 2 | 2 | 4 | 0.500 |
| 0X1347 | Site | Numerator | drv_premature_discontinuation_reason | Protocol Deviation | 0 | 0 | 4 | 0.000 |
| 0X1347 | Site | Numerator | drv_premature_discontinuation_reason | Withdrawal by Subject | 0 | 0 | 4 | 0.000 |
| 0X1347 | Site | Numerator | drv_premature_discontinuation_reason | Not recorded | 1 | 1 | 4 | 0.250 |
| 0X1347 | Site | Denominator | drv_drg_completion | N | 4 | 4 | 7 | 0.571 |
| 0X1347 | Site | Denominator | drv_drg_completion | Potential No | 1 | 1 | 7 | 0.143 |
| 0X1347 | Site | Denominator | drv_drg_completion | Y | 1 | 1 | 7 | 0.143 |
| 0X1347 | Site | Denominator | drv_drg_completion | Not recorded | 1 | 1 | 7 | 0.143 |

A participant whose reason is, say,
`"Lost to Follow-up, Progressive Disease"` is counted once under
`Lost to Follow-up` and once under `Progressive Disease`, so the
numerator `Count`s can add up to more than `Total`. Each numerator
`Percent` is still a share of the site’s discontinued participants: the
proportion who gave that reason.

### The `"Sum"` method

With the `"Sum"` method, `Count` is the sum of the value column within
the category. Add a denominator breakdown by `sex` to the AE example,
where the denominator sums `timeonstudy`:

``` r

dfAESexDist <- Input_Rate_Dist(
  dfSubjects = dfSubj,
  dfNumerator = dfAE,
  dfDenominator = dfSubj,
  strSubjectCol = "subjid",
  strGroupCol = "invid",
  strGroupLevel = "Site",
  strNumeratorMethod = "Count",
  strDenominatorMethod = "Sum",
  strDenominatorCol = "timeonstudy",
  strNumeratorCatCols = "aeser",
  strDenominatorCatCols = "sex"
)

dfAESexDist %>%
  filter(GroupID == strAESite, Source == "Denominator") %>%
  knitr::kable(digits = 3)
```

| GroupID | GroupLevel | Source | Variable | Category | Count | Participants | Total | Percent |
|:---|:---|:---|:---|:---|---:|---:|---:|---:|
| 0X2516 | Site | Denominator | sex | F | 406 | 11 | 776 | 0.523 |
| 0X2516 | Site | Denominator | sex | M | 370 | 10 | 776 | 0.477 |

Here `Count` is the days on study contributed by each sex, `Total` is
the site’s total days on study (the AE rate’s denominator), and
`Participants` is still a number of people. A missing `timeonstudy`
contributes 0 days, as in
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md),
but the participant is still counted in `Participants`.

### `"Not recorded"` and zero-filled categories

Missing and blank values are never dropped. In `lSource`,
`drv_drg_completion` is blank for some dosed participants, and some
discontinued participants have no recorded reason. Both are reported as
`"Not recorded"`:

``` r

dfDiscDist %>%
  filter(Category == "Not recorded") %>%
  group_by(Source, Variable) %>%
  summarise(Count = sum(Count), Participants = sum(Participants), .groups = "drop") %>%
  knitr::kable()
```

| Source      | Variable                             | Count | Participants |
|:------------|:-------------------------------------|------:|-------------:|
| Denominator | drv_drg_completion                   |   276 |          276 |
| Numerator   | drv_premature_discontinuation_reason |    76 |           76 |

Every site also gets a row for every category seen anywhere in the study
for that variable, even when the site has none, so each site has the
same number of rows per variable:

``` r

dfDiscDist %>%
  count(GroupID, Source, Variable, name = "Categories") %>%
  distinct(Source, Variable, Categories) %>%
  knitr::kable()
```

| Source      | Variable                             | Categories |
|:------------|:-------------------------------------|-----------:|
| Denominator | drv_drg_completion                   |          4 |
| Numerator   | drv_premature_discontinuation_reason |          8 |

``` r


dfDiscDist %>%
  summarise(
    Rows = n(),
    ZeroFilledRows = sum(Count == 0 & Participants == 0)
  ) %>%
  knitr::kable()
```

| Rows | ZeroFilledRows |
|-----:|---------------:|
| 1704 |           1196 |

This lets the dashboard show the same categories for every site. Sites
with no AEs at all have `Total = 0` and `Percent = NA`:

``` r

dfAEDist %>%
  filter(Total == 0) %>%
  head(4) %>%
  knitr::kable(digits = 3)
```

| GroupID | GroupLevel | Source    | Variable | Category | Count | Participants | Total | Percent |
|:--------|:-----------|:----------|:---------|:---------|------:|-------------:|------:|--------:|
| 0X3508  | Site       | Numerator | aeser    | N        |     0 |            0 |     0 |      NA |
| 0X3508  | Site       | Numerator | aeser    | Y        |     0 |            0 |     0 |      NA |
| 0X6149  | Site       | Numerator | aeser    | N        |     0 |            0 |     0 |      NA |
| 0X6149  | Site       | Numerator | aeser    | Y        |     0 |            0 |     0 |      NA |

## Reconciliation

Because `Total` comes from
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md),
the breakdowns reconcile with the metric by construction. You can check
this on any output.

**`Total` matches
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md).**
Run
[`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md)
with the same arguments, sum per site, and compare:

``` r

dfAEInput <- Input_Rate(
  dfSubjects = dfSubj,
  dfNumerator = dfAE,
  dfDenominator = dfSubj,
  strSubjectCol = "subjid",
  strGroupCol = "invid",
  strGroupLevel = "Site",
  strNumeratorMethod = "Count",
  strDenominatorMethod = "Sum",
  strDenominatorCol = "timeonstudy"
)

dfInputTotals <- dfAEInput %>%
  group_by(GroupID) %>%
  summarise(Numerator = sum(Numerator), Denominator = sum(Denominator))

dfDistTotals <- dfAESexDist %>%
  distinct(GroupID, Source, Total) %>%
  tidyr::pivot_wider(names_from = Source, values_from = Total)

dfInputTotals %>%
  inner_join(dfDistTotals, by = "GroupID", suffix = c("_Input", "_Dist")) %>%
  summarise(
    Sites = n(),
    NumeratorMatches = all(Numerator_Input == Numerator_Dist),
    DenominatorMatches = all(Denominator_Input == Denominator_Dist)
  ) %>%
  knitr::kable()
```

| Sites | NumeratorMatches | DenominatorMatches |
|------:|:-----------------|:-------------------|
|   150 | TRUE             | TRUE               |

**Σ `Count` = `Total` for single-value variables.** When each record has
exactly one category (including `"Not recorded"`), the `Count`s within
each site add up to `Total`, with either method:

``` r

dfAESexDist %>%
  group_by(GroupID, Source, Variable) %>%
  summarise(SumCount = sum(Count), Total = first(Total), .groups = "drop") %>%
  group_by(Source, Variable) %>%
  summarise(AllSitesReconcile = all(SumCount == Total), .groups = "drop") %>%
  knitr::kable()
```

| Source      | Variable | AllSitesReconcile |
|:------------|:---------|:------------------|
| Denominator | sex      | TRUE              |
| Numerator   | aeser    | TRUE              |

**Σ `Count` can exceed `Total` for multi-value variables.** When
`strCatDelim` splits a cell, a record counts once in *each* of its
categories, so the `Count`s can add up to more than `Total`. They do so
at the sites with a participant who gave more than one reason:

``` r

dfDiscDist %>%
  group_by(GroupID, Source, Variable) %>%
  summarise(SumCount = sum(Count), Total = first(Total), .groups = "drop") %>%
  group_by(Source, Variable) %>%
  summarise(
    SitesEqual = sum(SumCount == Total),
    SitesOver = sum(SumCount > Total),
    SitesUnder = sum(SumCount < Total),
    .groups = "drop"
  ) %>%
  knitr::kable()
```

| Source | Variable | SitesEqual | SitesOver | SitesUnder |
|:---|:---|---:|---:|---:|
| Denominator | drv_drg_completion | 142 | 0 | 0 |
| Numerator | drv_premature_discontinuation_reason | 129 | 13 | 0 |

With the `"Count"` method, the sum is never less than `Total`, because
every record is in at least one category. And because a record counts at
most once per category, a single category’s `Count` never exceeds
`Total`, so its `Percent` is at most 100%.

## Using `Input_Rate_Dist()` in a workflow

In a metric workflow,
[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
runs as an extra step that saves `Analysis_Distributions`, which is then
added to the `lAnalysis` list the workflow returns. The excerpt below is
the gsm.kri
[`kri0007-2.yaml`](https://github.com/Gilead-Public/gsm.kri/blob/dev/inst/workflow/2_metrics/kri0007-2.yaml)
workflow with the transform, analyze, flag and summarize steps left out:

``` yaml
meta:
  Type: Analysis
  ID: kri0007-2
  GroupLevel: Site
spec:
  Mapped_SUBJ:
    subjid:
      type: character
    invid:
      type: character
    drv_ip_dosed:
      type: character
    drv_drg_completion:
      type: character
steps:
  - output: Temp_DOSED
    name: workr::RunQuery
    params:
      df: Mapped_SUBJ
      strQuery: "SELECT * FROM df WHERE drv_ip_dosed = 'Y'"
  - output: Temp_DISCONTINUED
    name: workr::RunQuery
    params:
      df: Mapped_SUBJ
      strQuery: "SELECT * FROM df WHERE drv_ip_dosed = 'Y' AND drv_drg_completion = 'N'"
  - output: Analysis_Input
    name: gsm.core::Input_Rate
    params:
      dfSubjects: Temp_DOSED
      dfNumerator: Temp_DISCONTINUED
      dfDenominator: Temp_DOSED
      strSubjectCol: subjid
      strGroupCol: invid
      strGroupLevel: GroupLevel
      strNumeratorMethod: Count
      strDenominatorMethod: Count
  # ... Analysis_Transformed, Analysis_Analyzed, Analysis_Flagged and
  # Analysis_Summary steps ...
  - output: Analysis_Distributions
    name: gsm.core::Input_Rate_Dist
    params:
      dfSubjects: Temp_DOSED
      dfNumerator: Temp_DISCONTINUED
      dfDenominator: Temp_DOSED
      strSubjectCol: subjid
      strGroupCol: invid
      strGroupLevel: GroupLevel
      strNumeratorMethod: Count
      strDenominatorMethod: Count
      strNumeratorCatCols: drv_premature_discontinuation_reason
      strDenominatorCatCols: drv_drg_completion
      strCatDelim: ","
  - output: lAnalysis
    name: list
    params:
      ID: ID
      Analysis_Input: Analysis_Input
      Analysis_Distributions: Analysis_Distributions
```

When adding distributions to a metric:

- Pass
  [`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
  the same data frames and arguments as the metric’s
  [`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md)
  step, so `Total` matches `Analysis_Input`.
- Add the step after the metric’s own steps, so the metric and its step
  order are unchanged.
- Add `Analysis_Distributions` to the final `lAnalysis` list; reporting
  looks for it by that name.
- [`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
  errors when a category column is missing. If a column isn’t delivered
  for every study, add it before this step (e.g. as missing values,
  which are reported as `"Not recorded"`). See gsm.kri
  [`kri0006.yaml`](https://github.com/Gilead-Public/gsm.kri/blob/dev/inst/workflow/2_metrics/kri0006.yaml)
  for an example.

Running this workflow on `lSource` gives the same result as calling
[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
directly in the multi-value example above:

``` r

lWorkflow <- yaml::read_yaml(strWorkflowPath)
lAnalysis <- workr::RunWorkflow(lWorkflow, lData = list(Mapped_SUBJ = dfSubj))

names(lAnalysis)
#> [1] "ID"                     "Analysis_Input"         "Analysis_Distributions"
all.equal(lAnalysis$Analysis_Distributions, dfDiscDist)
#> [1] TRUE
```

### From `Analysis_Distributions` to `Reporting_Distributions`

In the reporting stage, the
[`Distributions.yaml`](https://github.com/Gilead-Public/gsm.reporting/blob/dev/inst/workflow/3_reporting/Distributions.yaml)
workflow in `{gsm.reporting}` stacks the `Analysis_Distributions` of
every metric into one `Reporting_Distributions` table:

``` yaml
steps:
  # ... capture strStudyID from Mapped_STUDY ...
  - output: Reporting_Distributions
    name: gsm.reporting::BindResults
    params:
      lAnalysis: lAnalyzed
      strName: "Analysis_Distributions"
      strStudyID: strStudyID
      dSnapshotDate: dSnapshotDate
```

`gsm.reporting::BindResults()` adds `MetricID`, `SnapshotDate` and
`StudyID` columns to the `Analysis_Distributions` rows. Metrics without
`Analysis_Distributions` are skipped, so distributions can be added to
metrics one at a time.

## Explore interactively

The requirement for configurable metric distributions
([gsm.roadmap#617](https://github.com/Gilead-BioStats/gsm.roadmap/issues/617))
has two companion pages, available to gsm.roadmap collaborators:

- The [visual
  walkthrough](https://verbose-adventure-n3e8z65.pages.github.io/artifacts/build/617_input-rate-dist-walkthrough.html),
  which the diagrams in this article are adapted from.
- An [interactive webR
  demo](https://verbose-adventure-n3e8z65.pages.github.io/artifacts/build/617_input-rate-dist-webr-demo.html)
  that runs
  [`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
  in the browser on any dataset in the mapped data layer built from
  `lSource`, with presets for every gsm.kri metric and a reconciliation
  tab.
