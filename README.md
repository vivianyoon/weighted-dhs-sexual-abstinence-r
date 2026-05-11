# Weighted DHS Survey Analysis and Visualization in R

## Project Overview

This project demonstrates weighted survey analysis and visualization in R using Myanmar Demographic and Health Survey (MDHS) 2015–2016 data.

The analysis focuses on sexual abstinence among Myanmar youths aged 15–24 years and reproduces a publication-oriented workflow using R.

## Objectives

- Import STATA `.DTA` data into R
- Apply DHS complex survey design using weights, PSU, and strata
- Estimate weighted prevalence of sexual abstinence
- Visualize weighted differences by education, wealth, media exposure, and tobacco use
- Conduct weighted multivariable logistic regression
- Export adjusted odds ratios and confidence intervals
- Create a forest plot of associated factors

## Data

The raw DHS dataset is not included in this repository because DHS datasets are subject to data use and redistribution restrictions.

Researchers can request access through The DHS Program.

## Software and R Packages

This analysis was conducted using RStudio and the following R packages:

- haven
- dplyr
- ggplot2
- survey
- broom

## Key Workflow

1. Import STATA dataset using `haven::read_dta()`
2. Define DHS survey design using:
   - sampling weight
   - primary sampling unit
   - strata
3. Recode outcome variable:
   - Abstinent
   - Had sex
4. Produce weighted descriptive visualizations
5. Conduct weighted multivariable logistic regression using `svyglm()`
6. Export regression results and figures

## Key Outputs

### Weighted prevalence of sexual abstinence

![Weighted prevalence](figures/Figure1_Weighted_Prevalence.png)

### Sexual abstinence by education level

![Education](figures/Figure2_Education_Abstinence.png)

### Sexual abstinence by wealth index

![Wealth](figures/Figure3_Wealth_Abstinence.png)

### Sexual abstinence by media exposure

![Media](figures/Figure4_Media_Abstinence.png)

### Sexual abstinence by tobacco use

![Tobacco](figures/Figure5_Tobacco_Abstinence.png)

### Adjusted odds ratio forest plot

![Forest plot](figures/Figure6_ForestPlot_Adjusted_OR.png)

## Related Publication

Hlaing YSY, Siewchaisakul P, Chautrakarn S. Sexual abstinence and associated factors among Myanmar youths: evidence from the Myanmar Demographic and Health Survey 2015–16. Frontiers in Reproductive Health.

## Author

Yoon Shwe Yee Hlaing
