# Focal clades as bars

Mark focal clades with colored vertical bars to the right of the tips of
a tree plot, instead of highlighting them with colored boxes behind the
branches. This avoids color clashes with plots whose branches are
colored, such as the ones of
[`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)
with a `trait`.

## Usage

``` r
cladeBars(clades, offset = 0.1, width = 0.02)
```

## Arguments

- clades:

  A
  [`FocalCladeList`](https://oist.github.io/ScrambledTreeBuilder/reference/FocalCladeList.md)
  or a single
  [`FocalClade`](https://oist.github.io/ScrambledTreeBuilder/reference/focalClade.md)
  object.

- offset:

  Space between the tips and the bars, as a fraction of the tree's
  width.

- width:

  Width of the bars, as a fraction of the tree's width.

## Value

An object to add with `+` to a tree plot made with
[`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md).
Clades whose genomes are not in the plotted tree are skipped.

## Details

The bars are drawn with the `fill` aesthetic, so their legend is
separate from the `colour` legend of the branches. Nested clades are
drawn in separate columns, the largest one closest to the tree.

## See also

Other Focal clade functions:
[`eog()`](https://oist.github.io/ScrambledTreeBuilder/reference/eog.md),
[`focalClade()`](https://oist.github.io/ScrambledTreeBuilder/reference/focalClade.md),
[`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md),
[`recordClades()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordClades.md),
[`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md),
[`subTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/subTree.md),
[`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)

Other Plotting functions:
[`MRCA_2D_plot()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md),
[`ellipsePlot()`](https://oist.github.io/ScrambledTreeBuilder/reference/ellipsePlot.md),
[`plotSubsample()`](https://oist.github.io/ScrambledTreeBuilder/reference/plotSubsample.md),
[`treeHeatMap()`](https://oist.github.io/ScrambledTreeBuilder/reference/treeHeatMap.md),
[`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)

## Author

Claude Opus 5.5 (Anthropic)

## Examples

``` r
visualizeTree(Halo_Tree) + cladeBars(Halo_FocalClades)

```
