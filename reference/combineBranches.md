# Combine the results of several Branches

Clades (*Branches*) whose genomes were aligned separately have one table
of results each. This function concatenates these tables to analyse the
Branches together, and records the origin of each row in a new `Branch`
column.

## Usage

``` r
combineBranches(branches)
```

## Arguments

- branches:

  A named list of results data frames produced by
  [`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md).
  The names are the names of the Branches.

## Value

A results data frame with the rows of all the tables and a `Branch`
column. It is an error if a pair of genomes is present in several
tables, as it would be counted several times.

## Details

For example, to combine files saved by the pipeline
<https://github.com/oist/plessy_nf_GenomicBreaks/>, pass the output of
`lapply(c(Primates = "path/to/formatStats.rds", ...), readRDS)`.

Columns are matched by name, and filled with `NA` in the Branches that
do not have them, because the statistics computed by the pipeline depend
on its version.

Each tree has its own node IDs. Therefore, run
[`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md)
and
[`recordClades()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordClades.md)
on each table before combining them. The name of the Branch is then
added to the IDs in the `MRCA` column, so that functions such as
[`MRCA_2D_plot()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md)
do not mix the nodes of different trees.

There are no comparisons between genomes of different Branches, so a
tree can not be computed from a combined table.

## See also

Other Data load functions:
[`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md),
[`resultFiles()`](https://oist.github.io/ScrambledTreeBuilder/reference/resultFiles.md)

## Author

Claude Opus 5.6 (Anthropic)

## Examples

``` r
# Two genera, as if they had been aligned separately.
results <- combineBranches(list(
  Halobacterium = subset(Halo_DF, focalClade == "Halobacterium"),
  Haloferax     = subset(Halo_DF, focalClade == "Haloferax")))
table(results$Branch, results$MRCA)
#>                
#>                 Halobacterium 10 Halobacterium 11 Haloferax 8
#>   Halobacterium                4                2           0
#>   Haloferax                    0                0           2
MRCA_2D_plot(results)
```
