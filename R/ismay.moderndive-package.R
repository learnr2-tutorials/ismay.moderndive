#' Tutorials for Statistical Inference via Data Science
#'
#' A collection of interactive tutorials, one per chapter, accompanying
#' *Statistical Inference via Data Science: A ModernDive into R and the Tidyverse* by Chester Ismay, Albert Y. Kim, and Arturo Valdivia.
#' Tutorials are built with the learnr2 package: Quarto documents rendered to
#' static web pages. Students do the work in their own `analysis.qmd`, using
#' AI, and submit evidence of each step.
#'
#' @description
#' The ismay.moderndive package provides interactive tutorials on data science with the tidyverse, regression, and statistical inference by simulation.
#'
#' @section Tutorials:
#' \itemize{
#'   \item \strong{Getting Started with Data in R} (getting-started): Chapter 1 --- data frames, observations and variables, data types, quantitative and categorical variables, missing values, identification and measurement variables, help files
#'   \item \strong{Data Visualization} (data-visualization): Chapter 2 --- the grammar of graphics, scatterplots, overplotting, linegraphs, histograms and bins, faceting, boxplots, barplots
#'   \item \strong{Data Wrangling} (data-wrangling): Chapter 3 --- the pipe, filter, summarize, group_by, missing values and na.rm, mutate, arrange, inner and anti joins, select and rename
#'   \item \strong{Data Importing and Tidy Data} (tidy-data): Chapter 4 --- importing CSV and Excel files, tidy data, converting wide data to tidy format, time-series plots of democracy scores
#'   \item \strong{Simple Linear Regression} (simple-linear-regression): Chapter 5 --- correlation, fitting a regression line, slope and intercept, fitted values and residuals, least squares, confounding, a categorical explanatory variable and offsets from a baseline
#'   \item \strong{Multiple Regression} (multiple-regression): Chapter 6 --- dummy variables, interaction and parallel slopes models, fitted values and residuals, partial slopes
#'   \item \strong{Sampling} (sampling): Chapter 7 --- population and sample, sampling variation, standard error, the Central Limit Theorem, difference in sample proportions, floating-point weights
#'   \item \strong{Estimation, Confidence Intervals, and Bootstrapping} (confidence-intervals): Chapter 8 --- point and interval estimates, the normal and t distributions, what 95\% confidence means, bootstrap samples, the infer workflow, percentile and standard error intervals, a difference in proportions
#'   \item \strong{Hypothesis Testing} (hypothesis-testing): Chapter 9 --- null and alternative hypotheses, permutation tests with infer, p-values, significance levels, Welch's t-test, Type I and Type II errors
#'   \item \strong{Inference for Regression} (inference-for-regression): Chapter 10 --- regression tables, standard errors and confidence intervals for slopes, LINE conditions and residual diagnostics, bootstrap and permutation inference for simple and multiple regression, model comparison with ANOVA
#'   \item \strong{Tell Your Story with Data} (tell-your-story): Chapter 11 --- log10 transformations, interaction and parallel slopes models, prediction, time series, permutation test, data storytelling
#' }
#'
#' @section Running Tutorials:
#' To run a tutorial, use:
#' \code{learnr2::run_tutorial(name = "tutorial_name", package = "ismay.moderndive")}
#'
#' @importFrom learnr2 question
#'
#' @keywords internal
"_PACKAGE"
