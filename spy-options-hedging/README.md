# SPY Options Hedging

[PDF report](report.pdf) | [Executed Python notebook](hedging_research.ipynb)

## Research question and method

How do rebalancing rules, trading costs, asymmetric funding rates and a second option affect discrete hedging of a short SPY call?

Compare daily, weekly, 5-share-band, 10-share-band, delta-gamma and unhedged methods on 11 overlapping cases using 2023 end-of-day quotes. Each case sells ten primary calls; reported dollar outcomes are normalised per primary contract. Band thresholds scale with that position size.

Daily midpoint-implied volatilities are fitted with SciPy's root finder, then used for delta and gamma. Options trade at bid/ask; stock trades incur an assumed charge. Cash earns a lending rate or pays that rate plus a borrowing spread. The selected hedge option remains fixed while its quantity is rebalanced in whole contracts.

## Findings

| Method | Mean net P&L per primary call | Standard deviation across cases |
| --- | ---: | ---: |
| Daily | $34.22 | $65.28 |
| Weekly | $13.18 | $200.60 |
| Band 5 | $47.84 | $73.76 |
| Band 10 | $69.94 | $87.26 |
| Delta-gamma | -$81.89 | $63.48 |
| Unhedged | -$251.92 | $1,046.63 |

Baseline: 1 basis point on SPY trades and a one-percentage-point annual borrowing spread, with option spreads included. The band results do not establish an optimal threshold; delta-gamma reduces targeted model exposure without improving mean net P&L in this sample.

[![SPY volatility smiles](preview.png)](report.pdf)

## View or rerun

The PDF and saved notebook outputs can be read immediately. Install `requirements.txt` in a Python environment, select it as the notebook kernel, and open `hedging_research.ipynb` in VS Code or Jupyter.

Re-execution expects:

```text
spy-options-hedging/
  hedging_research.ipynb
  treasury_2023.csv
  spy_2023/
    spy_eod_202301.txt
    ...
    spy_eod_202312.txt
```

Obtain the 2023 SPY end-of-day files from [OptionsDX](https://www.optionsdx.com/product/spy-option-chains/), extract the twelve monthly text files and place them in `spy_2023/`. Raw option quotes are not bundled. [Field definitions](https://www.optionsdx.com/option-chain-field-definitions/) describe the input columns.

The Treasury CSV preserves the one-month yield snapshot used in the analysis. Run the notebook from this project folder so relative paths resolve.

With Quarto installed, `quarto render` uses saved outputs to create HTML and PDF reports under `reports/`. To also rerun the analysis, use `quarto render hedging_research.ipynb --execute` after installing dependencies and providing quotes. PDF rendering uses Quarto's Typst format.

## Limitations

The 11 cases overlap and cover one year. Complete-history filtering can use later quote availability. European Black-Scholes pricing approximates American-style SPY calls; expiries are filtered around ex-dividend dates. Same-close execution, fractional SPY holdings, illustrative financing, and omitted margin, market impact and option commissions limit realism. Dollar P&L is not a return on invested capital.
