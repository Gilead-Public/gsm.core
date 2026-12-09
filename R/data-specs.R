#' analyticsInput Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{SubjectID}{unique subject identifier}
#'   \item{GroupID}{grouping variable}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Numerator}{number of flags in group}
#'   \item{Denominator}{total subjects in group}
#'   \item{Metric}{calculated rate/metric value}
#' }
#' @inheritSection lSource Release selection
#' @source `analyticsInput.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name analyticsInput
#' @docType data
#' @usage analyticsInput
#' @keywords datasets
NULL

#' analyticsSummary Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{GroupID}{grouping variable}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Numerator}{number of flags in group}
#'   \item{Denominator}{total subjects in group}
#'   \item{Metric}{calculated rate/metric value}
#'   \item{Score}{statistical score}
#'   \item{Flag}{ordinal flag to be applied}
#' }
#' @inheritSection lSource Release selection
#' @source `analyticsSummary.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name analyticsSummary
#' @docType data
#' @usage analyticsSummary
#' @keywords datasets
NULL

#' reportingGroups Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{GroupID}{grouping variable}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Param}{Parameter of interest for the group}
#'   \item{Value}{Value of specified Param}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingGroups.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingGroups
#' @docType data
#' @usage reportingGroups
#' @keywords datasets
NULL

#' reportingMetrics Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{MetricID}{unique metric identifier}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Abbreviation}{abbreviation for the metric}
#'   \item{Metric}{name of the metric}
#'   \item{Numerator}{data source for the numerator}
#'   \item{Denominator}{data source for the denominator}
#'   \item{Model}{model used to calculate metric}
#'   \item{Score}{type of score reported}
#'   \item{Type}{statistical outcome type}
#'   \item{Threshold}{thresholds to be used for bounds and flags}
#'   \item{RiskScoreWeight}{weight assigned to the risk score}
#'   \item{AccrualThreshold}{minimum numerator required to return a score and calculate a flag}
#'   \item{AccrualMetric}{metric used to apply threshold to}
#'   \item{ID}{ID}
#'   \item{Priority}{Priority in workflow}
#'   \item{AnalysisType}{analysis type}
#'   \item{Flag}{thresholds to be used for vFlags argument}
#'   \item{ScoreCol}{Column used for `Analyze_Identity()`}
#'   \item{nNumDeviations}{Number of standard deviations to flag QTL}
#'   \item{nPropRate}{Proposed threshold}
#'   \item{Active}{logical flag indicating whether the metric is active}
#'   \item{GenerateRiskSignal}{logical flag indicating whether to generate a risk signal}
#'   \item{WindowDays}{number of days in the metric's observation window}
#'   \item{ValueCol}{column of repeated measurements evaluated by repeat-measure metrics}
#'   \item{WindowLength}{number of consecutive measurements in each repeat-measure window}
#'   \item{NumeratorCol}{column used as the numerator by repeat-measure metrics}
#'   \item{DenominatorCol}{column used as the denominator by repeat-measure metrics}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingMetrics.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingMetrics
#' @docType data
#' @usage reportingMetrics
#' @keywords datasets
NULL

#' reportingBounds Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{Threshold}{number of standard deviations that the upper and lower bounds are based on}
#'   \item{Denominator}{calculated denominator value}
#'   \item{LogDenominator}{calculated log denominator value}
#'   \item{Numerator}{calculated numerator value}
#'   \item{Metric}{calculated rate/metric value}
#'   \item{MetricID}{unique metric identifier}
#'   \item{StudyID}{unique study identifier}
#'   \item{SnapshotDate}{date of the snapshot}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingBounds.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingBounds
#' @docType data
#' @usage reportingBounds
#' @keywords datasets
NULL

#' reportingResults Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{GroupID}{grouping variable}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Numerator}{number of flags in group}
#'   \item{Denominator}{total subjects in group}
#'   \item{Metric}{calculated rate/metric value}
#'   \item{Score}{statistical score}
#'   \item{Flag}{ordinal flag to be applied}
#'   \item{MetricID}{unique metric identifier}
#'   \item{StudyID}{unique study identifier}
#'   \item{SnapshotDate}{date of the snapshot}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingResults.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingResults
#' @docType data
#' @usage reportingResults
#' @keywords datasets
NULL

