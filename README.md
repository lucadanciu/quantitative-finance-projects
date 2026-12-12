# Quantitative Finance Projects

**Luca-Marius Danciu** | R and Python

Four academic and independent projects on derivatives pricing, systematic portfolio construction and options hedging. Each folder contains a PDF report, the analysis source and a guide to methods, findings, limitations and reproduction.

## Explore the projects

| Project | Methods | Report | Source |
| --- | --- | --- | --- |
| [Binomial Tree Option Pricing](https://github.com/lucadanciu/quantitative-finance-projects/tree/main/binomial-option-pricing) | CRR trees, backward induction, American exercise and a callable power payoff | [PDF](binomial-option-pricing/report.pdf) | [R script](binomial-option-pricing/option_pricing.R) |
| [Monte Carlo Derivatives Pricing](https://github.com/lucadanciu/quantitative-finance-projects/tree/main/monte-carlo-derivatives-pricing) | Risk-neutral simulation, antithetic sampling, structured certificates and confidence intervals | [PDF](monte-carlo-derivatives-pricing/report.pdf) | [R script](monte-carlo-derivatives-pricing/derivatives_pricing.R) |
| [Multi-Asset ETF Momentum Strategy](https://github.com/lucadanciu/quantitative-finance-projects/tree/main/etf-momentum-strategy) | Momentum signals, constrained quadratic programming, covariance shrinkage and chronological backtesting | [PDF](etf-momentum-strategy/report.pdf) | [R Markdown](etf-momentum-strategy/report.Rmd) |
| [SPY Options Hedging](https://github.com/lucadanciu/quantitative-finance-projects/tree/main/spy-options-hedging) | Historical quotes, daily implied volatility, delta/gamma hedging, trading costs and asymmetric funding | [PDF](spy-options-hedging/report.pdf) | [Python notebook](spy-options-hedging/hedging_research.ipynb) |

## Selected figures

### Simulated DAX paths

[![Simulated DAX paths](monte-carlo-derivatives-pricing/preview.png)](monte-carlo-derivatives-pricing/report.pdf)

### SPY implied-volatility smiles

[![SPY volatility smiles](spy-options-hedging/preview.png)](spy-options-hedging/report.pdf)

## Research approach

The emphasis is on explicit assumptions, readable implementations, benchmark comparisons and interpretation of weak results as well as strong ones. The ETF strategy underperformed simple alternatives in the reported evaluation. Delta-gamma hedging reduced model gamma exposure in the SPY sample without improving average net P&L.

The first three projects originated in Quantitative Finance and Systematic Investing in R coursework at WU Vienna. The SPY study is an independent application of these ideas in Python.

## Read and reproduce

Start with a project's README or PDF. The PDFs show the code, results and explanations together. Open R Markdown sources in RStudio and the Python notebook in Jupyter or VS Code.

- **Binomial and Monte Carlo scripts:** base R; no market-data download.
- **ETF report:** embeds the frozen Yahoo Finance price snapshot used for its calculations. Required packages are listed in its folder.
- **SPY notebook:** includes saved results and a Treasury-rate snapshot. Re-execution requires the twelve monthly 2023 option-quote files described in its README; the raw quotes are not bundled.

Reports retain their original academic formatting. Assumptions and sample limitations are documented within each project.
