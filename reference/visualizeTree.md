# Plot a phylogenetic tree and its node data

Plot a tree, label its internal nodes with values, and optionally color
its branches by a species trait such as the number of chromosomes.

## Usage

``` r
visualizeTree(
  tree,
  value = "node",
  valueround = 2,
  outerlabelsize = 0.25,
  innerlabelsize = 3,
  ynudge = 0,
  xnudge = 0,
  points = FALSE,
  trait = NULL,
  offset = 0.05,
  background = NULL,
  colors = NULL,
  axis = c("number", "percent", "none"),
  ...
)
```

## Arguments

- tree:

  A
  [`stbTree`](https://oist.github.io/ScrambledTreeBuilder/reference/stbTree.md)
  object.

- value:

  Values to label on internal nodes of the tree, or name of a column in
  the tree object. By default, the node IDs, without legend. `NULL`
  labels nothing.

- valueround:

  Number of decimals to round values.

- outerlabelsize:

  Size of label border.

- innerlabelsize:

  Overall size of label (or of points).

- xnudge, ynudge:

  Adjust horizontal or vertical position of labels (useful when plotting
  multiple labels).

- points:

  Mark the nodes with points colored by value instead of labels, for
  large trees.

- trait:

  Name of a column of the tree containing a species trait on its tips,
  to color the branches (see below). By default, no trait is shown.

- offset:

  Space between the tips and the column of trait values, as a fraction
  of the tree's width.

- background:

  The trait value drawn in grey, so that the other values stand out. By
  default, the most common one among the tips.

- colors:

  A vector of colors named after the trait values, to replace the
  default palette.

- axis:

  Draw an axis of pairwise distances: for each node, the distance
  between the species on each side of it, assuming the tree was built by
  [`makeTidyTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTidyTree.md)
  (UPGMA), so that the height of a node is half that distance.
  `"number"` (default) labels the distances as they are, `"percent"`
  multiplies them by 100 and adds a percent sign, for distances that are
  fractions, and `"none"` draws no axis. Unambiguous abbreviations are
  accepted. The axis has no title: add one with
  [`ggplot2::labs()`](https://ggplot2.tidyverse.org/reference/labs.html).

- ...:

  Options passed to
  [`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md)
  to choose the method of reconstruction of the `trait` (`method`,
  `model`, `threshold`).

## Value

A `ggtree` plot, to which focal clades can be added (see
[`focalClade()`](https://oist.github.io/ScrambledTreeBuilder/reference/focalClade.md)
and
[`cladeBars()`](https://oist.github.io/ScrambledTreeBuilder/reference/cladeBars.md)).

## Species traits

A trait is a value that belongs to each species, not to pairs of
species, for instance a chromosome number. Store it in a column of the
tree, with values on the tips (see
[`makeTraitTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTraitTibble.md));
values on the internal nodes are ignored. The values of the internal
nodes are reconstructed with
[`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md),
by parsimony unless another method is chosen with the `...` options.
Each branch takes the color of the node it leads to, and the tip values
are printed next to the species names. Branches leading to nodes whose
state is ambiguous are dashed and light grey. Values are treated as
discrete: the most common one is dark grey and each of the others has
its own color from the colorblind-friendly Okabe-Ito palette (or from a
larger palette when there are more than seven). Node values then have
their own color scale. To mark focal clades without color clashes, add
them as bars with
[`cladeBars()`](https://oist.github.io/ScrambledTreeBuilder/reference/cladeBars.md).

## See also

[`makeTraitTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTraitTibble.md),
[`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md)

Other Focal clade functions:
[`cladeBars()`](https://oist.github.io/ScrambledTreeBuilder/reference/cladeBars.md),
[`eog()`](https://oist.github.io/ScrambledTreeBuilder/reference/eog.md),
[`focalClade()`](https://oist.github.io/ScrambledTreeBuilder/reference/focalClade.md),
[`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md),
[`recordClades()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordClades.md),
[`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md),
[`subTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/subTree.md)

Other Plotting functions:
[`MRCA_2D_plot()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md),
[`cladeBars()`](https://oist.github.io/ScrambledTreeBuilder/reference/cladeBars.md),
[`ellipsePlot()`](https://oist.github.io/ScrambledTreeBuilder/reference/ellipsePlot.md),
[`plotSubsample()`](https://oist.github.io/ScrambledTreeBuilder/reference/plotSubsample.md),
[`treeHeatMap()`](https://oist.github.io/ScrambledTreeBuilder/reference/treeHeatMap.md)

## Author

Noa Brenner

Charles Plessy

## Examples

``` r
visualizeTree(Halo_Tree)

visualizeTree(Halo_Tree, value = Halo_Tree$Scrambling_index)

visualizeTree(Halo_Tree, "Scrambling_index") +  # same
  ggplot2::labs(title = "Scrambling index", x = "Pairwise percent difference")


# Color the branches by a species trait, stored on the tips.
tree <- makeTraitTibble(Halo_Tree, Halo_Taxons)
visualizeTree(tree, value = NULL, trait = "Toy_trait") + cladeBars(Halo_FocalClades)


# Node values have their own colour scale, which can be replaced.
visualizeTree(tree, "Scrambling_index", trait = "Toy_trait", points = TRUE) +
  ggplot2::scale_colour_viridis_c(name = "Scrambling index", option = "magma")

```
