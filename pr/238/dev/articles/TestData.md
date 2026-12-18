# Using the gsm Test Data

## Introduction

[gsm.core](https://gilead-public.github.io/gsm.core) exports example
data that the gsm packages use in examples, tests, vignettes, and
reports: `lSource` (raw source data), `analytics*` (analysis tables),
and `reporting*` (reporting tables). These objects aren’t stored in
[gsm.core](https://gilead-public.github.io/gsm.core). Instead,
[`{gsm.datasim}`](https://gilead-public.github.io/gsm.datasim/)
simulates a study, runs it through the gsm pipeline, and publishes the
results as a *test data release*. The first time you use one of these
objects, [gsm.core](https://gilead-public.github.io/gsm.core) downloads
it from the release that matches your installed gsm packages, checks it,
and caches it.

This article covers how to use the data: loading it, choosing which
release it comes from, managing the cache, and skipping code when the
data isn’t available.

## Loading the data

Use the objects like any other package data:

``` r

names(gsm.core::lSource)
#>  [1] "Raw_STUDY"           "Raw_SITE"            "Raw_SUBJ"           
#>  [4] "Raw_ENROLL"          "Raw_VISIT"           "Raw_STUDCOMP"       
#>  [7] "Raw_AE"              "Raw_BURDEN"          "Raw_IE"             
#> [10] "Raw_LB"              "Raw_OverallResponse" "Raw_PD"             
#> [13] "Raw_Randomization"   "Raw_SDRGCOMP"        "Raw_SDRWORKLOAD"    
#> [16] "Raw_Consents"        "Raw_PK"              "Raw_DATACHG"        
#> [19] "Raw_DATAENT"         "Raw_Death"           "Raw_QUERY"          
#> [22] "Raw_VS"
head(gsm.core::reportingResults)
#>          StudyID GroupLevel GroupID         MetricID SnapshotDate
#> 1 AA-AA-000-0000       Site   0X100 Analysis_kri0001   2025-04-01
#> 2 AA-AA-000-0000       Site  0X1190 Analysis_kri0001   2025-04-01
#> 3 AA-AA-000-0000       Site  0X1284 Analysis_kri0001   2025-04-01
#> 4 AA-AA-000-0000       Site  0X1347 Analysis_kri0001   2025-04-01
#> 5 AA-AA-000-0000       Site  0X1437 Analysis_kri0001   2025-04-01
#> 6 AA-AA-000-0000       Site  0X1496 Analysis_kri0001   2025-04-01
#>   SnapshotDate_Previous Numerator Denominator     Metric      Score Flag
#> 1                  <NA>         4          54 0.07407407 -0.1894913    0
#> 2                  <NA>         2          32 0.06250000 -0.3068615    0
#> 3            2025-03-01        45         545 0.08256881 -0.1143639    0
#> 4            2025-03-01        29         414 0.07004831 -0.7260913    0
#> 5            2025-03-01        54         605 0.08925620  0.2839646    0
#> 6                  <NA>         1          28 0.03571429         NA   NA
#>   Numerator_Previous Denominator_Previous Metric_Previous Score_Previous
#> 1                 NA                   NA              NA             NA
#> 2                 NA                   NA              NA             NA
#> 3                 28                  256       0.1093750     -0.7187040
#> 4                 26                  193       0.1347150      0.2822671
#> 5                 36                  299       0.1204013     -0.2858662
#> 6                 NA                   NA              NA             NA
#>   Flag_Previous Numerator_Change Denominator_Change Metric_Change Score_Change
#> 1            NA               NA                 NA            NA           NA
#> 2            NA               NA                 NA            NA           NA
#> 3             0               17                289   -0.02680619    0.6043401
#> 4             0                3                221   -0.06466672   -1.0083584
#> 5             0               18                306   -0.03114514    0.5698308
#> 6            NA               NA                 NA            NA           NA
#>   Flag_Change Numerator_PercentChange Denominator_PercentChange
#> 1          NA                      NA                        NA
#> 2          NA                      NA                        NA
#> 3           0                60.71429                  112.8906
#> 4           0                11.53846                  114.5078
#> 5           0                50.00000                  102.3411
#> 6          NA                      NA                        NA
#>   Metric_PercentChange Score_PercentChange Flag_PercentChange
#> 1                   NA                  NA                 NA
#> 2                   NA                  NA                 NA
#> 3            -24.50852           -84.08749                 NA
#> 4            -48.00260          -357.23550                 NA
#> 5            -25.86777          -199.33480                 NA
#> 6                   NA                  NA                 NA
```

[`testdata_object_names()`](https://gilead-public.github.io/gsm.core/dev/reference/testdata_object_names.md)
lists every object served this way:

``` r

testdata_object_names()
#>  [1] "lSource"                  "analyticsInput"          
#>  [3] "analyticsSummary"         "reportingResults"        
#>  [5] "reportingGroups"          "reportingBounds"         
#>  [7] "reportingMetrics"         "reportingResults_country"
#>  [9] "reportingGroups_country"  "reportingBounds_country" 
#> [11] "reportingMetrics_country" "reportingResults_study"  
#> [13] "reportingGroups_study"    "reportingBounds_study"   
#> [15] "reportingMetrics_study"   "reportingActionLog"
```

The first access in a session checks which release to use, which usually
needs an internet connection. Each object is downloaded the first time
you use it, and later loads (including in later R sessions) read it from
the cache, so you can work offline once the objects you need are cached.

Columns and list entries can vary between releases. The help page of
each object
(e.g. [`?lSource`](https://gilead-public.github.io/gsm.core/dev/reference/lSource.md),
[`?reportingResults`](https://gilead-public.github.io/gsm.core/dev/reference/reportingResults.md))
lists the typical columns.

### Which release is used

By default, [gsm.core](https://gilead-public.github.io/gsm.core) looks
up the release built with exactly the gsm package versions you have
installed. If there isn’t one, it picks the closest release built from
the same commits or versions (never newer versions than yours). See the
“Release selection” section of
[`?lSource`](https://gilead-public.github.io/gsm.core/dev/reference/lSource.md)
for the full rules.

To see which release is in use:

``` r

gsm_testdata()$key()
#> [1] "sha256:747f6a47e9123bd8870c4e3be5360f08c7a7d1b6a25a62b17c59e15a44068776"
```

If no release fits your packages,
[gsm.core](https://gilead-public.github.io/gsm.core) warns and keeps
using the release it used last. The warning names the package that ruled
out every release; updating that package (or the other gsm packages) to
a compatible set usually fixes it.

### When the data isn’t available

Test data is a development convenience, so a failure to load it doesn’t
stop your code. If an object can’t be loaded (for example, you’re
offline and it isn’t cached yet), it is `NULL`, with a warning of class
`gsm_testdata_unavailable`.

[`testdata_is_available()`](https://gilead-public.github.io/gsm.core/dev/reference/testdata_is_available.md)
tries to load objects and returns `TRUE` or `FALSE` without erroring. It
reads from the cache when it can, so it works offline for cached data,
but the first call can be slow while objects download. Pass object names
to check only the ones you need:

``` r

testdata_is_available("lSource")
#> [1] TRUE
```

Use it to skip code that needs the data. In a test:

``` r

test_that("my function works with lSource", {
  skip_if_not(gsm.core::testdata_is_available("lSource"))
  # ...
})
```

In an example:

``` r

#' @examplesIf gsm.core::testdata_is_available("reportingResults")
```

In a vignette’s setup chunk:

``` r

knitr::opts_chunk$set(eval = gsm.core::testdata_is_available())
```

## Choosing the data yourself

Two functions override the automatic choice:

- [`use_testdata_tag()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md)
  uses one exact release, by its tag (`data-` followed by 12 characters
  of the data’s fingerprint). Releases are listed on the
  [`{gsm.datasim}` releases
  page](https://github.com/Gilead-Public/gsm.datasim/releases).
- [`use_testdata_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md)
  reads from a snapshot folder on disk: a folder containing
  `snapshot.json` and the files it lists. Each release has a
  `data-<id>.zip` asset that unzips into such a folder. Nothing is
  downloaded or cached. Use this to work fully offline, or to try data
  that hasn’t been published.

``` r

use_testdata_tag("data-6379f460cf6c")
use_testdata_snapshot("path/to/data-6379f460cf6c")
```

A snapshot folder takes priority over a tag, and both take priority over
the automatic choice. A folder is checked as soon as you set it; a tag
is checked the next time you access the data.

Each function returns the previous setting invisibly, so you can restore
it. Pass `NULL` or `""` to stop using an override:

``` r

old <- use_testdata_tag("data-6379f460cf6c")
# ... code that uses that release ...
use_testdata_tag(old)

# Stop pinning a tag.
use_testdata_tag(NULL)
```

In a test, use [withr](https://withr.r-lib.org) to restore the setting
when the test ends:

``` r

old <- use_testdata_tag("data-6379f460cf6c")
withr::defer(use_testdata_tag(old))
```

### Setting overrides with environment variables

Calling these functions changes the current session only. To apply a
setting every session, or in continuous integration (CI), set the
matching environment variable, for example in `.Renviron` (see
[`usethis::edit_r_environ()`](https://usethis.r-lib.org/reference/edit.html))
or in a CI workflow:

    GSM_TESTDATA_TAG=data-6379f460cf6c
    GSM_TESTDATA_SNAPSHOT=path/to/data-6379f460cf6c

[gsm.core](https://gilead-public.github.io/gsm.core) reads both
variables when it loads. Each function’s default argument reads its
variable, so calling a function with no arguments re-reads the variable,
e.g. after changing it with
[`Sys.setenv()`](https://rdrr.io/r/base/Sys.setenv.html):

``` r

Sys.setenv(GSM_TESTDATA_TAG = "data-6379f460cf6c")
use_testdata_tag()
```

If `GSM_TESTDATA_SNAPSHOT` points to a folder that can’t be read,
[gsm.core](https://gilead-public.github.io/gsm.core) warns while loading
and ignores it, rather than failing to load.

## Managing the cache

By default, downloaded objects are cached on disk with
[`{cachem}`](https://cachem.r-lib.org/) in
`tools::R_user_dir("gsm", "cache")`, with no age limit. To move every
gsm cache, set the `R_USER_CACHE_DIR` environment variable (this also
moves caches of other packages that use
[`tools::R_user_dir()`](https://rdrr.io/r/tools/userdir.html)).

To cache objects somewhere else, use
[`use_testdata_cache_dir()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_cache_dir.md).
Like the functions above, it returns the previous value so you can
restore it:

``` r

old <- use_testdata_cache_dir("~/gsm-cache")
use_testdata_cache_dir(old)
```

[`use_testdata_cache_dir()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_cache_dir.md)
sets the `gsm.testdata_cache` option for the current session. To use any
[cachem](https://cachem.r-lib.org/) cache, such as an in-memory cache or
a disk cache with size and age limits, set the option yourself, e.g. in
your `.Rprofile` (see
[`usethis::edit_r_profile()`](https://usethis.r-lib.org/reference/edit.html)):

``` r

options(gsm.testdata_cache = cachem::cache_disk(
  "~/gsm-cache",
  max_size = 512 * 1024^2,
  max_age = 60 * 60 * 24 * 30
))
```

### Inspecting the cache

[`gsm_testdata()`](https://gilead-public.github.io/gsm.core/dev/reference/gsm_testdata.md)
returns a handle for inspecting and managing the data:

``` r

handle <- gsm_testdata()
handle            # current release, cache, and snapshot folder
handle$key()      # the release tag in use
handle$refresh()  # choose the release again now
handle$reset()    # forget the release choice; cached objects are kept
handle$snapshot   # the folder set by use_testdata_snapshot(), or NULL
handle$state$path # where the release choice is saved
```

`handle$cache` is the [cachem](https://cachem.r-lib.org/) object itself,
so use its methods directly:

``` r

handle$cache$info()$dir # where objects are cached
handle$cache$size()     # number of cached objects
handle$cache$prune()    # apply size and age limits now
handle$cache$reset()    # delete every cached object
```

`gsm_testdata(cache = )` switches the session to a different cache and
also sets the `gsm.testdata_cache` option.

## Developing gsm packages locally

If you load gsm packages from local source (e.g. with
[`devtools::load_all()`](https://devtools.r-lib.org/reference/load_all.html)
or
[`devtools::install()`](https://devtools.r-lib.org/reference/install.html)),
no published release was built from your code.
[gsm.core](https://gilead-public.github.io/gsm.core) then uses the
closest published release, which may not reflect your changes.

To use data built from your local code instead, set the
`gsm.testdata_builder` option. The easiest way is to run
[`gsm.datasim::use_gsm_datasim()`](https://gilead-public.github.io/gsm.datasim/reference/use_gsm_datasim.html)
once, which adds this to your `.Rprofile`:

``` r

options(gsm.testdata_builder = "gsm.datasim::build_testdata_bundle")
```

With the option set, if any gsm package is a local install and no
published release matches your packages exactly,
[gsm.core](https://gilead-public.github.io/gsm.core) builds the data
from your installed packages the next time you access it, and reuses
that build in later sessions. The build runs the whole pipeline and
takes several minutes. Code changes don’t trigger a rebuild, so after
changing code, rebuild it:

``` r

gsm.core::rebuild_local_testdata()
```

A folder set with
[`use_testdata_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md)
or a tag set with
[`use_testdata_tag()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md)
takes priority over local builds.

## Reference

### Environment variables

| Variable | Effect |
|----|----|
| `GSM_TESTDATA_TAG` | Release tag to use, read when [gsm.core](https://gilead-public.github.io/gsm.core) loads. See [`use_testdata_tag()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md). |
| `GSM_TESTDATA_SNAPSHOT` | Snapshot folder to use, read when [gsm.core](https://gilead-public.github.io/gsm.core) loads. See [`use_testdata_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md). |
| `R_USER_CACHE_DIR` | Moves the default cache, which is in `tools::R_user_dir("gsm", "cache")`. |

During `R CMD INSTALL` and `R CMD check`, the warnings for unavailable
data and for falling back to the last release are signaled as silent
conditions of the same classes (`gsm_testdata_unavailable` and
`gsm_testdata_fallback`), so they don’t add warnings to the check
results.
[`testdata_is_available()`](https://gilead-public.github.io/gsm.core/dev/reference/testdata_is_available.md)
still returns `FALSE` when data is unavailable.

### Options

| Option | Effect |
|----|----|
| `gsm.testdata_cache` | The [cachem](https://cachem.r-lib.org/) cache for downloaded objects. See [`use_testdata_cache_dir()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_cache_dir.md). |
| `gsm.testdata_builder` | Function (or `"pkg::fn"` string) that builds data from local packages. See [`rebuild_local_testdata()`](https://gilead-public.github.io/gsm.core/dev/reference/rebuild_local_testdata.md). |

### Troubleshooting

| Problem | What to do |
|----|----|
| A warning says no published test data matches your packages | Update the package the warning names (or the other gsm packages) to a compatible set, pin a release with [`use_testdata_tag()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md), or, if you’re developing locally, set `gsm.testdata_builder`. |
| An object is `NULL`, with a `gsm_testdata_unavailable` warning | Check your internet connection, or use a snapshot folder with [`use_testdata_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md). Skip code that needs the data with [`testdata_is_available()`](https://gilead-public.github.io/gsm.core/dev/reference/testdata_is_available.md). |
| You need to work offline | Load the objects you need once while online, or download and unzip a release’s `data-<id>.zip` asset and use [`use_testdata_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md). |
| The data doesn’t reflect your local code changes | Run [`rebuild_local_testdata()`](https://gilead-public.github.io/gsm.core/dev/reference/rebuild_local_testdata.md). |
| The cache is too big | Use `gsm_testdata()$cache$prune()` or `$reset()`, or set size and age limits with the `gsm.testdata_cache` option. |
