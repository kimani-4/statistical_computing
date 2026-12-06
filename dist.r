# Load required libraries
library(MASS)
library(fitdistrplus)

# 1. Define distribution parameters
mu <- 0
sd_val <- 1

# 2. Calculate probability values
x_val <- 1.96
pdf_value <- dnorm(x_val, mean = mu, sd = sd_val)
cdf_value <- pnorm(x_val, mean = mu, sd = sd_val)
cat("PDF at x =", x_val, ":", pdf_value, "\n")
cat("CDF at x =", x_val, ":", cdf_value, "\n")

# 3. Generate sample data and fit a distribution
set.seed(42)
data <- rnorm(1000, mean = mu, sd = sd_val)

# Fit parameters to the dataset
fit <- fitdist(data, "norm")
summary(fit)

# Histogram and fitted probability curve visualization
hist(data, probability = TRUE, breaks = 30, col = "lightblue", 
     main = "Fitted Probability Curve", xlab = "Value")
curve(dnorm(x, mean = fit$estimate["mean"], sd = fit$estimate["sd"]), 
      col = "red", lwd = 2, add = TRUE)