#' reportingActionLog Dataset
#'
#' `r lifecycle::badge("experimental")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' A synthetic ActionLog of review actions on the flagged site-level KRI
#' results in [reportingResults], built from the same release, so the two
#' always match. Each `ExtractionDate` is a frozen read of the signals known at
#' that snapshot, with one row per signal and action (or one row for a signal
#' without an action).
#' Rows are identified by the [reportingResults] key plus `ExtractionDate`,
#' `RiskSignalID`, and `ActionID`. Labels come from [reportingMetrics] and
#' [reportingGroups]. Releases built before this object was added return
#' `NULL` with a warning.
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{StudyID}{unique study identifier}
#'   \item{SnapshotDate}{date of the KRI snapshot}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{GroupID}{grouping variable}
#'   \item{MetricID}{unique metric identifier}
#'   \item{State}{ActionLog state: the action's state, or the risk signal's
#'   when it has no action}
#'   \item{ExtractionDate}{date the ActionLog was extracted}
#'   \item{RiskSignalID,RiskSignalURL}{risk signal identifier and URL}
#'   \item{ActionID,ActionURL}{action identifier (`ACT-<RiskSignalID>-<n>`)
#'   and URL; missing for signals without an action}
#'   \item{ActionState,RiskSignalState}{action and risk signal states}
#'   \item{ActionCreatedDate,ActionResolvedDate}{action lifecycle dates}
#'   \item{ActionCriticality}{whether the action is critical; missing when
#'   unassessed}
#'   \item{MetricType}{risk signal metric type}
#'   \item{RiskSignalDuplicateFlag}{whether the signal duplicates another for
#'   the same result}
#'   \item{RelevantSnapshotDate}{relevant snapshot across the signal history}
#'   \item{RelevantSnapshotFlag}{whether this row is the relevant snapshot}
#'   \item{RiskSignalAge}{age of the signal in days}
#'   \item{GroupLabel,Country}{site investigator last name and country}
#'   \item{MetricLabel,MetricAbbreviation}{metric name and abbreviation}
#'   \item{AssignedTo,SignalDescription,RecommendedAction,ActionTaken,CTMSID,
#'   CreatedDate,ResolvedDate,FunctionalArea}{ActionLog display and action
#'   metadata}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingActionLog.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingActionLog
#' @docType data
#' @usage reportingActionLog
#' @keywords datasets
NULL

#' reportingGroups_country Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{GroupID}{grouping variable}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Param}{Parameter of interest for the group}
#'   \item{Value}{Value of specified Param}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingGroups_country.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingGroups_country
#' @docType data
#' @usage reportingGroups_country
#' @keywords datasets
NULL

#' reportingMetrics_country Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{MetricID}{unique metric identifier}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Abbreviation}{abbreviation for the metric}
#'   \item{Metric}{name of the metric}
#'   \item{Numerator}{data source for the numerator}
#'   \item{Denominator}{data source for the denominator}
#'   \item{Model}{model used to calculate metric}
#'   \item{Score}{type of score reported}
#'   \item{Type}{statistical outcome type}
#'   \item{Threshold}{thresholds to be used for bounds and flags}
#'   \item{RiskScoreWeight}{weight assigned to the risk score}
#'   \item{AccrualThreshold}{minimum numerator required to return a score and calculate a flag}
#'   \item{AccrualMetric}{metric used to apply threshold to}
#'   \item{ID}{ID}
#'   \item{Priority}{Priority in workflow}
#'   \item{AnalysisType}{analysis type}
#'   \item{Flag}{thresholds to be used for vFlags argument}
#'   \item{ScoreCol}{Column used for `Analyze_Identity()`}
#'   \item{nNumDeviations}{Number of standard deviations to flag QTL}
#'   \item{nPropRate}{Proposed threshold}
#'   \item{Active}{logical flag indicating whether the metric is active}
#'   \item{GenerateRiskSignal}{logical flag indicating whether to generate a risk signal}
#'   \item{WindowDays}{number of days in the metric's observation window}
#'   \item{ValueCol}{column of repeated measurements evaluated by repeat-measure metrics}
#'   \item{WindowLength}{number of consecutive measurements in each repeat-measure window}
#'   \item{NumeratorCol}{column used as the numerator by repeat-measure metrics}
#'   \item{DenominatorCol}{column used as the denominator by repeat-measure metrics}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingMetrics_country.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingMetrics_country
#' @docType data
#' @usage reportingMetrics_country
#' @keywords datasets
NULL

