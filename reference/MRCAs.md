# Most recent common ancestors

Summarise statistics for MRCAs

## Usage

``` r
MRCAs(
  pairwise_data,
  clades = NULL,
  x = "percent_difference_local",
  y = "index_avg_strandDiscord",
  center = mean,
  dispersion = sd
)
```

## Arguments

- pairwise_data:

  A results data frame produced by
  [`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md),
  with MRCAs annotated with
  [`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md).

- clades:

  A
  [`FocalCladeList`](https://oist.github.io/ScrambledTreeBuilder/reference/FocalCladeList.md)
  object.

- x, y:

  the name of the pairwise statistics to summarise.

- center, dispersion:

  Functions to compute a representation of the central tendency and the
  dispersion of the values for each MRCA.

## Value

A tibble
([tibble::tbl_df](https://tibble.tidyverse.org/reference/tbl_df-class.html)),
the raw and aggregated information provided as one pair of `x` and `y`
coordinates per line.

This function is run directly by
[`MRCA_2D_plot`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md),
therefore it is not exported anymore.

## Author

Charles Plessy, Takahiro Fujita
