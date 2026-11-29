# Bayesian Statistics

Practical assignments in Bayesian statistics using R.

## Contents

| # | Topic | File |
|---|-------|------|
| 1 | MCMC in JAGS: estimating the mean of a normal distribution with known variance | [`01_mcmc_jags/MCMC_mod.R`](01_mcmc_jags/MCMC_mod.R) |

## 01. MCMC in JAGS

Bayesian estimation of the mean `mu` from 10 observations.

**Model**

- Likelihood: `y[i] ~ N(mu, sig2)`, variance is known, `sig2 = 1`
- Prior: `mu ~ t(0, 1, 1)`, i.e. a Cauchy distribution (weakly informative prior)

**Steps**

1. Specify the model in the JAGS language
2. Compile the model (`jags.model`)
3. Burn-in: 5000 iterations (`update`)
4. Sample from the posterior: 1000 iterations (`coda.samples`)
5. Analyze the results: trace plot, posterior density, `summary`

## Requirements

- [R](https://www.r-project.org/)
- [JAGS](https://mcmc-jags.sourceforge.io/), installed separately from R
- R packages `rjags` and `coda`:

```r
install.packages(c("rjags", "coda"))
```

## Usage

```r
source("01_mcmc_jags/MCMC_mod.R")
```

Or open the file in RStudio and run it block by block.
