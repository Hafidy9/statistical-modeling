# Statistical Modeling & Regression

University of Washington — Q SCI 482 | December 2026

[Project summary (PDF)](https://hafidy9.github.io/Kelp_Regression_Modeling_Hafid_Yassin.pdf) · [Portfolio](https://hafidy9.github.io)

## Research question

How does simulated kelp biomass vary with water depth, and does the relationship differ by sea otter presence?

## Analysis

- Cleaned incomplete observations and set the reference group for otter presence.
- Fitted a multiple regression with a depth-by-otter interaction.
- Assessed normality and constant variance with diagnostic plots and statistical tests.
- Fitted log-scale models, compared AICc on the same response scale, and tested the interaction.
- Back-transformed fitted log predictions for interpretation.

## Results from the original coursework

| Model (log response) | AICc |
| --- | ---: |
| Depth × otters | 100.69 |
| Depth + otters | 142.47 |
| Depth only | 279.86 |
| Otters only | 224.07 |

The interaction model had the lowest AICc among these models. For 101 complete observations, the log-scale R² was 0.874, and the likelihood-ratio interaction test gave p < 0.001. At 10 m, back-transformed fitted values were approximately 0.34 and 3.01 kg/m² for otters absent and present, respectively. These are not bias-corrected arithmetic means or evidence of causality in a real ecosystem.

## Reproduction

`analysis.R` is a cleaned standalone version of the analysis code from the coursework with supplemental input validation. It expects an authorized CSV with columns `kelp_kg`, `depth_m` and `otters` (absent/present). Install R packages car, lmtest and MuMIn, then run `Rscript analysis.R path/to/kelp.csv`. The course dataset is not bundled. Without it, the script has not been rerun and the reported values come from original coursework outputs.

This is simulated-data academic work, not a field study.
