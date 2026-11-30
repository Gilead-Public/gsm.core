# Get started with gsm.core

gsm.core is the analytical foundation of the gsm packages. It provides:

- **The analysis pipeline** that every metric runs:
  [`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md)
  →
  [`Transform_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Transform_Rate.md)
  → `Analyze_*()` →
  [`Flag()`](https://gilead-public.github.io/gsm.core/dev/reference/Flag.md)
  →
  [`Summarize()`](https://gilead-public.github.io/gsm.core/dev/reference/Summarize.md).
- **The data model**: the shape of the data passed between those steps
  and on to reporting.
- **Sample data** (`lSource`, `analytics*` and `reporting*`), simulated
  by gsm.datasim and downloaded on first use.
- **Shared utilities** for logging, thresholds and test data snapshots.

The other packages build on it: gsm.mapping prepares the input data,
gsm.kri and gsm.qtl define metrics as YAML workflows that call these
functions, and gsm.reporting turns the results into reporting tables.

``` r

library(gsm.core)
```

## The analysis pipeline

`analyticsInput` is sample input for the adverse event rate KRI
(`kri0001`): one row per participant, with a numerator (adverse events)
and a denominator (days on study).

``` r

head(analyticsInput)
#>   SubjectID GroupID GroupLevel Numerator Denominator     Metric
#> 1      S061  0X6747       Site         5          54 0.09259259
#> 2    S10485  0X8411       Site         3          31 0.09677419
#> 3    S10543  0X4903       Site         4          38 0.10526316
#> 4      S107  0X4349       Site         1           8 0.12500000
#> 5    S11026  0X5940       Site         4          55 0.07272727
#> 6    S11169   0X239       Site         3          36 0.08333333
```

Each step adds to the previous one:

``` r

dfTransformed <- Transform_Rate(analyticsInput)
dfAnalyzed <- Analyze_NormalApprox(dfTransformed, strType = "rate")
dfFlagged <- Flag(dfAnalyzed, vThreshold = c(-2, -1, 2, 3))
dfSummary <- Summarize(dfFlagged)

head(dfSummary)
#> # A tibble: 6 × 7
#>   GroupID GroupLevel Numerator Denominator Metric Score  Flag
#>   <chr>   <chr>          <int>       <int>  <dbl> <dbl> <dbl>
#> 1 0X768   Site               2           2  1      3.13     2
#> 2 0X3508  Site               4           6  0.667  3.45     2
#> 3 0X9371  Site               5          10  0.5    3.19     2
#> 4 0X383   Site               7          18  0.389  3.14     2
#> 5 0X2025  Site              13          35  0.371  4.13     2
#> 6 0X5512  Site               1           1  1      2.21     1
```

| Step | Function | Output |
|----|----|----|
| Input | [`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md) | One row per participant with numerator and denominator. |
| Transform | [`Transform_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Transform_Rate.md) | One row per group (site) with totals and the metric value. |
| Analyze | [`Analyze_NormalApprox()`](https://gilead-public.github.io/gsm.core/dev/reference/Analyze_NormalApprox.md), [`Analyze_Poisson()`](https://gilead-public.github.io/gsm.core/dev/reference/Analyze_Poisson.md), [`Analyze_Fisher()`](https://gilead-public.github.io/gsm.core/dev/reference/Analyze_Fisher.md), [`Analyze_Identity()`](https://gilead-public.github.io/gsm.core/dev/reference/Analyze_Identity.md) | Adds a `Score` for each group. |
| Flag | [`Flag()`](https://gilead-public.github.io/gsm.core/dev/reference/Flag.md) | Adds a `Flag` from the score and thresholds. |
| Summarize | [`Summarize()`](https://gilead-public.github.io/gsm.core/dev/reference/Summarize.md) | The columns reporting needs, sorted by flag. |

The [Data
Analysis](https://gilead-public.github.io/gsm.core/articles/DataAnalysis.html)
article walks through each step, and the [KRI
Method](https://gilead-public.github.io/gsm.core/dev/articles/KRIMethod.md)
article explains the statistics.

## Running metrics as workflows

In practice, you don’t call these functions one by one. A metric is a
YAML workflow (for example `inst/workflow/2_metrics/kri0001.yaml` in
gsm.kri) whose steps call them with the metric’s settings. The workr
package runs the workflows:

``` r

lMetrics <- workr::MakeWorkflowList(
  strNames = "kri0001",
  strPath = "workflow/2_metrics",
  strPackage = "gsm.kri"
)
lAnalyzed <- workr::RunWorkflows(lMetrics, lMapped)
```

See [Get started with
gsm.kri](https://gilead-public.github.io/gsm.kri/articles/gsm.kri.html)
for a full run, and the [gsm
Extensions](https://gilead-public.github.io/gsm.core/articles/gsmExtensions.html)
article for the workflow YAML format.

## Sample data

| Object | Contents |
|----|----|
| `lSource` | Simulated raw data, one data frame per domain (`Raw_AE`, `Raw_SUBJ`, …). |
| `analyticsInput`, `analyticsSummary` | Input and summary of `kri0001`. |
| `reportingResults`, `reportingGroups`, `reportingMetrics`, `reportingBounds` | Site-level reporting tables. `_country` and `_study` versions hold the other levels. |

The first time you use one, gsm.core downloads it from a gsm.datasim
release that matches your installed gsm packages and caches it. If it
can’t, the object is `NULL` with a warning.
[`testdata_is_available()`](https://gilead-public.github.io/gsm.core/dev/reference/testdata_is_available.md)
checks before you use it, and
[`use_testdata_tag()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md),
[`use_testdata_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md)
and
[`use_testdata_cache_dir()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_cache_dir.md)
control where the data comes from. See
[`?lSource`](https://gilead-public.github.io/gsm.core/dev/reference/lSource.md).

## Next steps

- [Data
  Model](https://gilead-public.github.io/gsm.core/articles/DataModel.html):
  the data at each stage, from raw data to reports.
- [Data
  Analysis](https://gilead-public.github.io/gsm.core/articles/DataAnalysis.html):
  the analysis pipeline step by step.
- [gsm
  Extensions](https://gilead-public.github.io/gsm.core/articles/gsmExtensions.html):
  workflow YAML and extending gsm with new workflows.
