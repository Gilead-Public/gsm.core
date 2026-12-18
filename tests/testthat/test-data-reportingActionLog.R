# reportingActionLog is optional, so require it (and the reporting objects it
# is compared with) explicitly.
actionlog_objects <- c(
  "reportingActionLog",
  "reportingResults",
  "reportingGroups",
  "reportingMetrics"
)

test_that("reportingActionLog is served from the test data release", {
  expect_true("reportingActionLog" %in% testdata_object_names())
  expect_false("action_log_testdata" %in% getNamespaceExports("gsm.core"))
})

test_that("reportingActionLog has the ActionLog columns and types", {
  skip_if_no_testdata(actionlog_objects)
  types <- c(
    StudyID = "character",
    SnapshotDate = "Date",
    GroupLevel = "character",
    GroupID = "character",
    MetricID = "character",
    State = "character",
    AssignedTo = "character",
    RiskSignalID = "character",
    RiskSignalURL = "character",
    SignalDescription = "character",
    RecommendedAction = "character",
    ActionTaken = "character",
    CTMSID = "character",
    CreatedDate = "Date",
    ResolvedDate = "Date",
    ExtractionDate = "Date",
    RiskSignalDuplicateFlag = "logical",
    RelevantSnapshotDate = "Date",
    RelevantSnapshotFlag = "logical",
    RiskSignalAge = "numeric",
    FunctionalArea = "character",
    GroupLabel = "character",
    MetricLabel = "character",
    MetricAbbreviation = "character",
    Country = "character",
    ActionID = "character",
    ActionURL = "character",
    ActionState = "character",
    RiskSignalState = "character",
    ActionCreatedDate = "Date",
    ActionResolvedDate = "Date",
    ActionCriticality = "logical",
    MetricType = "character"
  )

  expect_s3_class(reportingActionLog, "data.frame")
  expect_gt(nrow(reportingActionLog), 0L)
  expect_named(reportingActionLog, names(types))
  actual <- vapply(
    reportingActionLog,
    function(column) if (inherits(column, "Date")) "Date" else class(column)[[1]],
    character(1)
  )
  expect_identical(actual, types)
})

test_that("reportingActionLog has unique identities within frozen extractions", {
  skip_if_no_testdata(actionlog_objects)
  key <- c("StudyID", "SnapshotDate", "GroupLevel", "GroupID", "MetricID")
  identity <- c("ExtractionDate", "RiskSignalID", "ActionID")

  expect_false(anyNA(reportingActionLog[key]))
  expect_false(anyDuplicated(reportingActionLog[c(key, identity)]) > 0L)
  expect_true(anyDuplicated(reportingActionLog[c(key, "ExtractionDate")]) > 0L)
})

test_that("reportingActionLog action IDs are scoped to their risk signal", {
  skip_if_no_testdata(actionlog_objects)
  actioned <- reportingActionLog[!is.na(reportingActionLog$ActionID), ]

  expect_gt(nrow(actioned), 0L)
  expect_true(all(startsWith(
    actioned$ActionID,
    paste0("ACT-", actioned$RiskSignalID, "-")
  )))
  expect_match(actioned$ActionID, "^ACT-.+-[0-9]+$")
})

test_that("reportingActionLog uses synthetic organization URLs", {
  skip_if_no_testdata(actionlog_objects)
  urls <- stats::na.omit(c(
    reportingActionLog$RiskSignalURL,
    reportingActionLog$ActionURL
  ))

  expect_gt(length(urls), 0L)
  expect_true(all(
    startsWith(urls, "https://dev.azure.com/example-org/") |
      startsWith(urls, "https://example.invalid/")
  ))
})

test_that("reportingActionLog aligns with flagged site KRI results", {
  skip_if_no_testdata(actionlog_objects)
  key <- c("StudyID", "SnapshotDate", "GroupLevel", "GroupID", "MetricID")
  results <- reportingResults
  results$SnapshotDate <- as.Date(results$SnapshotDate)
  results$GroupID <- as.character(results$GroupID)
  expected <- results[
    results$GroupLevel == "Site" &
      grepl("^Analysis_kri", results$MetricID) &
      !is.na(results$Flag) &
      results$Flag != 0,
    key,
    drop = FALSE
  ]

  make_key <- function(data) do.call(paste, c(data[key], sep = "\r"))
  expect_setequal(make_key(reportingActionLog), make_key(expected))
})

