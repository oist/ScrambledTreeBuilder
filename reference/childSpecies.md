# Children species of an ancestor

Children species of an ancestor

## Usage

``` r
childSpecies(tree, node)
```

## Arguments

- tree:

  A
  [`stbTree`](https://oist.github.io/ScrambledTreeBuilder/reference/stbTree.md)
  object.

- node:

  An internal node in that tree.

## Value

A list of the label names on the left and right branch of the tree.

## See also

Other Functions for trees:
[`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md),
[`extractValues()`](https://oist.github.io/ScrambledTreeBuilder/reference/extractValues.md),
[`makeTraitTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTraitTibble.md),
[`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md),
[`salvageSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/salvageSpecies.md),
[`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md),
[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md)

## Author

Noa Brenner

Charles Plessy

## Examples

``` r
childSpecies(Halo_Tree, 7)
#> $left
#> [1] "Haloferax_mediterranei" "Haloferax_volcanii"    
#> 
#> $right
#> [1] "Halobacterium_litoreum"  "Halobacterium_noricense"
#> [3] "Halobacterium_salinarum" "Salarchaeum_japonicum"  
#> 
```
