# Project guide: ismay.moderndive

`ismay.moderndive` is a learnr2 tutorial package with one tutorial per
chapter of *Statistical Inference via Data Science: A ModernDive into R
and the Tidyverse*, covering data visualization and wrangling with the
tidyverse, regression, and statistical inference by simulation.

## Read first: making-tutorials

The rules for every tutorial live in
**[learnr2-tutorials/making-tutorials](https://github.com/learnr2-tutorials/making-tutorials)**
(locally:
[`../making-tutorials/`](https://learnr2-tutorials.github.io/making-tutorials/)):
its
[guide](https://github.com/learnr2-tutorials/making-tutorials/blob/main/guide.md)
and [style
rules](https://github.com/learnr2-tutorials/making-tutorials/blob/main/style.md).
Read them first. They are the default wherever this file is silent.

This file is the package’s `PROJECT-GUIDE.md`, which the guide requires
of every collection (§1, *The project guide*). It says only what is
specific to this package: its source, what the guide leaves to the
project, and the departures. `CLAUDE.md` only imports it. Both are
build-ignored. When a lesson learned here applies to every collection,
fix it in making-tutorials, not here.

## The source

**[*Statistical Inference via Data Science: A ModernDive into R and the
Tidyverse*](https://moderndive.com/v2/)** (2nd edition) by Chester
Ismay, Albert Y. Kim, and Arturo Valdivia. Its source is
[moderndive/ModernDive_book](https://github.com/moderndive/ModernDive_book),
on the **`v2` branch** (the default branch is the first edition): one
Quarto file per chapter (`02-visualization.qmd`), with hand-made images
in `images/`. Work from the `.qmd`, so that copied sentences are exact.

**License: [CC BY-NC-SA
4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)**, in the
repo’s `LICENSE.md`. The guide’s *copy and adapt* rules apply (§7, *The
source’s license*), under both SA and NC. Acknowledge with the guide’s
sentence, naming CC BY-NC-SA 4.0. Leave out any figure the book credits
to someone else.

Each chapter’s tutorial:

| \# | Directory | Chapter | Source file |
|----|----|----|----|
| 1 | `getting-started` | [Getting Started with Data in R](https://moderndive.com/v2/01-getting-started.html) | `01-getting-started.qmd` |
| 2 | `data-visualization` | [Data Visualization](https://moderndive.com/v2/02-visualization.html) | `02-visualization.qmd` |
| 3 | `data-wrangling` | [Data Wrangling](https://moderndive.com/v2/03-wrangling.html) | `03-wrangling.qmd` |
| 4 | `tidy-data` | [Data Importing and Tidy Data](https://moderndive.com/v2/04-tidy.html) | `04-tidy.qmd` |
| 5 | `simple-linear-regression` | [Simple Linear Regression](https://moderndive.com/v2/05-regression.html) | `05-regression.qmd` |
| 6 | `multiple-regression` | [Multiple Regression](https://moderndive.com/v2/06-multiple-regression.html) | `06-multiple-regression.qmd` |
| 7 | `sampling` | [Sampling](https://moderndive.com/v2/07-sampling.html) | `07-sampling.qmd` |
| 8 | `confidence-intervals` | [Estimation, Confidence Intervals, and Bootstrapping](https://moderndive.com/v2/08-confidence-intervals.html) | `08-confidence-intervals.qmd` |
| 9 | `hypothesis-testing` | [Hypothesis Testing](https://moderndive.com/v2/09-hypothesis-testing.html) | `09-hypothesis-testing.qmd` |
| 10 | `inference-for-regression` | [Inference for Regression](https://moderndive.com/v2/10-inference-for-regression.html) | `10-inference-for-regression.qmd` |
| 11 | `tell-your-story` | [Tell Your Story with Data](https://moderndive.com/v2/11-tell-your-story-with-data.html) | `11-tell-your-story-with-data.qmd` |

## What this package sets

- **Reference tutorial:** `inst/tutorials/getting-started/`. Copy its
  patterns.
- **Patterns the reference tutorial set.** Load the tidyverse, never
  single tidyverse packages, plus the chapter’s data packages. Plot
  captions name the original source, “via the **nycflights23** package”
  (the Bureau of Transportation Statistics for `flights`), and state any
  rows a plot leaves out. Spell it “canceled”. At most one help-page
  exercise per tutorial, and only where the page teaches something the
  book does not; write it with the package name
  ([`?nycflights23::airports`](https://moderndive.github.io/nycflights23/reference/airports.html)),
  so it works without the package loaded. The book’s other datasets go
  into knowledge drops.
- **A data frame the book builds** (such as `UN_data_ch5`) is built in a
  data chunk of its own, refined while it is the last chunk, then left
  alone: “Delete the line that prints it, so that the chunk only creates
  it. Start a new chunk that …”. The setup chunk may build the same
  object under the same name, unless an exercise shows the object before
  it is built, as in `confidence-intervals`, where the student first
  prints the package’s `almonds_sample_100` and then overwrites it.
- **Coefficients are rounded**, as the style rules’ table asks for their
  standard errors: usually `lm(...) |> coef() |> round(3)`, with the
  rounding stated in the prompt.
- **Models are one pipe**, such as `lm(...) |> get_regression_points()`,
  not saved to an intermediate name. Use `drop_na()` where the book uses
  [`na.omit()`](https://rdrr.io/r/stats/na.fail.html).
- **`almonds_bowl` weights are not exact tenths.** The help page says
  weights are to the nearest tenth of a gram, but some are stored as,
  say, 3.8000000000000003, so `weight > 3.8` counts 516 almonds of
  exactly 3.8 grams. `sampling` makes this its discovery. Any later
  comparison of `weight` with a threshold rounds first:
  `round(weight, 1) > 3.8`. The book does not, so its difference in
  proportions in Chapter 7 has the wrong sign.
- **No fivethirtyeight.com links.** The site now redirects to ABC News.
  Link FiveThirtyEight’s data on GitHub (`fivethirtyeight/data`)
  instead.
- **Simulations** set the seed the book shows for that simulation, so
  our numbers match the book’s (76 in Chapter 7; 202 and 20 in Chapter
  8), or the chapter’s global seed where it shows none. The prompt gives
  the seed. Use the book’s functions (`rep_slice_sample()`,
  `rep_sample_n()`, the **infer** verbs). Several sample sizes go in one
  pipe: `c(25, 50, 100) |> map(\(size) ...) |> list_rbind()`.
- **Plots before Chapter 2.** The guide ends every topic with a plot, so
  Chapter 1’s tutorial has plots, though the book teaches **ggplot2** in
  Chapter 2. The AI writes the code, so students need not know
  **ggplot2** yet.
- **Students arrive** having done `vscode.tutorials` through its Quarto
  tutorial. They have not used the tidyverse: this book teaches it, in
  Chapters 1 to 4.
- **RStudio.** The book assumes RStudio. Our students use VS Code (guide
  §1), so never copy a sentence that names RStudio or its panes. Adapt
  it or leave it out.
- **Data** comes from the R packages the book uses, above all
  **moderndive** (the book’s own package), **nycflights23**,
  **fivethirtyeight**, and **gapminder**. Use the current CRAN version
  of each; where it differs from the book’s, follow the package (guide
  §7, *Not its outdated code*). A file the book reads from a URL is
  copied into the tutorial’s `data/` and downloaded from there.
- **Simulation before formulas.** The book teaches inference with
  **infer** (specify, hypothesize, generate, calculate, visualize), and
  so do our answer chunks. Students’ AI may simulate any way it likes,
  since what they compare is the result. Set a seed in every answer
  chunk that simulates, and give the seed in the prompt, so that results
  can be compared.
- **Learning checks** are the book’s exercises, not ours (guide §7, *Not
  its exercises*).
- **The chapter’s summary.** Each chapter ends with a *Conclusion*
  section. Copy its summary sentences into the tutorial’s Summary (guide
  §7), but not its *Additional resources* or *What’s to come?* text,
  beyond the further readings.

## Departures from the guide

Each entry names the rule, says what this package does instead, and why.
Mark a known gap that is not yet fixed *not yet done*.

- **`glimpse(flights)` shows 19 columns** in `getting-started`, against
  the style rules’ limit of about 15. The book’s Chapter 1 is built
  around that exact output, and it is 21 lines.
- **Two datasets and two finished plots in a topic** in
  `data-visualization` (guide §4, which pictures one working chunk
  ending in one plot per topic). Chapter 2 teaches five named graphs on
  four datasets, so each topic polishes one plot, keeps it, and starts a
  new chunk for the next. The finished page has four plots.
- **Our own alt text for a book figure** (guide §6, *Alt text*) when the
  book’s describes something the image does not show, as for
  `fig-infer-workflow-ci`, whose alt text names a `get_ci` step that is
  not in the picture.
- **`almonds_sample_100` holds 95 different almonds, not 100.** Five IDs
  appear twice, so it was drawn with replacement. `confidence-intervals`
  has students find this.
- **A book figure’s file may shorten the book’s label** (guide §7, *The
  book’s figures*), when the full label would take a package path over
  100 bytes: `fig-causal-graph.png` for
  `fig-moderndive-figure-causal-graph`. It keeps the `fig-` prefix that
  `inst/COPYRIGHTS` covers.
