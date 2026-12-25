# Aggregate ENR scores by clade

Summarise point-level ENR statistics at the clade level using weighted
means (weights = `n` when available). Optionally require that
"ABOVE-TREND" clades also sit on the lower-divergence side (`x_mean` \<=
median `x_mean`).

## Usage

``` r
cladeENRtable(tb_points, z_cut = 1, require_low_x = TRUE)
```

## Arguments

- tb_points:

  A data.frame/tibble containing columns `x,y,resid,ENRz,clade` (and
  optionally `n`).

- z_cut:

  Threshold on standardized excess (`ENRz`) to tag categories (default
  1).

- require_low_x:

  If `TRUE`, "ABOVE-TREND" must also have `x_mean` \<= median `x_mean`.

## Value

A tibble with one row per clade: `clade`, `ENR` (mean raw residual),
`ENRz` (mean standardized), `x_mean`, `y_mean`, `n_nodes`, and
`ENR_label`.

## Examples

``` r
tb <- data.frame(x = 1:40, y = 0.02 * (1:40) + rnorm(40, sd = 0.02), n = 2,
                 clade = rep(c("A", "B", "C", "D"), each = 10))
tb$y[3:6] <- tb$y[3:6] + 0.15
computeENR(tb) |> cladeENRtable(z_cut = 1)
#> # A tibble: 4 × 7
#>   clade       ENR     ENRz x_mean y_mean n_nodes ENR_label  
#>   <chr>     <dbl>    <dbl>  <dbl>  <dbl>   <dbl> <chr>      
#> 1 A      0.0605    1.72       5.5  0.161      20 ABOVE-TREND
#> 2 D      0.00311   0.0881    35.5  0.713      20 TYPICAL    
#> 3 B      0.000300  0.00850   15.5  0.306      20 TYPICAL    
#> 4 C     -0.00122  -0.0345    25.5  0.508      20 TYPICAL    
```
