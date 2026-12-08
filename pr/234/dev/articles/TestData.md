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

This article covers how to *use* the data: loading it, choosing which
release it comes from, managing the cache, and skipping code when the
data isn’t available. To learn how releases are built, or how to change
what’s in them, see the `{gsm.datasim}` article [Test data
bundles](https://gilead-public.github.io/gsm.datasim/dev/articles/testdata-bundles.html).

## Loading the data

Use the objects like any other package data:

``` r

names(gsm.core::lSource)
#>  [1] "Raw_STUDY"           "Raw_SITE"            "Raw_SUBJ"           
#>  [4] "Raw_ENROLL"          "Raw_VISIT"           "Raw_STUDCOMP"       
#>  [7] "Raw_AE"              "Raw_IE"              "Raw_LB"             
#> [10] "Raw_OverallResponse" "Raw_PD"              "Raw_Randomization"  
#> [13] "Raw_SDRGCOMP"        "Raw_Consents"        "Raw_DATACHG"        
#> [16] "Raw_DATAENT"         "Raw_Death"           "Raw_PK"             
#> [19] "Raw_QUERY"           "Raw_VS"
head(gsm.core::reportingResults)
#>          StudyID GroupLevel GroupID         MetricID SnapshotDate
#> 1 AA-AA-000-0000       Site   0X031 Analysis_kri0001   2025-04-01
#> 2 AA-AA-000-0000       Site   0X103 Analysis_kri0001   2025-04-01
#> 3 AA-AA-000-0000       Site  0X1091 Analysis_kri0001   2025-04-01
#> 4 AA-AA-000-0000       Site   0X126 Analysis_kri0001   2025-04-01
#> 5 AA-AA-000-0000       Site  0X1284 Analysis_kri0001   2025-04-01
#> 6 AA-AA-000-0000       Site  0X1347 Analysis_kri0001   2025-04-01
#>   SnapshotDate_Previous Numerator Denominator     Metric      Score Flag
#> 1                    NA         6          50 0.12000000  0.5466633    0
#> 2                    NA         4          10 0.40000000         NA   NA
#> 3                    NA         2          67 0.02985075 -0.8529673    0
#> 4                    NA         8         176 0.04545455 -0.9656438    0
#> 5                    NA        22         324 0.06790123 -0.4966472    0
#> 6                    NA        35         343 0.10204082  0.7620878    0
#>   Numerator_Previous Denominator_Previous Metric_Previous Score_Previous
#> 1                 NA                   NA              NA             NA
#> 2                 NA                   NA              NA             NA
#> 3                 NA                   NA              NA             NA
#> 4                 NA                   NA              NA             NA
#> 5                 NA                   NA              NA             NA
#> 6                 NA                   NA              NA             NA
#>   Flag_Previous Numerator_Change Denominator_Change Metric_Change Score_Change
#> 1            NA               NA                 NA            NA           NA
#> 2            NA               NA                 NA            NA           NA
#> 3            NA               NA                 NA            NA           NA
#> 4            NA               NA                 NA            NA           NA
#> 5            NA               NA                 NA            NA           NA
#> 6            NA               NA                 NA            NA           NA
#>   Flag_Change Numerator_PercentChange Denominator_PercentChange
#> 1          NA                      NA                        NA
#> 2          NA                      NA                        NA
#> 3          NA                      NA                        NA
#> 4          NA                      NA                        NA
#> 5          NA                      NA                        NA
#> 6          NA                      NA                        NA
#>   Metric_PercentChange Score_PercentChange Flag_PercentChange
#> 1                   NA                  NA                 NA
#> 2                   NA                  NA                 NA
#> 3                   NA                  NA                 NA
#> 4                   NA                  NA                 NA
#> 5                   NA                  NA                 NA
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
#> [15] "reportingMetrics_study"
```

The first access in a session checks which release to use, which usually
needs an internet connection. Each object is downloaded the first time
you use it, and later loads (including in later R sessions) read it from
the cache, so you can work offline once the objects you need are cached.

Columns and list entries can vary between releases. The help page of
each object
(e.g. [`?lSource`](https://gilead-public.github.io/gsm.core/dev/reference/lSource.md),
[`?reportingResults`](https://gilead-public.github.io/gsm.core/dev/reference/reportingResults.md))
lists the typical columns. To browse the objects in any published
release, use the [Test Data
Explorer](https://gilead-public.github.io/gsm.datasim/dev/testdata-explorer/).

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
#> [1] "sha256:1dd45f2b766cc4cdee1a255c4636f3a8a282a2f5e74f1f85aaf35e556b547100"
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

use_testdata_tag("data-8cde53949d4d")
use_testdata_snapshot("path/to/data-8cde53949d4d")
```

A snapshot folder takes priority over a tag, and both take priority over
the automatic choice. A folder is checked as soon as you set it; a tag
is checked the next time you access the data.

Each function returns the previous setting invisibly, so you can restore
it. Pass `NULL` or `""` to stop using an override:

``` r

old <- use_testdata_tag("data-8cde53949d4d")
# ... code that uses that release ...
use_testdata_tag(old)

# Stop pinning a tag.
use_testdata_tag(NULL)
```

In a test, use [withr](https://withr.r-lib.org) to restore the setting
when the test ends:

``` r

withr::defer(use_testdata_tag(use_testdata_tag("data-8cde53949d4d")))
```

### Setting overrides with environment variables

Calling these functions changes the current session only. To apply a
setting every session, or in continuous integration (CI), set the
matching environment variable, for example in `.Renviron` (see
[`usethis::edit_r_environ()`](https://usethis.r-lib.org/reference/edit.html))
or in a CI workflow:

    GSM_TESTDATA_TAG=data-8cde53949d4d
    GSM_TESTDATA_SNAPSHOT=path/to/data-8cde53949d4d

[gsm.core](https://gilead-public.github.io/gsm.core) reads both
variables when it loads. Each function’s default argument reads its
variable, so calling a function with no arguments re-reads the variable,
e.g. after changing it with
[`Sys.setenv()`](https://rdrr.io/r/base/Sys.setenv.html):

``` r

Sys.setenv(GSM_TESTDATA_TAG = "data-8cde53949d4d")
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
`gsm.datasim::use_gsm_datasim()` once, which adds this to your
`.Rprofile`:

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
takes priority over local builds. For more on building data from local
code, see [Test data
bundles](https://gilead-public.github.io/gsm.datasim/dev/articles/testdata-bundles.html#working-on-gsm-packages-locally).

## Reference

### Environment variables

| Variable | Effect |
|----|----|
| `GSM_TESTDATA_TAG` | Release tag to use, read when [gsm.core](https://gilead-public.github.io/gsm.core) loads. See [`use_testdata_tag()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md). |
| `GSM_TESTDATA_SNAPSHOT` | Snapshot folder to use, read when [gsm.core](https://gilead-public.github.io/gsm.core) loads. See [`use_testdata_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md). |
| `R_USER_CACHE_DIR` | Moves the default cache, which is in `tools::R_user_dir("gsm", "cache")`. |

During `R CMD INSTALL` and `R CMD check`,
[gsm.core](https://gilead-public.github.io/gsm.core) doesn’t show test
data messages or warnings, so they can’t add notes or warnings to the
check results. It still signals `gsm_testdata_unavailable` conditions,
so
[`testdata_is_available()`](https://gilead-public.github.io/gsm.core/dev/reference/testdata_is_available.md)
works there.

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
