
# Simulation
S0 <- 3750
K <- 5000
r <- 0.03
sigma <- 0.18
maturity <- 2
M <- 60
N <- 12000
dt <- maturity/M
set.seed(22)

# Standard normal shocks and their antithetics
Z <- matrix(rnorm((N/2)*M), nrow=N/2, ncol=M)
Z <- rbind(Z, -Z)

# Risk-neutral DAX paths
S <- matrix(0, nrow=N, ncol=M+1)
S[, 1] <- S0
for(j in 1:M){
  S[, j+1] <- S[, j] * exp((r-0.5*sigma^2)*dt + sigma*sqrt(dt)*Z[, j])
}

S1 <- S[, M/2+1]
ST <- S[, M+1]
n_pairs <- N/2

# Call
payoff <- pmax(ST-K, 0)
call_price <- exp(-r*maturity)*mean(payoff)

pair_values <- exp(-r*maturity)*(payoff[1:n_pairs]+payoff[(n_pairs+1):N])/2
se <- sd(pair_values)/sqrt(n_pairs)
conf_int <- call_price + qnorm(c(0.025, 0.975))*se

d1 <- (log(S0/K)+(r+0.5*sigma^2)*maturity)/(sigma*sqrt(maturity))
d2 <- d1-sigma*sqrt(maturity)
bs_price <- S0*pnorm(d1)-K*exp(-r*maturity)*pnorm(d2)

# Variance
path_max <- apply(S, 1, max)
path_min <- apply(S, 1, min)
redemption <- (path_max-path_min)/100

coupon <- 3
coupon_pv <- coupon*exp(-r) + coupon*exp(-r*maturity)
redemption_pv <- exp(-r*maturity)*mean(redemption)
certificate_price <- coupon_pv+redemption_pv

cert_pair_values <- coupon_pv + exp(-r*maturity)*(redemption[1:n_pairs]+redemption[(n_pairs+1):N])/2
cert_se <- sd(cert_pair_values)/sqrt(n_pairs)
cert_ci <- certificate_price + qnorm(c(0.025, 0.975))*cert_se

# Tunnel
lower <- 4000
upper <- 4500
tunnel_coupon1 <- 10*(S1 >= lower & S1 <= upper)
tunnel_coupon2 <- 10*(ST >= lower & ST <= upper)

tunnel_coupon_pv <- exp(-r)*mean(tunnel_coupon1) + exp(-r*maturity)*mean(tunnel_coupon2)
tunnel_redemption_pv <- 100*exp(-r*maturity)
tunnel_price <- tunnel_coupon_pv+tunnel_redemption_pv

tunnel_values <- exp(-r)*tunnel_coupon1 + exp(-r*maturity)*(tunnel_coupon2+100)
tunnel_pairs <- (tunnel_values[1:n_pairs]+tunnel_values[(n_pairs+1):N])/2
tunnel_se <- sd(tunnel_pairs)/sqrt(n_pairs)
tunnel_ci <- tunnel_price + qnorm(c(0.025, 0.975))*tunnel_se

# Knockout
barrier <- 2800
knockout_coupon1 <- 10*(S1 > 4000)
knockout_coupon2 <- 10*(ST > 4000)
knockout_redemption <- 100*(S1 >= barrier & ST >= barrier)

knockout_coupon_pv <- exp(-r)*mean(knockout_coupon1) + exp(-r*maturity)*mean(knockout_coupon2)
knockout_redemption_pv <- exp(-r*maturity)*mean(knockout_redemption)
knockout_price <- knockout_coupon_pv+knockout_redemption_pv

knockout_values <- exp(-r)*knockout_coupon1 + exp(-r*maturity)*(knockout_coupon2+knockout_redemption)
knockout_pairs <- (knockout_values[1:n_pairs]+knockout_values[(n_pairs+1):N])/2
knockout_se <- sd(knockout_pairs)/sqrt(n_pairs)
knockout_ci <- knockout_price + qnorm(c(0.025, 0.975))*knockout_se

# Asian
path_average <- rowMeans(S)
asian_redemption <- (path_max-path_average)/10

asian_coupon <- 6
asian_coupon_pv <- asian_coupon*exp(-r) + asian_coupon*exp(-r*maturity)
asian_redemption_pv <- exp(-r*maturity)*mean(asian_redemption)
asian_price <- asian_coupon_pv+asian_redemption_pv

asian_pairs <- asian_coupon_pv + exp(-r*maturity)*(asian_redemption[1:n_pairs]+asian_redemption[(n_pairs+1):N])/2
asian_se <- sd(asian_pairs)/sqrt(n_pairs)
asian_ci <- asian_price + qnorm(c(0.025, 0.975))*asian_se

# Results code
results <- data.frame(
  Call=c(call_price, se, conf_int[1], conf_int[2], bs_price, call_price-bs_price, NA, NA),
  Variance=c(certificate_price, cert_se, cert_ci[1], cert_ci[2], NA, NA, coupon_pv, redemption_pv),
  Tunnel=c(tunnel_price, tunnel_se, tunnel_ci[1], tunnel_ci[2], NA, NA, tunnel_coupon_pv, tunnel_redemption_pv),
  Knockout=c(knockout_price, knockout_se, knockout_ci[1], knockout_ci[2], NA, NA, knockout_coupon_pv, knockout_redemption_pv),
  Asian=c(asian_price, asian_se, asian_ci[1], asian_ci[2], NA, NA, asian_coupon_pv, asian_redemption_pv),
  row.names=c("Monte Carlo price", "Standard error", "95% CI lower", "95% CI upper",
              "Black-Scholes price", "MC - Black-Scholes", "PV of coupons", "PV of redemption")
)
print(round(results, 4))

# Paths chart
times <- seq(0, maturity, length.out=M+1)
matplot(times, t(S[1:500, ]), type="l", lty=1, col=adjustcolor("steelblue", alpha.f=0.2),
        xlab="Time (years)", ylab="DAX value", main="Simulated DAX paths (500 Displayed)")
abline(h=K, col="red", lty=2)
legend("topleft", legend="Call strike (5,000)", col="red", lty=2, bty="n")
