# Compute ENR points (Excess Normalized Residuals over a LOESS trend)

Trait-agnostic residual standardization for any y vs x relationship. Fit
a LOESS mean trend ŷ(x), compute residuals r = y - ŷ, and standardize
them to unit-free, z-like scores ENRz. Positive ENRz = above-trend;
negative = below-trend.

## Usage

``` r
computeENR(
  tb,
  span = 0.7,
  family = "symmetric",
  degree = 1,
  use_weights = TRUE,
  std_mode = c("robust_global", "global_sd", "local_loess"),
  span_scale = 0.7
)
```

## Arguments

- tb:

  A data.frame/tibble with at least columns `x` and `y`.

- span:

  LOESS span for the mean trend (default 0.7).

- family:

  LOESS family; `"symmetric"` is robust to outliers (default).

- degree:

  Local polynomial degree for LOESS (1 = local lines).

- use_weights:

  If `TRUE`, use column `n` as LOESS weights when present.

- std_mode:

  One of `"robust_global"`, `"global_sd"`, or `"local_loess"`.

  - `robust_global`: global MAD\*1.4826 (robust σ)

  - `global_sd`: global standard deviation

  - `local_loess`: LOESS on `abs(resid)` to model local σ

- span_scale:

  LOESS span used only for the `local_loess` sigma fit.

## Value

`tb` with added columns:

- `y_hat`: LOESS fitted value at each `x`

- `resid`: raw residual `y - y_hat`

- `ENRz`: standardized residual (z-like score)

## Examples

``` r
# MRCA summaries along a linear trend; clade A is shifted above it.
tb <- data.frame(x = 1:40, y = 0.02 * (1:40) + rnorm(40, sd = 0.02), n = 2,
                 clade = rep(c("A", "B", "C", "D"), each = 10))
tb$y[3:6] <- tb$y[3:6] + 0.15
computeENR(tb) |> head()
#>   x          y n clade      y_hat        resid       ENRz
#> 1 1 0.02140070 2     A 0.01825485  0.003145844  0.1360398
#> 2 2 0.02721753 2     A 0.03853324 -0.011315705 -0.4893397
#> 3 3 0.20900070 2     A 0.05882847  0.150172230  6.4940928
#> 4 4 0.22497033 2     A 0.07911503  0.145855299  6.3074101
#> 5 5 0.25889594 2     A 0.09936740  0.159528547  6.8987002
#> 6 6 0.32510835 2     A 0.11961805  0.205490301  8.8862840
```
