# Multi-Asset ETF Momentum Strategy

[PDF report](report.pdf) | [R Markdown source with frozen input snapshot](report.Rmd)

## Research question and method

Can momentum selection, shorter-horizon trend information and constrained risk-aware sizing improve a long-only multi-asset allocation relative to simple alternatives?

- Forty ETFs: 39 non-cash instruments across equities, bonds, property and commodities, plus BIL; SPY is a separate benchmark.
- Twelve-month momentum for selection, with three- and six-month trends adjusting position sizes.
- Constrained quadratic programming and covariance shrinkage for allocation; unused capital stays in BIL.
- Chronological training, validation and later evaluation, with sensitivity to portfolio size and rebalancing frequency.
- Benchmarks: equal weighting, inverse-volatility weighting and SPY. Evaluation includes trading costs, drawdowns and expected shortfall.

## Findings

The validation-selected specification returned 1.36% annually in the later evaluation, below the simple comparators and BIL alone (2.78%). Average BIL exposure was 57.73%. Lower market participation reduced volatility but did not make the allocation superior.

Later-period outcomes were inspected during development, so this is a retrospective evaluation rather than an untouched out-of-sample test. Results are sensitive to parameters and the evaluation period.

## Reproduce

Open `report.Rmd` in RStudio. Install the required packages once:

```r
install.packages(c("quantmod", "PerformanceAnalytics", "quadprog", "knitr", "rmarkdown"))
```

PerformanceAnalytics 2.1.0 or later is required. The R Markdown file embeds the price snapshot used in the report; leave `download_data <- FALSE` to preserve those observations. No separate input file is needed.

Knit to PDF, or run from this folder:

```r
rmarkdown::render("report.Rmd")
```

PDF rendering requires LaTeX, for example TinyTeX. Setting `download_data` to `TRUE` requests fresh adjusted prices through quantmod; revisions and later provider behaviour can change results.

## Limitations

Current ETF selection introduces survivorship concerns; exposures overlap. Same-close execution is optimistic, and constant costs omit initial formation, taxes and market impact. The period contains limited market regimes and partial 2026 observations.
