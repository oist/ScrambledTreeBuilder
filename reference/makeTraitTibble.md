# Add species traits to a tree

Copy values that belong to each species, such as chromosome numbers,
from a taxon table to the tips of a tree, to plot them with the `trait`
option of
[`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md).

## Usage

``` r
makeTraitTibble(tree, traits, columns = NULL, colname = "trait")
```

## Arguments

- tree:

  A
  [`stbTree`](https://oist.github.io/ScrambledTreeBuilder/reference/stbTree.md)
  object.

- traits:

  Either a taxon table (a data frame with one row per species and the
  tip labels as row names), or a named vector of values whose names are
  the tip labels.

- columns:

  When `traits` is a data frame, the names of the columns to add. By
  default, all of them.

- colname:

  When `traits` is a vector, the name of the new column.

## Value

The `tree` with new columns named after the traits, containing their
values on the tips and `NA` on the internal nodes. Existing columns with
the same names are replaced.

## Details

Species are matched by name, not by order. Species of the table that are
not in the tree are ignored, so that one taxon table can serve several
trees. Tips that are not in the table get `NA`, with a warning. Internal
nodes always get `NA`: see
[`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md)
to reconstruct their values.

## See also

[`makeValueTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeValueTibble.md)
to add values of pairs of species on the internal nodes.

Other Functions for trees:
[`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md),
[`childSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/childSpecies.md),
[`extractValues()`](https://oist.github.io/ScrambledTreeBuilder/reference/extractValues.md),
[`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md),
[`salvageSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/salvageSpecies.md),
[`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md),
[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md)

## Author

Claude Opus 5.5 (Anthropic)

## Examples

``` r
Halo_Taxons
#>                         Toy_trait
#> Halobacterium_litoreum          4
#> Halobacterium_noricense         3
#> Halobacterium_salinarum         3
#> Haloferax_mediterranei          2
#> Haloferax_volcanii              2
#> Salarchaeum_japonicum           5
tree <- makeTraitTibble(Halo_Tree, Halo_Taxons)
visualizeTree(tree, value = NULL, trait = "Toy_trait")


# A single trait from a named vector.
toy <- c(Haloferax_mediterranei = "x", Haloferax_volcanii = "y")
makeTraitTibble(subTree(Halo_Tree, Halo_FocalClades$Haloferax), toy, colname = "Toy_label")
#> # A tbl_tree abstraction: 3 × 12
#> # which can be converted to treedata or phylo 
#> # via as.treedata or as.phylo
#>   parent  node branch.length label     group Percent_difference Scrambling_index
#>    <int> <int>         <dbl> <chr>     <fct>              <dbl>            <dbl>
#> 1      3     1          9.85 Halofera… 1                   NA             NA    
#> 2      3     2          9.85 Halofera… 1                   NA             NA    
#> 3      3     3          5.79 NA        1                   19.8            0.683
#> # ℹ 5 more variables: node.orig <int>, isTip <lgl>, y <dbl>, bootstrap <dbl>,
#> #   Toy_label <chr>
```
