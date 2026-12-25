# Record ancestor node ID of a pair

Given a tree and a results data frame, add a new `MRCA` column that
records the node ID of the most recent common ancestor in that tree for
each row.

## Usage

``` r
recordAncestor(pairwise_data, tree)
```

## Arguments

- pairwise_data:

  A results data frame created with the
  [`extractValues()`](https://oist.github.io/ScrambledTreeBuilder/reference/extractValues.md)
  function

- tree:

  A tree created with the
  [`makeTidyTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTidyTree.md)
  function.

## Value

The `pairwise_data` data frame with a new `MRCA` column.

## See also

Other Functions for trees:
[`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md),
[`childSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/childSpecies.md),
[`extractValues()`](https://oist.github.io/ScrambledTreeBuilder/reference/extractValues.md),
[`makeTraitTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTraitTibble.md),
[`salvageSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/salvageSpecies.md),
[`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md),
[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md)

Other Focal clade functions:
[`cladeBars()`](https://oist.github.io/ScrambledTreeBuilder/reference/cladeBars.md),
[`eog()`](https://oist.github.io/ScrambledTreeBuilder/reference/eog.md),
[`focalClade()`](https://oist.github.io/ScrambledTreeBuilder/reference/focalClade.md),
[`recordClades()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordClades.md),
[`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md),
[`subTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/subTree.md),
[`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)

## Author

Noa Brenner

Charles Plessy

## Examples

``` r
recordAncestor(Halo_DF, Halo_Tree)$MRCA
#>  [1] 11 10  7  7  9 11 10  7  7  9 10 10  7  7  9  7  7  7  8  7  7  7  7  8  7
#> [26]  9  9  9  7  7
```
