# Monte Carlo Derivatives Pricing

[PDF report](report.pdf) | [R script](derivatives_pricing.R) | [R Markdown report](report.Rmd)

## Method

Value a European DAX call and four structured certificates under risk-neutral geometric Brownian motion. The certificates have range-based, conditional-coupon, barrier and Asian-style features.

The experiment uses 12,000 paths arranged as 6,000 independent antithetic pairs, 60 time steps, two-year maturity and 18% volatility. Standard errors use pair-average discounted values, respecting dependence within each pair.

## Reported prices

| Instrument | Monte Carlo price |
| --- | ---: |
| European call | 104.3601 |
| Variance certificate | 19.3535 |
| Tunnel certificate | 97.8749 |
| Knock-out certificate | 90.8567 |
| Asian variance certificate | 84.2832 |

The Black-Scholes call benchmark is 107.9973 and lies within the reported Monte Carlo 95% confidence interval. Full payoff terms, intervals and coupon/redemption decompositions are in the report.

[![Simulated DAX paths](preview.png)](report.pdf)

## Run

```sh
Rscript derivatives_pricing.R
```

Run from this folder. The analysis uses base R, prints a comparison table and draws 500 paths. The original seed and inputs are retained.

To regenerate the PDF, install `rmarkdown` and `knitr`, open `report.Rmd` in RStudio and Knit. PDF rendering requires LaTeX.

## Limitations

Confidence intervals describe sampling error, not model uncertainty or the effect of missing path extrema between observation dates. Coupon and barrier monitoring follows the assignment's stated observation dates, rather than a continuously monitored convention.
