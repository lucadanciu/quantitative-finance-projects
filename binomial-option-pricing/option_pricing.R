Stock0 <- 6400
vol_stock <- 0.12
Strike1 <- 8000
Strike2 <- 5400
M <- 4
N <- 40
risk_free <- 0.024

k <- exp(vol_stock*sqrt(M/N))
Bt <- exp(risk_free * (M/N))
q <- ((Bt - 1/k)/(k-1/k))

#European Call Option
q1 <- 1-q
stock_prices <- matrix(NA, nrow = N+1, ncol = N+1)
call_values <- matrix(NA, nrow = nrow(stock_prices), ncol = ncol(stock_prices))
colnames(stock_prices) <- paste0("t", 0:N)
rownames(stock_prices) <- paste0("d", 0:N)
dimnames(call_values) <- dimnames(stock_prices)

for(no_step in 0:N){
  for(no_down in 0:no_step){
    stock_prices[no_down + 1, no_step + 1] <- Stock0 * (k^(no_step - no_down)) * ((1/k)^no_down)
  }
}

for(no_down in 0:N){
  call_values[no_down + 1, N + 1] <- pmax(stock_prices[no_down + 1, N + 1] - Strike1, 0)
}

for(no_step in N:1){
  for(no_down in 1:no_step){
    call_values[no_down, no_step] <- (1/Bt)*(q * (call_values[no_down, no_step + 1]) + 
                                               q1 * call_values[no_down + 1, no_step + 1])
  }
}

#American Put Option
put_values <- matrix(NA, nrow = nrow(stock_prices), ncol = ncol(stock_prices))
dimnames(put_values) <- dimnames(stock_prices)

for(no_down in 0:N){
  put_values[no_down+1, N+1] <- pmax(Strike2 - stock_prices[no_down+1, N+1], 0)
}

for(no_step in N:1){
  for(no_down in 1:no_step){
    put_values[no_down, no_step] <- max((1/Bt)*(q * (put_values[no_down, no_step + 1]) + 
                                    q1 * put_values[no_down + 1, no_step + 1]), 
                                    max(Strike2 - stock_prices[no_down, no_step], 0))
    
  }
}


# Callable power option
power_exponent <- 3
repurchase_price <- 10000
call_year <- 1

step_length <- M / N
call_column <- ceiling(call_year / step_length) + 1

power_values <- matrix(
  NA_real_,
  nrow = nrow(stock_prices),
  ncol = ncol(stock_prices),
  dimnames = dimnames(stock_prices)
)

# Terminal payoffs
for (no_down in 0:N) {
  power_values[no_down + 1, N + 1] <-
    stock_prices[no_down + 1, N + 1]^power_exponent
}


# Backward valuation
for (no_step in N:1) {
  for (no_down in 1:no_step) {
    
    continuation_value <- (q * power_values[no_down, no_step + 1] +
                          q1 * power_values[no_down + 1, no_step + 1]) / Bt
    
    if (no_step == call_column) {
      power_values[no_down, no_step] <- min(repurchase_price, continuation_value)
    }
    else {
      power_values[no_down, no_step] <- continuation_value
    }
  }
}


# Print initial option values; calculations above are unchanged.
results <- c(European_Call = call_values[1, 1], American_Put = put_values[1, 1],
             Callable_Power = power_values[1, 1])
print(round(results, 4))
