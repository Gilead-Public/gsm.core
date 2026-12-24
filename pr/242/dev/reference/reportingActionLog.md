# reportingActionLog Dataset

**\[experimental\]**

## Usage

``` r
reportingActionLog
```

## Format

A data frame.

## Source

`reportingActionLog.rds` from a `data-*` release of
<https://github.com/Gilead-Public/gsm.datasim/releases>.

## Details

Downloaded on first use from a gsm.datasim test data release and cached
locally. The release is automatically chosen to match the installed gsm
packages. To change where or how the data is cached, see
[`use_testdata_cache_dir()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_cache_dir.md).

A synthetic ActionLog of review actions on the flagged site-level KRI
results in
[reportingResults](https://gilead-public.github.io/gsm.core/dev/reference/reportingResults.md),
built from the same release, so the two always match. Each
`ExtractionDate` is a frozen read of the signals known at that snapshot,
with one row per signal and action (or one row for a signal without an
action). Rows are identified by the
[reportingResults](https://gilead-public.github.io/gsm.core/dev/reference/reportingResults.md)
key plus `ExtractionDate`, `RiskSignalID`, and `ActionID`. Labels come
from
[reportingMetrics](https://gilead-public.github.io/gsm.core/dev/reference/reportingMetrics.md)
and
[reportingGroups](https://gilead-public.github.io/gsm.core/dev/reference/reportingGroups.md).
Releases built before this object was added return `NULL` with a
warning.

## Columns

Columns may vary between test data releases. Typical columns:

- StudyID:

  unique study identifier

- SnapshotDate:

  date of the KRI snapshot

- GroupLevel:

  level of grouping variable

- GroupID:

  grouping variable

- MetricID:

  unique metric identifier

- State:

  ActionLog state: the action's state, or the risk signal's when it has
  no action

- ExtractionDate:

  date the ActionLog was extracted

- RiskSignalID,RiskSignalURL:

  risk signal identifier and URL

- ActionID,ActionURL:

  action identifier (`ACT-<RiskSignalID>-<n>`) and URL; missing for
  signals without an action

- ActionState,RiskSignalState:

  action and risk signal states

- ActionCreatedDate,ActionResolvedDate:

  action lifecycle dates

- ActionCriticality:

  whether the action is critical; missing when unassessed

- MetricType:

  risk signal metric type

- RiskSignalDuplicateFlag:

  whether the signal duplicates another for the same result

- RelevantSnapshotDate:

  relevant snapshot across the signal history

- RelevantSnapshotFlag:

  whether this row is the relevant snapshot

- RiskSignalAge:

  age of the signal in days

- GroupLabel,Country:

  site investigator last name and country

- MetricLabel,MetricAbbreviation:

  metric name and abbreviation

- AssignedTo,SignalDescription,RecommendedAction,ActionTaken,CTMSID,
  CreatedDate,ResolvedDate,FunctionalArea:

  ActionLog display and action metadata

## Release selection

The data comes from, in order of priority:

- [`use_testdata_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md):
  a local snapshot folder. Nothing is downloaded or cached.

- [`use_testdata_tag()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md):
  an exact `data-*` release tag.

- Otherwise, the release built with the gsm packages you have installed,
  looked up in gsm.datasim's test data index:

  1.  If gsm.datasim built the data with exactly your installed
      versions, that data is used.

  2.  Otherwise, each installed package narrows the candidates: by its
      GitHub commit (`RemoteSha`) if that commit was built, else by the
      same version, else by the newest built version no higher than
      yours. Packages that aren't installed don't narrow anything.

  3.  Among the remaining candidates, the most recently built is used.

  If nothing matches, gsm.core warns and falls back to the release it
  used last. If there's none (or the data can't be read), the object is
  `NULL` with a warning. The warning names the package that ruled out
  every build; usually that means updating it (or the other gsm
  packages) to a compatible set.

Each override can also be set with an environment variable before
gsm.core loads; see
[`use_testdata_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/use_testdata_snapshot.md).
