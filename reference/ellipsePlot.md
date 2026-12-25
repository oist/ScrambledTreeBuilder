# Ellipse plots

Plot alignments statistics for pairs of genome, draw ellipses on plots
with the same most recent common ancestor, color points and ellipses by
focal clade.

## Usage

``` r
ellipsePlot(
  df,
  x = "percent_difference_local",
  y = "index_avg_strandDiscord",
  xlim = c(0, max(df[[x]])),
  ylim = c(0, max(df[[y]]))
)
```

## Arguments

- df:

  A data frame containing the `MRCA`, `focalClade` and `focalColor`
  information.

- x, y:

  the name of the pairwise statistics to summarise.

- xlim, ylim:

  Minimal and maximal X and Y values.

## See also

Other Plotting functions:
[`MRCA_2D_plot()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md),
[`cladeBars()`](https://oist.github.io/ScrambledTreeBuilder/reference/cladeBars.md),
[`plotSubsample()`](https://oist.github.io/ScrambledTreeBuilder/reference/plotSubsample.md),
[`treeHeatMap()`](https://oist.github.io/ScrambledTreeBuilder/reference/treeHeatMap.md),
[`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)

## Author

Charles Plessy

## Examples

``` r
ellipsePlot(Halo_DF |> averageResults())
```