#' reportingBounds_country Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{Threshold}{number of standard deviations that the upper and lower bounds are based on}
#'   \item{Denominator}{calculated denominator value}
#'   \item{LogDenominator}{calculated log denominator value}
#'   \item{Numerator}{calculated numerator value}
#'   \item{Metric}{calculated rate/metric value}
#'   \item{MetricID}{unique metric identifier}
#'   \item{StudyID}{unique study identifier}
#'   \item{SnapshotDate}{date of the snapshot}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingBounds_country.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingBounds_country
#' @docType data
#' @usage reportingBounds_country
#' @keywords datasets
NULL

#' reportingResults_country Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{GroupID}{grouping variable}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Numerator}{number of flags in group}
#'   \item{Denominator}{total subjects in group}
#'   \item{Metric}{calculated rate/metric value}
#'   \item{Score}{statistical score}
#'   \item{Flag}{ordinal flag to be applied}
#'   \item{MetricID}{unique metric identifier}
#'   \item{StudyID}{unique study identifier}
#'   \item{SnapshotDate}{date of the snapshot}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingResults_country.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingResults_country
#' @docType data
#' @usage reportingResults_country
#' @keywords datasets
NULL

#' reportingGroups_study Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{GroupID}{grouping variable}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Param}{Parameter of interest for the group}
#'   \item{Value}{Value of specified Param}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingGroups_study.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingGroups_study
#' @docType data
#' @usage reportingGroups_study
#' @keywords datasets
NULL

#' reportingMetrics_study Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{MetricID}{unique metric identifier}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Abbreviation}{abbreviation for the metric}
#'   \item{Metric}{name of the metric}
#'   \item{Numerator}{data source for the numerator}
#'   \item{Denominator}{data source for the denominator}
#'   \item{Model}{model used to calculate metric}
#'   \item{Score}{type of score reported}
#'   \item{Type}{statistical outcome type}
#'   \item{Threshold}{thresholds to be used for bounds and flags}
#'   \item{RiskScoreWeight}{weight assigned to the risk score}
#'   \item{AccrualThreshold}{minimum numerator required to return a score and calculate a flag}
#'   \item{AccrualMetric}{metric used to apply threshold to}
#'   \item{ID}{ID}
#'   \item{Priority}{Priority in workflow}
#'   \item{AnalysisType}{analysis type}
#'   \item{Flag}{thresholds to be used for vFlags argument}
#'   \item{ScoreCol}{Column used for `Analyze_Identity()`}
#'   \item{nNumDeviations}{Number of standard deviations to flag QTL}
#'   \item{nPropRate}{Proposed threshold}
#'   \item{Active}{logical flag indicating whether the metric is active}
#'   \item{GenerateRiskSignal}{logical flag indicating whether to generate a risk signal}
#'   \item{WindowDays}{number of days in the metric's observation window}
#'   \item{ValueCol}{column of repeated measurements evaluated by repeat-measure metrics}
#'   \item{WindowLength}{number of consecutive measurements in each repeat-measure window}
#'   \item{NumeratorCol}{column used as the numerator by repeat-measure metrics}
#'   \item{DenominatorCol}{column used as the denominator by repeat-measure metrics}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingMetrics_study.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingMetrics_study
#' @docType data
#' @usage reportingMetrics_study
#' @keywords datasets
NULL

#' reportingBounds_study Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{Threshold}{number of standard deviations that the upper and lower bounds are based on}
#'   \item{Denominator}{calculated denominator value}
#'   \item{LogDenominator}{calculated log denominator value}
#'   \item{Numerator}{calculated numerator value}
#'   \item{Metric}{calculated rate/metric value}
#'   \item{MetricID}{unique metric identifier}
#'   \item{StudyID}{unique study identifier}
#'   \item{SnapshotDate}{date of the snapshot}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingBounds_study.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingBounds_study
#' @docType data
#' @usage reportingBounds_study
#' @keywords datasets
NULL

