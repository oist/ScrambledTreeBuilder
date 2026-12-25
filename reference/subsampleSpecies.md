# Subsample species evenly along evolutionary time

Choose a subset of the species of a tree so that the most recent common
ancestors (MRCAs) that remain cover the range of a pairwise distance,
used as a proxy for evolutionary time, as evenly as possible, with
replicates from independent lineages at each time. This reduces the
number of pairs of an all-versus-all comparison without losing time
points.

## Usage

``` r
subsampleSpecies(
  tree,
  value,
  n = NULL,
  replicates = NULL,
  breaks = 10,
  clades = NULL,
  keep = NULL,
  swaps = 20000
)
```

## Arguments

- tree:

  A
  [`stbTree`](https://oist.github.io/ScrambledTreeBuilder/reference/stbTree.md)
  object.

- value:

  Name of a column of the tree containing the values of the internal
  nodes to bin, such as a pairwise distance projected with
  [`makeValueTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeValueTibble.md),
  or a vector of these values.

- n:

  Number of species to keep.

- replicates:

  Number of nodes wanted in each bin, to choose the number of species
  automatically. Give either `n` or `replicates`.

- breaks:

  Either the number of bins, of equal width from zero to the largest
  node value, or a vector of breaks covering the node values.

- clades:

  A
  [`FocalCladeList`](https://oist.github.io/ScrambledTreeBuilder/reference/FocalCladeList.md)
  used to prefer nodes from different clades in the same bin. Nodes
  outside the focal clades count as one clade.

- keep:

  Species that must be kept.

- swaps:

  Maximal number of swaps to evaluate after each addition of species.

## Value

A `SpeciesSubsample` object, with the properties `species` (the kept
species), `nodes` (their MRCAs), `report` (a data frame with the number
of nodes `available`, `target` and `kept` in each `bin`), and `tree`,
`value`, `valueName`, `breaks` and `clades` for
[`plotSubsample()`](https://oist.github.io/ScrambledTreeBuilder/reference/plotSubsample.md).

## Method

A subset of `n` species keeps exactly `n - 1` internal nodes of the
tree, and each species added to a subset adds exactly one node: the one
where it joins the species already kept. The node values (for instance
the average pairwise distance between the species on each side of the
node, see
[`makeValueTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeValueTibble.md))
are cut in bins, and each bin gets a target number of nodes: as equal as
possible, but not more than the number of nodes available in the bin,
and not less than the number of nodes that the species to `keep` already
impose.

The subset starts with one species on each side of the root (or with the
species to `keep`), so that the deepest node is kept. Species are then
added one by one, each time choosing the one whose new node falls in the
bin furthest below its target and, among these, in the focal clade least
represented in that bin, so that the replicates of a bin come from
independent lineages. Looking one step ahead, a species also scores for
the nodes that it brings within one species of being kept, so that
lineages without kept species can be entered. Finally, random swaps
between kept and discarded species are accepted when they reduce the
shortfall to the targets, or the number of nodes from the same clade in
the same bin.

The search is heuristic and uses random numbers: call
[`set.seed()`](https://rdrr.io/r/base/Random.html) for reproducible
results.

## Choosing the number of species

With `n`, the number of species is fixed and the `n - 1` nodes are
spread over the bins. With `replicates`, the target of each bin is that
number of nodes (or all the nodes of the bin if it has fewer), and the
number of species is increased one by one until every target is met, and
then the species that are not needed to meet the targets are removed.
This lets the shape of the tree decide how many species are needed: a
bin whose nodes are nested in each other costs more species than a bin
whose nodes are in separate lineages.

## See also

[`plotSubsample()`](https://oist.github.io/ScrambledTreeBuilder/reference/plotSubsample.md)
to plot the result,
[`thinByMin()`](https://oist.github.io/ScrambledTreeBuilder/reference/thinByMin.md)
to remove near-identical genomes beforehand.

Other Functions for trees:
[`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md),
[`childSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/childSpecies.md),
[`extractValues()`](https://oist.github.io/ScrambledTreeBuilder/reference/extractValues.md),
[`makeTraitTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTraitTibble.md),
[`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md),
[`salvageSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/salvageSpecies.md),
[`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md)

## Author

Claude Opus 5.5 (Anthropic)

## Examples

``` r
set.seed(1)
(s <- subsampleSpecies(Halo_Tree, "Percent_difference", n = 4, clades = Halo_FocalClades))
#> 4 of 6 species kept, with 3 MRCAs.  Nodes per bin of Percent_difference:
#>          bin available target kept
#>     [0,3.14]         0      0    0
#>  (3.14,6.29]         0      0    0
#>  (6.29,9.43]         0      0    0
#>  (9.43,12.6]         0      0    0
#>  (12.6,15.7]         0      0    0
#>  (15.7,18.9]         0      0    0
#>    (18.9,22]         2      1    1
#>    (22,25.2]         1      0    0
#>  (25.2,28.3]         1      1    1
#>  (28.3,31.4]         1      1    1
s@species
#> [1] "Haloferax_mediterranei"  "Salarchaeum_japonicum"  
#> [3] "Halobacterium_noricense" "Halobacterium_litoreum" 

# Let the tree decide how many species are needed for one node per bin.
subsampleSpecies(Halo_Tree, "Percent_difference", replicates = 1, breaks = 3)
#> 3 of 6 species kept, with 2 MRCAs.  Nodes per bin of Percent_difference:
#>        bin available target kept
#>   [0,10.5]         0      0    0
#>  (10.5,21]         1      1    1
#>  (21,31.4]         4      1    1
```
