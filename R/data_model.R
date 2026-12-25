#' STB Data Model: Core Objects and Relationships
#'
#' @title Core Data Objects and Their Relationships
#'
#' @description
#' The data objects used in this package, in the order in which an analysis
#' creates them, and the functions that make and annotate them.
#'
#' @details
#' ## YAML files
#'
#' The input is one YAML file per alignment, named `<target>___<query>.yaml`
#' after the two genomes, and produced by the pipeline
#' <https://github.com/oist/plessy_nf_GenomicBreaks/>.  It contains numeric
#' statistics, such as the length of the alignment, the percent identity or
#' the strand randomisation index.  List the files with [`resultFiles()`].
#'
#' ## Results tables (`pairwise_data`)
#'
#' [`formatStats()`] reads the YAML files into a data frame with one row per
#' pair of genomes and one column per statistic.  The row names are the names
#' of the pairs, and the columns `species1` and `species2` are their _target_
#' and _query_ genomes.  In all-versus-all comparisons each pair is present
#' twice, with exchanged roles; [`averageResults()`] averages them.  Other
#' functions add columns:
#'
#' - [`recordAncestor()`] adds `MRCA`, the ID of the node of the most recent
#'   common ancestor of the pair in a tree (see below).
#' - [`recordClades()`] adds `focalClade` and `focalColor`.
#' - [`combineBranches()`] concatenates the tables of clades that were
#'   aligned separately, and adds `Branch`.
#'
#' ## Matrices (`pairwise_matrix`)
#'
#' [`makeMatrix()`] turns one statistic of a results table into a square
#' matrix, where rows are _target_ genomes and columns are _query_ genomes.
#'
#' ## Trees (`species_tree` or `tree`)
#'
#' [`makeTidyTree()`] clusters a symmetric matrix of distances into a tree, a
#' [`stbTree`] object, which is a table with one row per node.  The tips are
#' the species, and the internal nodes are their ancestors.
#'
#' - [`makeValueTibble()`] summarises a matrix on the internal nodes, by
#'   averaging the pairs that have the same most recent common ancestor.
#' - [`makeTraitTibble()`] copies the traits of the species to the tips.
#'
#' ## Focal clades
#'
#' [`focalClade()`] defines a clade of interest by the most recent common
#' ancestor of two species in a tree.  [`FocalCladeList()`] groups these
#' objects, to highlight the clades in the plots.
#'
#' @name STB_data_model
#' @md
"_PACKAGE"
