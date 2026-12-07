# Introduction to R

An interactive Shiny app introducing the basics of R: packages, variables, arrays, data frames, factors and plotting. It runs entirely in the web browser (via [Shinylive](https://posit-dev.github.io/r-shinylive/)), so there is nothing to install to use it. R itself runs in the page, so students can edit and run real R code as they go.

**Launch the app:** https://gtatters.github.io/IntroductionToR/

## What it covers

The app is organised into ten numbered tabs:

1. **Packages** – R as a calculator, what functions and arguments are, and loading a package with `library()`
2. **Variables** – numbers and strings, assigning with `<-`, and what R keeps in memory
3. **Arrays** – combining values with `c()`, checking type with `class()`, `length()` and `seq()`
4. **Data Frames** – building a data frame, renaming columns with `names()`, and `str()`
5. **Columns & Cells** – picking out columns with `$` and cells with `[row, column]`
6. **Calculations** – `log()`, `exp()`, powers and `mean()`
7. **Factors** – turning strings into factors, ordering levels, `relevel()` and ordered factors
8. **Comments & NA** – commenting code with `#`, and missing data
9. **Plotting** – base R scatterplots with `plot()`, and changing colours, point types and axis labels
10. **Recap Quiz** – a short review of the whole tutorial

Each tab mixes short explanations with:

- **Code boxes** – edit the code and press **Run Code** to see the output, error message or plot. Many boxes have **Hint** and **Solution** buttons, and **Start Over** restores the original code. Each box starts fresh with the example data already loaded, so a mistake in one box can't affect another.
- **Recap questions** – multiple-choice or type-in questions with instant feedback. You can retry any question as often as you like, and nothing is recorded.

**Previous** and **Next** buttons at the bottom of each tab move through the tutorial in order. The tab numbers make it easy to direct students to a section in class.

## Running the app locally

If you already have R and the `shiny` package installed:

```r
shiny::runApp("path/to/IntroR")
```

Or open `app.R` in RStudio and click **Run App**.

## Repository contents

| File / folder | Purpose |
|---|---|
| `app.R` | The Shiny app (base R and `shiny` only, no other packages) |
| `docs/` | Shinylive export served by GitHub Pages |

## Rebuilding the web version

After editing `app.R`, regenerate the browser version with the working directory set to this folder:

```r
unlink("docs", recursive = TRUE)
shinylive::export(".", "docs")
```

To check it before pushing:

```r
httpuv::runStaticServer("docs", port = 8008)
```

Then commit and push. GitHub Pages serves the `docs/` folder from the `main` branch.

**Note for Safari:** keep quiz answer choices as plain text, and write each quiz card and code box out explicitly in the UI. An earlier version of a sister app built its quiz cards with `lapply()` and put HTML inside the answer choices; it loaded in Chrome but crashed in Safari.

## Editing questions and code boxes

- Quiz questions are stored in `quiz_bank` near the top of `app.R`, and code boxes in `exercises`.
- Tab names are set once in `tab_names`; the tabs and the Previous / Next buttons both read from it.
- The example data loaded into every code box are set in `make_workspace()`.

## Credits

Created by Glenn Tattersall, PhD, Department of Biological Sciences, Brock University.

Rebuilt as a standalone Shiny app from an earlier `learnr` tutorial. The `Orange` and `trees` data sets are built into R.
