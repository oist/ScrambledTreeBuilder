# Species to salvage when subsampling

Find the species whose position in the tree is the most at risk of being
wrong, so that they can be kept by
[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md):
in a subsample, a misplaced lineage that is missing can not be detected.

## Usage

``` r
salvageSpecies(tree, value, long = 5, support = 70, depth = NULL, keep = NULL)
```

## Arguments

- tree:

  A
  [`stbTree`](https://oist.github.io/ScrambledTreeBuilder/reference/stbTree.md)
  object, with a `branch.length` column and, to salvage the sides of
  weakly supported nodes, a `bootstrap` column (see the `n_bootstrap`
  option of
  [`makeTidyTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTidyTree.md)).

- value:

  Name of a column of the tree containing the values of the internal
  nodes, such as a pairwise distance, or a vector of these values. Used
  to measure the depth of nodes.

- long:

  Number of species to salvage for their long terminal branches.

- support:

  Bootstrap support below which a node is weakly supported, in the units
  of the `bootstrap` column. `NULL` to salvage only long branches.

- depth:

  Node value above which weakly supported nodes are considered. By
  default, half of the largest node value: shallow nodes, between
  closely related genomes, are often weakly supported without
  consequence.

- keep:

  Species already kept, which count as representatives of the sides of
  weakly supported nodes.

## Value

A data frame with one row per salvaged species, with columns `species`
and `reason`. Pass `c(keep, salvaged$species)` to the `keep` argument of
[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md).

## Details

Two kinds of species are salvaged:

- The species on the `long` longest terminal branches. Their closest
  relatives in the data set are far, so their placement rests on few
  shared changes and is prone to errors such as long-branch attraction.

- For each internal node deeper than `depth` whose bootstrap support is
  below `support`, at least one species on each side of the node, so
  that every lineage whose position is uncertain stays represented
  whatever the true topology is. Nodes are visited from the deepest one,
  and on each side the species with the longest terminal branch is
  chosen, unless a species of that side is already salvaged or in
  `keep`.

## See also

[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md)

Other Functions for trees:
[`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md),
[`childSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/childSpecies.md),
[`extractValues()`](https://oist.github.io/ScrambledTreeBuilder/reference/extractValues.md),
[`makeTraitTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTraitTibble.md),
[`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md),
[`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md),
[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md)

## Author

Claude Opus 5.5 (Anthropic)

## Examples

``` r
salvageSpecies(Halo_Tree, "Percent_difference", long = 2, support = NULL)
#>                   species                      reason
#> 1   Salarchaeum_japonicum long terminal branch (13.9)
#> 2 Halobacterium_salinarum long terminal branch (12.3)
```
