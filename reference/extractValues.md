# Extract values from a matrix.

Extract values from a matrix.

## Usage

``` r
extractValues(node, your_tibble, pairwise_matrix, fun = mean)
```

## Arguments

- node:

  Node

- your_tibble:

  Tibble data developed from tree.

- pairwise_matrix:

  Matrix containing species data.

- fun:

  Calculates mean, median, etc. between node values to plot on the tree
  (default fun is mean)

## Value

Values to store in a variable (percent difference, scrambling index,
etc.)

## See also

Other Functions for trees:
[`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md),
[`childSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/childSpecies.md),
[`makeTraitTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTraitTibble.md),
[`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md),
[`salvageSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/salvageSpecies.md),
[`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md),
[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md)

## Examples

``` r
# Average percent difference between the two branches of node 7.
extractValues(7, Halo_Tree, Halo_PercentDiff)
```
