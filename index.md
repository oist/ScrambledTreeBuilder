# ScrambledTreeBuilder

Produce, plot and use phylogenetic trees to study genome scrambling.

## Installation

Install *ScrambledTreeBuilder* from
[GitHub](https://github.com/oist/ScrambledTreeBuilder/) with:

``` R
# install.packages(c("remotes", "BiocManager"))
remotes::install_github("oist/ScrambledTreeBuilder", repos=BiocManager::repositories())
```

To install a given
[release](https://oist.github.io/ScrambledTreeBuilder/NEWS.md), add its
number, for example `"oist/ScrambledTreeBuilder@2.0.0"`.

## Usage

The input of *ScrambledTreeBuilder* is YAML files produced by the
[oist/plessy_nf_GenomicBreaks](https://github.com/oist/plessy_nf_GenomicBreaks)
pipeline from all-versus-all pairwise genome alignments computed with
the [nf-core/pairgenomealign](https://nf-co.re/pairgenomealign)
pipeline. This package includes a few YAML files in its example data,
and example objects derived from these files to compute and plot trees.
Here is an example of tree produced by *ScrambledTreeBuilder*. See the
[Get
started](https://oist.github.io/ScrambledTreeBuilder/articles/ScrambledTreeBuilder.md)
vignette for details.

``` r

library(ScrambledTreeBuilder)
#> Loading required package: S7
visualizeTree(Halo_Tree, "Scrambling_index") +
  Halo_FocalClades +
  ggplot2::ggtitle(paste("Tree built with Percent difference and labelled with Scrambling index")) + 
  viridis::scale_color_viridis(name = "Scrambling index")
```

![](reference/figures/README-SingleValueTree-1.png)
