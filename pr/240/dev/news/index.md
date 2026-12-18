# Changelog

## gsm.core v1.4.1

This patch release adds
[`Analyze_PercentileRank()`](https://gilead-public.github.io/gsm.core/dev/reference/Analyze_PercentileRank.md)
for the gsm.kri Enrollment KRI, a `reportingActionLog` test data object,
and new articles on
[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
and the gsm test data.

- New
  [`Analyze_PercentileRank()`](https://gilead-public.github.io/gsm.core/dev/reference/Analyze_PercentileRank.md)
  scores each group by its percentile rank within the study,
  `100 * (n - r) / n`, with tied groups sharing the better rank. It is
  used by the gsm.kri Enrollment KRI (`kri0021`) to flag the top 10% and
  next 10% of sites
  ([\#236](https://github.com/Gilead-Public/gsm.core/issues/236)).
- New test data object `reportingActionLog`: a synthetic ActionLog of
  review actions on flagged site KRIs, served from the same gsm.datasim
  test data release as `reportingResults`, so the two always match.
  Releases built before it was added return `NULL` with a warning.
- [`package_versions()`](https://gilead-public.github.io/gsm.core/dev/reference/package_versions.md)
  now records each package’s `Repository` (e.g. `"CRAN"`).
  [`fresh_inputs_hash()`](https://gilead-public.github.io/gsm.core/dev/reference/fresh_inputs_hash.md)
  and
  [`write_snapshot_json()`](https://gilead-public.github.io/gsm.core/dev/reference/write_snapshot_json.md)
  include it when any package has one (hashes for GitHub-only or local
  package sets are unchanged), and packages installed from a repository
  are no longer treated as local when choosing test data
  ([\#232](https://github.com/Gilead-Public/gsm.core/issues/232)).
- New article, “Category Distributions with Input_Rate_Dist()”, explains
  what
  [`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
  computes, how its output reconciles with
  [`Input_Rate()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate.md),
  and how to add it to a metric workflow to produce
  `Analysis_Distributions`
  ([\#224](https://github.com/Gilead-Public/gsm.core/issues/224)).
- New article, “Using the gsm Test Data”, explains how to load the test
  data objects, choose their release and their environment variables,
  manage the cache, and skip code when the data isn’t available
  ([\#212](https://github.com/Gilead-Public/gsm.core/issues/212)).
- The pkgdown site includes an “Intro to `gsm`” slide deck
  ([\#128](https://github.com/Gilead-Public/gsm.core/issues/128)).
- The
  [`Analyze_Fisher()`](https://gilead-public.github.io/gsm.core/dev/reference/Analyze_Fisher.md)
  example drops rows where `Numerator` exceeds `Denominator`, so it runs
  with the current test data.

## gsm.core v1.4.0

This minor release serves gsm.core’s exported data objects from
gsm.datasim test data releases instead of bundling them, and adds
[`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
for numerator/denominator category distributions.

- Exported data objects (`lSource`, `analytics*`, `reporting*`) no
  longer ship in `data/`. They are downloaded on first access from the
  gsm.datasim test data release that matches the installed gsm packages,
  verified and cached; code that reads
  [`gsm.core::lSource`](https://gilead-public.github.io/gsm.core/dev/reference/lSource.md)
  is unchanged. New experimental helpers
  [`use_testdata_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md),
  [`use_testdata_tag()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md),
  [`use_testdata_cache_dir()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_cache_dir.md),
  [`gsm_testdata()`](https://gilead-public.github.io/gsm.core/dev/reference/gsm_testdata.md),
  [`testdata_is_available()`](https://gilead-public.github.io/gsm.core/dev/reference/testdata_is_available.md)
  and
  [`testdata_object_names()`](https://gilead-public.github.io/gsm.core/dev/reference/testdata_object_names.md)
  control and inspect where the data comes from
  ([\#206](https://github.com/Gilead-Public/gsm.core/issues/206)).

- New experimental
  [`Input_Rate_Dist()`](https://gilead-public.github.io/gsm.core/dev/reference/Input_Rate_Dist.md)
  breaks a metric’s numerator and/or denominator down by one or more
  category columns per group, with qualification test T21_1
  ([\#213](https://github.com/Gilead-Public/gsm.core/issues/213),
  [\#214](https://github.com/Gilead-Public/gsm.core/issues/214)).

- Data object docs list columns in a “Columns” section so R CMD check
  doesn’t fail when the test data changes. A matching local build is
  reused without the `gsm.testdata_builder` option, the last used
  release is reused if lookup fails, and bindings return `NULL` with a
  `gsm_testdata_unavailable` warning when data can’t be read
  ([\#223](https://github.com/Gilead-Public/gsm.core/issues/223)).

- New `gsm.testdata_builder` option
  (e.g. `"gsm.datasim::build_testdata_bundle"`): when local gsm packages
  (e.g. from
  [`devtools::load_all()`](https://devtools.r-lib.org/reference/load_all.html))
  don’t exactly match a published test data build, gsm.core builds test
  data from them and reuses that build in later sessions. Call the new
  [`rebuild_local_testdata()`](https://gilead-public.github.io/gsm.core/dev/reference/rebuild_local_testdata.md)
  after changing code to rebuild the local snapshot. A release with the
  same data as a local build is copied from it instead of downloaded
  ([\#219](https://github.com/Gilead-Public/gsm.core/issues/219)).

- Exported experimental snapshot tools for other gsm packages:
  [`fresh_digest()`](https://gilead-public.github.io/gsm.core/dev/reference/fresh_digest.md),
  [`fresh_fingerprint()`](https://gilead-public.github.io/gsm.core/dev/reference/fresh_fingerprint.md),
  [`fresh_inputs_hash()`](https://gilead-public.github.io/gsm.core/dev/reference/fresh_inputs_hash.md),
  [`write_snapshot_json()`](https://gilead-public.github.io/gsm.core/dev/reference/write_snapshot_json.md),
  [`read_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/read_snapshot.md),
  and
  [`package_versions()`](https://gilead-public.github.io/gsm.core/dev/reference/package_versions.md).
  Snapshots now verify each object by the digest of the loaded R object
  (snapshot format 2), so files written by different R versions or with
  different compression still verify. Format 1 snapshots are no longer
  read ([\#216](https://github.com/Gilead-Public/gsm.core/issues/216)).

- File checksums treat CRLF as LF in text files, so downloads whose line
  endings were converted still verify
  ([\#215](https://github.com/Gilead-Public/gsm.core/issues/215)).

## gsm.core v1.3.2

This patch release refreshes the bundled `lSource` and reporting data
for the IP Monitoring (IP non-starters and premature treatment
discontinuation) and Repeat Measurements metrics, and moves workflow
runtime tests to [workr](https://gilead-public.github.io/workr).

- `lSource` includes a `Raw_VS` vital signs domain
  ([\#186](https://github.com/Gilead-Public/gsm.core/issues/186)).
- Bundled reporting data include the repeat-measure vital-sign metrics
  `kri0020a`-`f` and `cou0020a`-`f`
  ([\#187](https://github.com/Gilead-Public/gsm.core/issues/187)).
- `lSource` carries `drv_kit_assigned`, and its `Raw_STUDCOMP` records
  agree with the IP non-starter status
  ([\#184](https://github.com/Gilead-Public/gsm.core/issues/184)).
- `lSource` carries simulated premature treatment discontinuation fields
  ([\#176](https://github.com/Gilead-Public/gsm.core/issues/176),
  [\#201](https://github.com/Gilead-Public/gsm.core/issues/201)).
- Bundled reporting data carry the `kri0019`/`cou0019` count
  configuration
  ([\#180](https://github.com/Gilead-Public/gsm.core/issues/180)).
- Bundled reporting data include the `kri0007-2`/`cou0007-2` Premature
  Treatment Discontinuation Rate metrics as active and keep
  `kri0007`/`cou0007` as inactive
  ([\#176](https://github.com/Gilead-Public/gsm.core/issues/176)).
- Bundled reporting data count `kri0007-2`/`cou0007-2` premature
  treatment discontinuation from `drv_drg_completion`
  ([\#201](https://github.com/Gilead-Public/gsm.core/issues/201)).
- Regenerated the packaged `lSource` and `reporting*` datasets against
  the reset IP non-starter pipeline: `Raw_SUBJ` now carries the six
  upstream `drv_*` fields, and the `kri0016`/`cou0016` metrics are
  replaced by `kri0019`/`cou0019`
  ([\#177](https://github.com/Gilead-Public/gsm.core/issues/177)).
- Removed unit tests for the workflow runtime (`RunQuery`, `RunStep`,
  `RunWorkflow`, `MakeWorkflowList`), which now lives in
  [workr](https://gilead-public.github.io/workr) and is tested there,
  including by qualification tests (Gilead-Public/workr#96). The tests
  of the deprecated [gsm.core](https://gilead-public.github.io/gsm.core)
  wrappers remain. Also fixed qualification test T4_2, whose
  custom-threshold output checks were not running.
- Documentation has been updated including vignettes, roxygen and org
  migration to `Gilead-Public`

## gsm.core v1.3.1

This patch release removes the log4r package dependency, because the
log4r package was archived on CRAN
([\#159](https://github.com/Gilead-Public/gsm.core/issues/159)).

## gsm.core v1.3.0

This minor release moves the workflow runtime to the new
[workr](https://gilead-public.github.io/workr) package and adds the
`deathcls` column to the Death domain in `lSource`.

Changes:

- Workflow execution is now powered by
  [workr](https://gilead-public.github.io/workr):
  [`RunQuery()`](https://gilead-public.github.io/gsm.core/dev/reference/RunQuery.md),
  [`RunStep()`](https://gilead-public.github.io/gsm.core/dev/reference/RunStep.md),
  [`RunWorkflow()`](https://gilead-public.github.io/gsm.core/dev/reference/RunWorkflow.md),
  [`RunWorkflows()`](https://gilead-public.github.io/gsm.core/dev/reference/RunWorkflows.md),
  and
  [`MakeWorkflowList()`](https://gilead-public.github.io/gsm.core/dev/reference/MakeWorkflowList.md)
  are backed by the shared, federated
  [workr](https://gilead-public.github.io/workr) runtime. Existing code
  continues to work unchanged through deprecation shims
  ([\#141](https://github.com/Gilead-Public/gsm.core/issues/141),
  [\#149](https://github.com/Gilead-Public/gsm.core/issues/149)).
- The Death domain in the `lSource` dataset now includes a `deathcls`
  column
  ([\#153](https://github.com/Gilead-Public/gsm.core/issues/153)).
- Documented the workflow contract for `gsm` ecosystem packages
  ([\#145](https://github.com/Gilead-Public/gsm.core/issues/145),
  [\#151](https://github.com/Gilead-Public/gsm.core/issues/151)).

## gsm.core v1.2.1

This patch release updates the GitHub action workflows to align with the
new federated action framework in `gsm.utils`

## gsm.core v1.2.0

This minor release expands the qualification / workflow test suite,
refreshes packaged example datasets, and updates release/CI/docs
scaffolding.

Changes:

- Add qualification helpers + multiple new qualification tests and
  custom YAML workflows under tests/testthat/.
- Refresh packaged data objects (data/\*.rda) and their docs/snapshots
  to match regenerated CSV sources.
- Bump package version to 1.2.0 and update release tooling/docs/CI
  configuration.

## gsm.core v1.1.8

This patch release adds the `db_lock_dt` to `Raw_STUDY` in the `lSource`
dataset, implementing updates from gsm.datasim v1.1.3 and gsm.mapping
v1.1.2

## gsm.core v1.1.7

This patch release adds the IE domain to the `lSource` .rda object used
across example reports and workflows in other `gsm` ecosystem packages,
introducing study-level QTL metrics and associated reporting datasets,
as well as minor documentation updates and standardization of the github
actions used in CI/CD.

## gsm.core v1.1.6

This patch release adds site risk score metric to `reportingResults` and
updates documentation.

## gsm.core v1.1.5

This patch release enhances the `Flag` function to support
`vRiskScoreWeight` which are weights to apply to each flag value. It
also adds new contributor guidelines and standardized issue templates.

## gsm.core v1.1.4

This patch release enhances the `RunQuery` function’s type handling and
schema application capabilities.

- Improved type handling in `RunQuery` to use existing data frame column
  types when not explicitly specified in the schema
- Enhanced error handling for unsupported column types with proper
  logging

## gsm.core v1.1.3

This patch addresses a bug in the `lSource` .rda object found in the
`STUDCOMP` domain, affecting only examples and reports that use it.

## gsm.core v1.1.2

The patch releases a new `lSource` .rda object used across example
reports and workflows in other `gsm` ecosystem packages, as well as
fixes a bug so that missing dates are handled appropriately upon
ingestion.

## gsm.core v1.1.1

This patch release fixes a few CLI messages from RunStep(), adds new
“timestamp” and “logical” `types` to mapping specs, and addresses
erroneous warning messages in the testing suite. It also prepares the
package for CRAN release

## gsm.core v1.1.0

This minor release adds PK analysis functionality and updates package
data to use `{gsm.datasim}`. Specifically: - `lSource` package data has
been updated to include PK data - `analytics` and `reporting` package
data is now generated using `{gsm.datasim}` simulated data as the source
data. - Updates to the
[`Flag()`](https://gilead-public.github.io/gsm.core/dev/reference/Flag.md)
and
[`Summarize()`](https://gilead-public.github.io/gsm.core/dev/reference/Summarize.md)
functions to make thresholds more flexible. The
[`Flag_Accrual()`](https://gilead-public.github.io/gsm.core/dev/reference/Flag_Accrual.md)
helper function now allows thresholds to be based on the Numerator,
Denominator, or Difference between the two.

For more details on the changes and new features, please refer to the
documentation and pull requests linked to this release.

## gsm.core v1.0.0

We are excited to announce the first major release of the `gsm.core`
package, which serves as the backbone of the GSM pipeline. This package
provides the analytics framework for constructing metrics and includes
utility functions to execute workflows.

#### Key Features and Updates:

- **Integration with Other gsm Packages:**  
  The package is designed to seamlessly integrate with other GSM modules
  (e.g., `gsm.mapping`, `gsm.reporting`, `gsm.kri`), ensuring smooth
  data flow and interoperability across the pipeline. It serves as the
  central hub for analytics and workflow execution.

#### Other Updates:

- Bug fixes and minor improvements to the existing utility functions.

For more details on the changes and new features, please refer to the
documentation and pull requests linked to this release.
