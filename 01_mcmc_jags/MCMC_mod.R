# ============================================================
# Bayesian estimation of the mean mu of a normal distribution
# with known variance (sig2 = 1) using MCMC in JAGS
# ============================================================

library(rjags)  # R interface to JAGS
library(coda)   # analysis and diagnostics of MCMC samples


# ---------- 1. Model specification (JAGS language) ----------
mod_string <- "
model {

  # Likelihood: each observation y[i] is normal
  # with mean mu and variance sig2.
  # Note: in JAGS the second argument of dnorm is the precision (1 / variance)
  for (i in 1:n) {
    y[i] ~ dnorm(mu, 1 / sig2)
  }

  # Prior for mu: t-distribution centered at 0,
  # precision 1 and 1 degree of freedom, i.e. a Cauchy distribution
  mu ~ dt(0, 1, 1)

  # Known variance (a constant, not estimated)
  sig2 <- 1

}
"


# ---------- 2. Data and setup ----------
set.seed(50)  # seed for the R RNG (does not affect JAGS, see inits)

# Observations
y <- c(1.2, 1.4, -0.5, 0.3, 0.9,
       2.3, 1.0, 0.1, 1.3, 1.9)

n <- length(y)  # number of observations

data_jags <- list(y = y, n = n)  # data passed to JAGS
params <- c("mu")                # parameters to monitor

# Initial values for the chain.
# .RNG.name and .RNG.seed set the JAGS random number generator
# so that the results are reproducible
inits <- function() {
  list(mu = 0,
       .RNG.name = "base::Mersenne-Twister",
       .RNG.seed = 50)
}

# Compile the model and initialize the sampler
mod <- jags.model(textConnection(mod_string),
                  data = data_jags,
                  inits = inits)


# ---------- 3. Run the MCMC sampler ----------
# Burn-in: 5000 iterations that are discarded
# so the chain can reach its stationary distribution
update(mod, 5000)

# Main sample: 1000 iterations kept for analysis
mod_sim <- coda.samples(
  model = mod,
  variable.names = params,
  n.iter = 1000
)


# ---------- 4. Post-processing ----------
traceplot(mod_sim)  # trace of the chain (convergence check)
plot(mod_sim)       # trace + posterior density of mu

summary(mod_sim)    # posterior mean, SD, MCMC error and quantiles of mu
