# Binomial Tree Option Pricing

[PDF report](report.pdf) | [R script](option_pricing.R) | [R Markdown report](report.Rmd)

## Method

Price a European call, an American put and a callable power option using a 40-step Cox-Ross-Rubinstein tree. Risk-neutral probabilities and backward induction connect no-arbitrage valuation with exercise decisions.

Inputs: stock 6,400; maturity four years; volatility 12%; continuously compounded risk-free rate 2.4%. Call and put strikes are 8,000 and 5,400. The power option pays the cube of the terminal stock price, subject to the seller's repurchase right at year one for 10,000.

## Reported initial values

| Contract | Value |
| --- | ---: |
| European call | 303.4701 |
| American put | 102.4166 |
| Callable power option | 9,762.8571 |

## Run

From this folder:

```sh
Rscript option_pricing.R
```

The script uses base R. A console summary was appended to the original script without changing its calculations. The report also displays the valuation matrices.

To regenerate the report, install `rmarkdown` and `knitr`, open `report.Rmd` in RStudio and Knit to PDF. PDF rendering requires LaTeX.

## Assumptions and limitations

Constant volatility and interest rate, a finite time grid, no dividends and no transaction costs. These are model valuations rather than market-price calibrations. The seller's call right caps continuation value only at the specified repurchase date.