#' reportingResults_study Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A data frame.
#' @section Columns:
#' Columns may vary between test data releases. Typical columns:
#' \describe{
#'   \item{GroupID}{grouping variable}
#'   \item{GroupLevel}{level of grouping variable}
#'   \item{Numerator}{number of flags in group}
#'   \item{Denominator}{total subjects in group}
#'   \item{Metric}{calculated rate/metric value}
#'   \item{Score}{statistical score}
#'   \item{Flag}{ordinal flag to be applied}
#'   \item{MetricID}{unique metric identifier}
#'   \item{StudyID}{unique study identifier}
#'   \item{SnapshotDate}{date of the snapshot}
#' }
#' @inheritSection lSource Release selection
#' @source `reportingResults_study.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name reportingResults_study
#' @docType data
#' @usage reportingResults_study
#' @keywords datasets
NULL

#' lSource Dataset
#'
#' `r lifecycle::badge("stable")`
#'
#' Downloaded on first use from a gsm.datasim test data release and cached
#' locally. The release is automatically chosen to match the installed gsm
#' packages. To change where or how the data is cached, see
#' [use_testdata_cache_dir()].
#'
#' @format A named list of data frames, one per raw source domain,
#'   representing a single study snapshot.
#' @section Data frames:
#' Data frames may vary between test data releases. Typical entries:
#' \describe{
#'   \item{"Raw_AE"}{AE Source dataset}
#'   \item{"Raw_DATACHG"}{DATACHG Source dataset}
#'   \item{"Raw_DATAENT"}{DATAENT Source dataset}
#'   \item{"Raw_Death"}{Death Source dataset}
#'   \item{"Raw_ENROLL"}{Enroll Source dataset}
#'   \item{"Raw_IE"}{IE Source dataset}
#'   \item{"Raw_LB"}{Lab Source dataset}
#'   \item{"Raw_OverallResponse"}{Overall Response Source dataset}
#'   \item{"Raw_PD"}{Protocol Deviation Source dataset}
#'   \item{"Raw_PK"}{PK Source dataset}
#'   \item{"Raw_QUERY"}{Query Source dataset}
#'   \item{"Raw_Randomization"}{Randomization Source dataset}
#'   \item{"Raw_SDRGCOMP"}{SDRGCOMP Source dataset}
#'   \item{"Raw_SITE"}{SITE Source dataset}
#'   \item{"Raw_STUDY"}{Study Source dataset}
#'   \item{"Raw_STUDCOMP"}{STUDCOMP Source dataset}
#'   \item{"Raw_SUBJ"}{SUBJ Source dataset}
#'   \item{"Raw_VISIT"}{Visit Source dataset}
#'   \item{"Raw_VS"}{Vital Signs Source dataset}
#'   }
#' @section Release selection:
#' The data comes from, in order of priority:
#' * [use_testdata_snapshot()]: a local snapshot folder. Nothing is downloaded
#'   or cached.
#' * [use_testdata_tag()]: an exact `data-*` release tag.
#' * Otherwise, the release built with the gsm packages you have installed,
#'   looked up in gsm.datasim's test data index:
#'   1. If gsm.datasim built the data with exactly your installed versions,
#'      that data is used.
#'   2. Otherwise, each installed package narrows the candidates: by its
#'      GitHub commit (`RemoteSha`) if that commit was built, else by the
#'      same version, else by the newest built version no higher than yours.
#'      Packages that aren't installed don't narrow anything.
#'   3. Among the remaining candidates, the most recently built is used.
#'
#'   If nothing matches, gsm.core warns and falls back to the release it used
#'   last. If there's none (or the data can't be read), the object is `NULL`
#'   with a warning. The warning names the package that ruled out every
#'   build; usually that means updating it (or the other gsm packages) to a
#'   compatible set.
#'
#' Each override can also be set with an environment variable before gsm.core
#' loads; see [use_testdata_snapshot()].
#' @source `lSource.rds` from a `data-*` release of
#'   <https://github.com/Gilead-Public/gsm.datasim/releases>.
#' @name lSource
#' @docType data
#' @usage lSource
#' @keywords datasets
NULL
