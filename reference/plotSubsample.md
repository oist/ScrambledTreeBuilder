# Plot a subsample of species

Show which species and which most recent common ancestors (MRCAs) are
kept by
[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md),
how the MRCAs are spread over the bins of node values, and, optionally,
which pairs of an all-versus-all comparison are kept.

## Usage

``` r
plotSubsample(
  subsample,
  pairwise_data = NULL,
  x = "percent_difference_local",
  y = "index_avg_strandDiscord",
  panel = c("all", "tree", "bins", "pairs")
)
```

## Arguments

- subsample:

  A `SpeciesSubsample` object made by
  [`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md).

- pairwise_data:

  A data frame of pairwise results (one pair of genomes per row, from
  [`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md)),
  with `species1` and `species2` columns.

- x, y:

  Columns of `pairwise_data` to plot in the pairs panel.

- panel:

  `"all"` (default) to combine the panels with the *patchwork* package,
  or the name of one panel: `"tree"` (kept species in red and kept MRCAs
  in gold), `"bins"` (histograms of the node values of all and kept
  MRCAs) or `"pairs"` (kept pairs in color, discarded pairs in grey).

## Value

A `ggplot` object, or a `patchwork` object for `panel = "all"`.

## See also

[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md)

Other Plotting functions:
[`MRCA_2D_plot()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md),
[`cladeBars()`](https://oist.github.io/ScrambledTreeBuilder/reference/cladeBars.md),
[`ellipsePlot()`](https://oist.github.io/ScrambledTreeBuilder/reference/ellipsePlot.md),
[`treeHeatMap()`](https://oist.github.io/ScrambledTreeBuilder/reference/treeHeatMap.md),
[`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)

## Author

Claude Opus 5.5 (Anthropic)

## Examples

``` r
set.seed(1)
s <- subsampleSpecies(Halo_Tree, "Percent_difference", n = 4, clades = Halo_FocalClades)
plotSubsample(s, panel = "tree")

if (requireNamespace("patchwork", quietly = TRUE))
  plotSubsample(s, Halo_DF, x = "percent_difference_global")

```
