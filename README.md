<!-- badges: start -->

[![Lifecycle: stable](https://img.shields.io/badge/lifecycle-stable-brightgreen.svg)](https://lifecycle.r-lib.org/articles/stages.html#stable)

<div class="pkgdown-release">

[![R-CMD-check](https://github.com/Gilead-Public/gsm.core/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main)](https://github.com/Gilead-Public/gsm.core/actions/workflows/R-CMD-check.yaml)
[![test-coverage](https://github.com/Gilead-Public/gsm.core/actions/workflows/test-coverage.yaml/badge.svg?branch=main)](https://github.com/Gilead-Public/gsm.core/actions/workflows/test-coverage.yaml)
[![pkgdown-all](https://github.com/Gilead-Public/gsm.core/actions/workflows/pkgdown-all.yaml/badge.svg?branch=main)](https://github.com/Gilead-Public/gsm.core/actions/workflows/pkgdown-all.yaml)

</div>

<div class="pkgdown-devel">

[![R-CMD-check](https://github.com/Gilead-Public/gsm.core/actions/workflows/R-CMD-check.yaml/badge.svg?branch=dev)](https://github.com/Gilead-Public/gsm.core/actions/workflows/R-CMD-check.yaml)
[![test-coverage](https://github.com/Gilead-Public/gsm.core/actions/workflows/test-coverage.yaml/badge.svg?branch=dev)](https://github.com/Gilead-Public/gsm.core/actions/workflows/test-coverage.yaml)
[![pkgdown-all](https://github.com/Gilead-Public/gsm.core/actions/workflows/pkgdown-all.yaml/badge.svg?branch=dev)](https://github.com/Gilead-Public/gsm.core/actions/workflows/pkgdown-all.yaml)

</div>

<!-- badges: end -->

# Good Statistical Monitoring `{gsm.core}` R package

The `{gsm.core}` package provides the analytical foundation for a standardized Risk Based Quality Monitoring (RBQM) framework for clinical trials that pairs a flexible data pipeline with robust reports like the one shown below.

<center>![](man/figures/gsm_report_screenshot_1.png)</center>

This README provides a high-level overview of `{gsm.core}`; see the [package website](https://gilead-public.github.io/gsm.core/) for additional details.

The `{gsm.core}` package is a successor package to [`{gsm}`](https://github.com/Gilead-Public/gsm), which has been deprecated as of March 2025. The contents of `{gsm}` have been split out among 4 packages as follows:

1.  **`{gsm.core}`**: A package containing the analytics functionality used to construct and evaluate metrics.
2.  [**`{workr}`**](https://github.com/Gilead-Public/workr): A package that provides the workflow runtime used to execute YAML-defined steps and workflows.
3.  [**`{gsm.mapping}`**](https://github.com/Gilead-Public/gsm.mapping): A package that provides workflows to apply the necessary data transformation from raw/source datasets to appropriate domains.
4.  [**`{gsm.kri}`**](https://github.com/Gilead-Public/gsm.kri): A package that provides workflows to generate metrics and functionality to visualize and report on these metrics.
5.  [**`{gsm.reporting}`**](https://github.com/Gilead-Public/gsm.reporting): A package that provides workflows to generate the reporting data model needed to generate reports.

## Installation

You can install the latest release of gsm.core from [GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("Gilead-Public/gsm.core@*release")
```

<div class="pkgdown-devel">

You can install the development version of gsm.core from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("Gilead-Public/gsm.core")
```

</div>

# Background

The `{gsm.core}` package lays the framework to perform risk assessments primarily focused on detecting differences in quality at the site-level. "High quality" is defined as the absence of errors that matter. We interpret this as focusing on detecting potential issues related to critical data or process across the major risk categories of safety, efficacy, disposition, treatment, and general quality, where each category consists of one or more risk assessment(s). Each risk assessment will analyze the data to flag sites with potential issues and provide a visualization to help the user understand the issue. Some relevant references are provided below.

-   Centralized Statistical Monitoring: [1](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC7308734/), [2](https://pubmed.ncbi.nlm.nih.gov/38796099/)
-   EMA/FDA Guidance on Risk Based Management: [1](https://www.fda.gov/media/121479/download), [2](https://www.fda.gov/media/116754/download), [3](https://www.ema.europa.eu/en/documents/scientific-guideline/reflection-paper-risk-based-quality-management-clinical-trials_en.pdf)
-   Risk Based Quality Management: [1](https://www.lexjansen.com/phuse-us/2024/ar/PAP_AR04.pdf), [2](http://www.transceleratebiopharmainc.com/wp-content/uploads/2017/09/Risk-Based-Quality-Managment.pdf), [3](https://pubmed.ncbi.nlm.nih.gov/38722529/)
-   Related tools: [1](https://cluepoints.com/)

# Process Overview

The `{gsm.core}` package is the foundation of a data pipeline for RBM using R. The package, along with `{gsm.mapping}`, `{gsm.kri}` and `{gsm.reporting}` provides a framework that allows users to **assess** and **visualize** site-level risk in clinical trial data. The packages currently provide assessments for the following domains:

1.  Adverse Event Reporting Rate
2.  Serious Adverse Event Reporting Rate
3.  Non-important Protocol Deviation Rate
4.  Important Protocol Deviation Rate
5.  Grade 3+ Lab Abnormality Rate
6.  Study Discontinuation Rate
7.  Treatment Discontinuation Rate
8.  Query Rate
9.  Outstanding Query Rate
10. Outstanding Data Entry Rate
11. Data Change Rate
12. Screen Failure Rate
13. PK Collection Compliance Rate
14. Ineligibility
15. Premature Death Rate

All `{gsm.core}` assessments use a standardized 6 step data pipeline:

1.  **Input_Rate** - Converts `raw` data to `input` data.
2.  **Transform** - Converts `input` data to `transformed` data.
3.  **Analyze** - Converts `transformed` data to `analyzed` data.
4.  **Threshold** - Uses `analyzed` data to create one or more numeric `thresholds`.
5.  **Flag** - Uses `analyzed` data and numeric `thresholds` to create `flagged` data.
6.  **Summarize** - Selects key columns from `flagged` data to create `summary` data.

To learn more about `{gsm.core}`'s data pipeline, visit the [Data Pipeline article](https://gilead-public.github.io/gsm.core/articles/DataModel.html).

# Reporting

Detailed RMarkdown/HTML reporting is built into `{gsm.core}`, and provides a detailed overview of all risk assessments for a given trial. For example, an AE risk assessment looks like this:

<center>![](man/figures/gsm_report_screenshot_2.png)</center>

Full reports for a sample trial run with [`{clindata}`](https://github.com/Gilead-BioStats/clindata) are provided below:

-   [Site Report](https://gilead-public.github.io/gsm.kri/examples/Example_SiteReport.html)
-   [Country Report](https://gilead-public.github.io/gsm.kri/examples/Example_CountryReport.html)

# Getting Started

Interested in using {gsm}? Key resources are provided in response to the FAQs below.

## How do I calculate a metric?

See the "Process Overview" section above and then check out these articles:

-   [Step-by-Step Analysis Workflow Vignette](https://gilead-public.github.io/gsm.core/articles/DataAnalysis.html) walks users the step-by-step process for creating metrics (KRIs, QTLs, etc) in {gsm}.
-   [Adverse Event KRI Cookbook Example](https://gilead-public.github.io/gsm.kri/dev/examples/Cookbook_AdverseEventKRI.html) provides hands-on examples of how to customize KRI metrics related to Adverse events.

## How do I evaluate a study?

The {gsm} workflow process allows creation of reusable pipelines for study (or even cross-study) data snapshots including data mapping, calculation of multiple metrics and creation of reports. Runtime execution is provided by `{workr}`, while `{gsm.core}` provides the analytical functions used inside those workflows. See the articles below for details and examples.

-   [Data Model Vignette](https://gilead-public.github.io/gsm.core/articles/DataModel.html) explains the data pipeline used to calculate multiple metrics and generate study-level reports.
-   [Adverse Event Workflow Example](https://gilead-public.github.io/gsm.kri/dev/examples/Cookbook_AdverseEventWorkflow.html) demonstrates how to create a configurable workflow using YAML to define the analysis pipeline.
-   [Reporting Workflow Example](https://gilead-public.github.io/gsm.kri/dev/examples/Cookbook_ReportingWorkflow.html) demonstrates a complete workflow from raw data to KRI reports using standard metrics.

## How do I customize my study?

The {gsm} framework is designed to be highly modular and customizable. The sections above show examples of customized metrics and workflows. It's also straightforward to add entire custom modules that add new mappings, metrics and reports. See the vignette below for details.

-   [gsm Extensions Vignette](https://gilead-public.github.io/gsm.core/articles/gsmExtensions.html) describes how to extend {gsm.core} by creating new ‘modules’, including metrics, reports and shiny apps that can be run using the standard gsm pipeline.

## What reports are available for my study?

Here are links to sample reports that are available in the {gsm} family of packages. We're working on adding more all the time and will continue adding examples to this list as they are released.

-   [Site KRI Report](https://gilead-public.github.io/gsm.kri/examples/Example_SiteReport.html)
-   [Country KRI Report](https://gilead-public.github.io/gsm.kri/examples/Example_CountryReport.html)
-   [Eligibility Report](https://gilead-public.github.io/gsm.kri/dev/examples/Example_Eligibility.html)
-   [Cross-Study Site Risk Score Report](https://gilead-public.github.io/gsm.kri/dev/examples/Example_CrossStudySRS.html)
-   [QTL Report](https://gilead-public.github.io/gsm.qtl/examples/Example_QTL.html)
-   [Good Statistical Monitoring Shiny App](https://rinpharma.shinyapps.io/gsm-app/)

# Quality Control

Since {gsm.core} is designed for use in a [GCP](https://en.wikipedia.org/wiki/Good_clinical_practice) framework, we have conducted extensive quality control as part of our development process. Our quality‑control framework includes the following components:

## Testing & Qualification

-   **Unit Tests** - Written for all core functions to verify individual component behavior.
-   **Workflow/Qualification Tests** - System-wide functional, performance, and usability testing confirming that core workflows execute as expected.
-   **Regression Testing** - Extensive QC and testing performed before each release to prevent regressions.
-   **Code Examples** - Cookbook articles and roxygen2 examples demonstrate proper function usage.

## Documentation & Specifications

-   **Function Documentation** - Comprehensive roxygen2 documentation maintained for all functions.
-   **Data Specifications** - Machine-readable specifications for all KRIs, automatically integrated into function documentation.
-   **Contributor Guidelines** - Step-by-step processes for code development, releases, and workflow YAML conventions are provided in [CONTRIBUTING.md](.github/CONTRIBUTING.md) and must be followed for contributions.

## Development Practices

-   **Code Review** - All changes reviewed and approved via GitHub Pull Requests by QC programmers.
-   **Continuous Integration** - Automated workflows via GitHub Actions. Full list of GitHub Actions utilized can be found in the [GitHub Actions Workflows](https://gilead-public.github.io/gsm.utils/index.html#github-actions-workflows) section of the `{gsm.utils}` package.
-   **Package Checks** - Standard R package checks must pass before PRs are merged.

## Qualification Framework

{gsm.core} utilizes [`{qcthat}`](https://gilead-public.github.io/qcthat/index.html) package that provides a structured qualification process by:

-   Linking package requirements (documented as GitHub issues) to qualification and unit tests
-   Generating automated qualification reports showing requirement coverage and test results for every PR and release.
-   Documenting the computing environment for full traceability
-   Integrating with GitHub Actions workflows

This comprehensive approach ensures all requirements are properly tested and verified before each release.

Additional detail, including links to functional documentation and vignettes, is available in the [package website](https://gilead-public.github.io/gsm.core/).