test_that("reportingActionLog labels match the reporting metadata", {
  skip_if_no_testdata(actionlog_objects)
  metric <- match(reportingActionLog$MetricID, reportingMetrics$MetricID)
  expect_false(anyNA(metric))
  expect_identical(
    reportingActionLog$MetricLabel,
    as.character(reportingMetrics$Metric[metric])
  )
  expect_identical(
    reportingActionLog$MetricAbbreviation,
    as.character(reportingMetrics$Abbreviation[metric])
  )

  sites <- reportingGroups[reportingGroups$GroupLevel == "Site", ]
  site_param <- function(param) {
    rows <- sites[sites$Param == param, ]
    as.character(rows$Value[
      match(reportingActionLog$GroupID, as.character(rows$GroupID))
    ])
  }
  expect_identical(
    reportingActionLog$GroupLabel,
    site_param("InvestigatorLastName")
  )
  expect_identical(reportingActionLog$Country, site_param("Country"))
})

test_that("reportingActionLog demonstrates proxy reviews", {
  skip_if_no_testdata(actionlog_objects)
  results <- reportingResults
  results$SnapshotDate <- as.Date(results$SnapshotDate)
  results$GroupID <- as.character(results$GroupID)
  expect_false("ActionedDate" %in% names(reportingActionLog))
  latest <- results[results$SnapshotDate == max(results$SnapshotDate), ]
  green <- latest[!is.na(latest$Flag) & latest$Flag == 0, ]
  last_read <- reportingActionLog[
    reportingActionLog$ExtractionDate == max(reportingActionLog$ExtractionDate),
  ]
  reviewed <- merge(
    green,
    last_read,
    by = c("StudyID", "GroupLevel", "GroupID", "MetricID"),
    suffixes = c("_current", "_signal")
  )
  expect_gt(nrow(reviewed), 0L)
  expect_true(all(reviewed$State == "Closed Action"))
  expect_true(all(reviewed$SnapshotDate_signal < reviewed$SnapshotDate_current))
})

test_that("reportingActionLog contains valid longitudinal action metadata", {
  skip_if_no_testdata(actionlog_objects)
  expect_true(all(
    reportingActionLog$ExtractionDate >= reportingActionLog$SnapshotDate
  ))
  expect_setequal(
    unique(reportingActionLog$State),
    c("Awaiting Triage", "No Action", "Open Action", "Closed Action")
  )
  expect_false(any(reportingActionLog$RiskSignalDuplicateFlag))
  expect_true(length(unique(reportingActionLog$SnapshotDate)) > 1L)
  expect_equal(
    sort(unique(reportingActionLog$ExtractionDate)),
    sort(unique(as.Date(reportingResults$SnapshotDate)))
  )
  expect_true(anyNA(reportingActionLog$ActionID))
  expect_equal(
    reportingActionLog$State,
    ifelse(
      is.na(reportingActionLog$ActionID),
      reportingActionLog$RiskSignalState,
      reportingActionLog$ActionState
    )
  )
})

test_that("frozen ActionLog reads retain identities and lifecycle dates", {
  skip_if_no_testdata(actionlog_objects)
  signal_key <- with(
    reportingActionLog,
    paste(StudyID, SnapshotDate, GroupLevel, GroupID, MetricID)
  )
  expect_true(all(vapply(
    split(reportingActionLog$RiskSignalID, signal_key),
    function(values) length(unique(values)) == 1L,
    logical(1)
  )))
  for (field in c("CreatedDate", "ActionCreatedDate", "ActionResolvedDate")) {
    identifiers <- if (field == "CreatedDate") {
      reportingActionLog$RiskSignalID
    } else {
      reportingActionLog$ActionID
    }
    present <- !is.na(identifiers) & !is.na(reportingActionLog[[field]])
    keys <- paste(reportingActionLog$StudyID[present], identifiers[present])
    expect_true(all(vapply(
      split(reportingActionLog[[field]][present], keys),
      function(values) length(unique(values)) == 1L,
      logical(1)
    )))
  }
  expect_true(all(
    is.na(reportingActionLog$CreatedDate) |
      reportingActionLog$CreatedDate <= reportingActionLog$ExtractionDate
  ))
  expect_true(all(
    is.na(reportingActionLog$ActionCreatedDate) |
      reportingActionLog$ActionCreatedDate <= reportingActionLog$ExtractionDate
  ))
})
