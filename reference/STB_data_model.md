# Core Data Objects and Their Relationships

The data objects used in this package, in the order in which an analysis
creates them, and the functions that make and annotate them.

## Details

STB Data Model: Core Objects and Relationships

### YAML files

The input is one YAML file per alignment, named
`<target>___<query>.yaml` after the two genomes, and produced by the
pipeline <https://github.com/oist/plessy_nf_GenomicBreaks/>. It contains
numeric statistics, such as the length of the alignment, the percent
identity or the strand randomisation index. List the files with
[`resultFiles()`](https://oist.github.io/ScrambledTreeBuilder/reference/resultFiles.md).

### Results tables (`pairwise_data`)

[`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md)
reads the YAML files into a data frame with one row per pair of genomes
and one column per statistic. The row names are the names of the pairs,
and the columns `species1` and `species2` are their *target* and *query*
genomes. In all-versus-all comparisons each pair is present twice, with
exchanged roles;
[`averageResults()`](https://oist.github.io/ScrambledTreeBuilder/reference/averageResults.md)
averages them. Other functions add columns:

- [`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md)
  adds `MRCA`, the ID of the node of the most recent common ancestor of
  the pair in a tree (see below).

- [`recordClades()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordClades.md)
  adds `focalClade` and `focalColor`.

- [`combineBranches()`](https://oist.github.io/ScrambledTreeBuilder/reference/combineBranches.md)
  concatenates the tables of clades that were aligned separately, and
  adds `Branch`.

### Matrices (`pairwise_matrix`)

[`makeMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeMatrix.md)
turns one statistic of a results table into a square matrix, where rows
are *target* genomes and columns are *query* genomes.

### Trees (`species_tree` or `tree`)

[`makeTidyTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTidyTree.md)
clusters a symmetric matrix of distances into a tree, a
[`stbTree`](https://oist.github.io/ScrambledTreeBuilder/reference/stbTree.md)
object, which is a table with one row per node. The tips are the
species, and the internal nodes are their ancestors.

- [`makeValueTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeValueTibble.md)
  summarises a matrix on the internal nodes, by averaging the pairs that
  have the same most recent common ancestor.

- [`makeTraitTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTraitTibble.md)
  copies the traits of the species to the tips.

### Focal clades

[`focalClade()`](https://oist.github.io/ScrambledTreeBuilder/reference/focalClade.md)
defines a clade of interest by the most recent common ancestor of two
species in a tree.
[`FocalCladeList()`](https://oist.github.io/ScrambledTreeBuilder/reference/FocalCladeList.md)
groups these objects, to highlight the clades in the plots.

## See also

Useful links:

- <https://github.com/oist/ScrambledTreeBuilder>

- <https://oist.github.io/ScrambledTreeBuilder/>

- Report bugs at <https://github.com/oist/ScrambledTreeBuilder/issues>

## Author

**Maintainer**: Noa Brenner <brennern@hawaii.edu> (affiliation: Okinawa
Institute of Science and Technology Graduate University)

Authors:

- Noa Brenner <brennern@hawaii.edu> (affiliation: Okinawa Institute of
  Science and Technology Graduate University)

- Charles Plessy <charles.plessy@oist.jp> (affiliation: Okinawa
  Institute of Science and Technology Graduate University)

- Anika Mittal <anika.mittal@oist.jp> (affiliation: Okinawa Institute of
  Science and Technology Graduate University)

- Priscila Biller <pribiller@gmail.com>

Other contributors:

- Takahiro Fujita <takahiro-fujita@suntory.co.jp> (affiliation: Suntory
  Global Innovation Center Limited) \[contributor\]
