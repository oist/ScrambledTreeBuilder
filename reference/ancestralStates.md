# Reconstruct ancestral states of a species trait

Given a value for each species (tip) of a tree, such as its chromosome
number, infer the value of each internal node, either with Fitch
parsimony (the smallest number of changes along the branches) or by
maximum likelihood with
[`ape::ace()`](https://rdrr.io/pkg/ape/man/ace.html).

## Usage

``` r
ancestralStates(
  tree,
  values,
  column = NULL,
  method = c("parsimony", "ML"),
  model = "ER",
  threshold = 0.95
)
```

## Arguments

- tree:

  A
  [`stbTree`](https://oist.github.io/ScrambledTreeBuilder/reference/stbTree.md)
  object.

- values:

  Either a named vector of values whose names are the tip labels of the
  tree, or a taxon table (a data frame with one row per species and the
  tip labels as row names).

- column:

  When `values` is a data frame, the name of the column containing the
  values.

- method:

  `"parsimony"` (default) or `"ML"` (maximum likelihood).

- model:

  For `method = "ML"`, the model of state changes (see below).

- threshold:

  For `method = "ML"`, the probability above which the most likely state
  of a node is reported.

## Value

The `tree` with a new column, named after `column` or `"state"`,
containing the tip values and the reconstructed internal node values,
with `NA` for ambiguous nodes. With `method = "ML"`, a second column
with the `_prob` suffix contains the probability of the most likely
state of each node (1 for tips).

## Parsimony

The values are treated as discrete states: 12 is as different from 13 as
from 24. The first pass of the algorithm collects, from the tips to the
root, the set of states each node could have. The second pass, from the
root to the tips, narrows each node's set to the states it shares with
its parent, if any. Nodes left with more than one possible state are
ambiguous and get `NA`. Missing tip values are treated as unknown (any
state), with a warning. Branch lengths are ignored.

## Maximum likelihood

The values are fitted with a continuous-time Markov model of state
changes along the branches, whose lengths are taken as time. The `model`
argument is passed to
[`ape::ace()`](https://rdrr.io/pkg/ape/man/ace.html): `"ER"` (one rate
for all changes), `"SYM"`, `"ARD"`, or a custom matrix. In addition,
`"ordered"` allows only changes by one step between integer values,
which suits chromosome numbers changed by fusions and fissions; the
states then include all the integers between the smallest and the
largest value, even if no species has them.

Each internal node gets its most likely state if its marginal
probability is at least `threshold`, and `NA` otherwise. Every tip needs
a value. The results are only as good as the tree: distance trees are
not time-calibrated phylogenies.

## See also

[`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md),
which plots the reconstruction with `trait`.

Other Functions for trees:
[`childSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/childSpecies.md),
[`extractValues()`](https://oist.github.io/ScrambledTreeBuilder/reference/extractValues.md),
[`makeTraitTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTraitTibble.md),
[`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md),
[`salvageSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/salvageSpecies.md),
[`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md),
[`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md)

## Author

Claude Opus 5.5 (Anthropic)

## Examples

``` r
# Pretend chromosome numbers (the real ones are all 1).
chr <- c(Halobacterium_litoreum = 3, Halobacterium_noricense = 3,
         Halobacterium_salinarum = 3, Salarchaeum_japonicum  = 5,
         Haloferax_mediterranei  = 2, Haloferax_volcanii     = 2)
ancestralStates(Halo_Tree, chr)
#> # A tbl_tree abstraction: 11 × 9
#> # which can be converted to treedata or phylo 
#> # via as.treedata or as.phylo
#>    parent  node branch.length label               isTip     y Percent_difference
#>     <int> <int>         <dbl> <chr>               <lgl> <dbl>              <dbl>
#>  1     11     1         10.6  Halobacterium_lito… TRUE   5                  NA  
#>  2     11     2         10.6  Halobacterium_nori… TRUE   6                  NA  
#>  3     10     3         12.3  Halobacterium_sali… TRUE   4                  NA  
#>  4      8     4          9.85 Haloferax_mediterr… TRUE   1                  NA  
#>  5      8     5          9.85 Haloferax_volcanii  TRUE   2                  NA  
#>  6      9     6         13.9  Salarchaeum_japoni… TRUE   3                  NA  
#>  7      7     7         NA    NA                  FALSE  2.69               31.4
#>  8      7     8          5.79 NA                  FALSE  1.5                19.8
#>  9      7     9          1.75 NA                  FALSE  3.88               27.8
#> 10      9    10          1.57 NA                  FALSE  4.75               24.6
#> 11     10    11          1.70 NA                  FALSE  5.5                21.2
#> # ℹ 2 more variables: Scrambling_index <dbl>, state <dbl>

# With six species, maximum likelihood is uncertain everywhere.
ancestralStates(Halo_Tree, chr, method = "ML")
#> # A tbl_tree abstraction: 11 × 10
#> # which can be converted to treedata or phylo 
#> # via as.treedata or as.phylo
#>    parent  node branch.length label               isTip     y Percent_difference
#>     <int> <int>         <dbl> <chr>               <lgl> <dbl>              <dbl>
#>  1     11     1         10.6  Halobacterium_lito… TRUE   5                  NA  
#>  2     11     2         10.6  Halobacterium_nori… TRUE   6                  NA  
#>  3     10     3         12.3  Halobacterium_sali… TRUE   4                  NA  
#>  4      8     4          9.85 Haloferax_mediterr… TRUE   1                  NA  
#>  5      8     5          9.85 Haloferax_volcanii  TRUE   2                  NA  
#>  6      9     6         13.9  Salarchaeum_japoni… TRUE   3                  NA  
#>  7      7     7         NA    NA                  FALSE  2.69               31.4
#>  8      7     8          5.79 NA                  FALSE  1.5                19.8
#>  9      7     9          1.75 NA                  FALSE  3.88               27.8
#> 10      9    10          1.57 NA                  FALSE  4.75               24.6
#> 11     10    11          1.70 NA                  FALSE  5.5                21.2
#> # ℹ 3 more variables: Scrambling_index <dbl>, state <dbl>, state_prob <dbl>
```
