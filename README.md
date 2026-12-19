<!-- README.md is generated from README.Rmd. Please edit that file -->

# ModernDive Tutorials

<!-- badges: start -->
[![R build status](https://github.com/learnr2-tutorials/ismay.moderndive/workflows/R-CMD-check/badge.svg)](https://github.com/learnr2-tutorials/ismay.moderndive/actions)
<!-- badges: end -->

Package website: <https://learnr2-tutorials.github.io/ismay.moderndive/>

## About this package

**ismay.moderndive** is a collection of tutorials, one per chapter, accompanying [*Statistical Inference via Data Science: A ModernDive into R and the Tidyverse*](https://moderndive.com/v2/) (2nd edition) by Chester Ismay, Albert Y. Kim, and Arturo Valdivia. Students work through each chapter's ideas in R, using AI to build an analysis in their own Quarto document. Built with **[learnr2](https://github.com/PPBDS/learnr2)**: each tutorial is a Quarto document rendered to a static web page.

The tutorials use sentences and figures from the book, some adapted, under its [CC BY-NC-SA 4.0 license](https://creativecommons.org/licenses/by-nc-sa/4.0/). That material may not be used commercially, and stays under the same license. Everything else in the package is MIT licensed.

## Installation

Install the development version from [GitHub](https://github.com/) with:

``` r
remotes::install_github("learnr2-tutorials/ismay.moderndive", dependencies = TRUE)
```

This also installs **learnr2** from CRAN and every package the tutorials use. Rendering a tutorial requires the [Quarto CLI](https://quarto.org/docs/get-started/).

## Suggested paths

The book has four parts, and its preface suggests no particular path through them. There is one tutorial per chapter, so each of these is also a path through the tutorials.

- **A full course:** the tutorials in order, Chapters 1 to 11.
- **Data science with the tidyverse:** Chapters 1 to 4, on visualizing, wrangling, importing, and tidying data.
- **Modeling and inference, for students who already know the tidyverse:** Chapters 5 to 10. Chapters 8 to 10 build on Chapter 7, which introduces sampling distributions, so do not skip it.

No tutorial relies on setup done in another.

## Tutorials

The recommended way to launch tutorials is with the [R Tutorials extension for VS Code](https://open-vsx.org/extension/PPBDS/vscode-r-tutorials), which lists every installed tutorial and lets you start one with a click.

As a backup, you can launch a tutorial from the R console with `learnr2::run_tutorial()`, providing the short name of the tutorial and the package name.

```
learnr2::run_tutorial(name = "getting-started",
                     package = "ismay.moderndive")
```

The tutorials are being written, one per chapter, in the book's order. Each is listed here when it is added.

- *Getting Started with Data in R* ("getting-started"). Chapter 1: data frames, observations, and variables in the **nycflights23** data, where the missing values in `flights` turn out to be canceled flights, bunched on a few summer days, and the `airports` table turns out to have a name shared by three airports and two airports in Europe. <!-- 1 -->
- *Data Visualization* ("data-visualization"). Chapter 2: the grammar of graphics and the five named graphs, with transparency, jittering, and faceting. Envoy Air's delays and early-January wind at Newark lead to scatterplots and linegraphs; then a gappy histogram of New York wind speeds reveals that they were recorded in whole knots, and a faceted barplot shows which airline leads at each New York airport. <!-- 2 -->
- *Data Wrangling* ("data-wrangling"). Chapter 3: filtering, summarizing, and grouping the hourly `weather` data, which shows that JFK was the windiest airport in every month and that `wind_gust` is only `wind_speed` times a fixed number; then mutating, sorting, and joining `flights` with `airlines` and `airports`, which shows that, of the ten busiest destinations, flights to San Francisco made up the most time in the air. <!-- 3 -->
- *Data Importing and Tidy Data* ("tidy-data"). Chapter 4: importing the same democracy scores from a CSV file and an Excel file, then reshaping FiveThirtyEight's `drinks` into tidy format so a side-by-side barplot can show which of four countries leads in beer, wine, and spirits; then plotting Guatemala's swings between democracy and autocracy, and finding that 15 former Soviet republics share one identical row of scores, so the Soviet Union counts fifteen times in the 96-country average that jumps in 1992. <!-- 4 -->
- *Simple Linear Regression* ("simple-linear-regression"). Chapter 5: fitting and interpreting a regression of fertility rate on life expectancy, and of life expectancy on continent, with fitted values and residuals. The first topic finds Niger and Israel far above the line, and the second finds Afghanistan 21.3 years below Asia's mean life expectancy, while North Africa sits far above Africa's. <!-- 5 -->
- *Multiple Regression* ("multiple-regression"). Chapter 6: models of fertility rate with life expectancy and income group, and of credit card debt with credit limit and income. The first topic finds that fertility falls with life expectancy in every income group, but least steeply in high-income countries; the second finds that the slope of income on debt flips from positive to negative once credit limit is held fixed. <!-- 6 -->
- *Sampling* ("sampling"). Chapter 7: populations, samples, and sampling distributions, simulated with `rep_slice_sample()`. The first topic finds that samples of 100 red and white balls vary about half as much as samples of 25; the second finds that 516 almonds weighing 3.8 grams are stored as 3.8000000000000003, which flips the sign of the book's difference in proportions. <!-- 7 -->
- *Estimation, Confidence Intervals, and Bootstrapping* ("confidence-intervals"). Chapter 8: confidence intervals from the normal and t distributions, and bootstrap intervals by **infer**'s percentile and standard error methods. The first topic draws 100 samples from a bowl of 5,000 almonds and finds that 95 of their 95% intervals capture the population mean; the second bootstraps the Mythbusters yawning experiment and finds an interval that includes zero. <!-- 8 -->
- *Hypothesis Testing* ("hypothesis-testing"). Chapter 9: permutation tests with **infer**, $p$-values, significance levels, and Type I and Type II errors. One topic finds that metal's 3.4-point edge in Spotify popularity rates is significant at α = 0.1, though repeated copies of songs on compilation albums pull it down; the other runs the action-versus-romance IMDb test (p = 0.004, which does not reject at α = 0.001), then examines the full `movies` population and finds a real difference that the test missed: a Type II error. <!-- 9 -->
- *Inference for Regression* ("inference-for-regression"). Chapter 10: confidence intervals, $p$-values, and LINE residual checks for regression, by theory and by simulation. The Old Faithful topic finds that none of 1,000 shuffled slopes comes near the observed 0.371 minutes of waiting per second of eruption; the coffee-quality topic finds that continent of origin is significant in the regression table but not in a permutation test. <!-- 10 -->
- *Tell Your Story with Data* ("tell-your-story"). Chapter 11: two case studies that run the whole pipeline. Seattle house prices go through a log10 transformation and an interaction model to a prediction in dollars and a plot showing that price rises fastest with size for houses in the best condition; ten years of US births go from a 1999 time series with its 9/9/99 spike to a permutation test and a plot showing that births fall short most on Friday the 13th. <!-- 11 -->
