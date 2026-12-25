#' Combine the results of several Branches
#'
#' Clades (_Branches_) whose genomes were aligned separately have one table of
#' results each.  This function concatenates these tables to analyse the
#' Branches together, and records the origin of each row in a new `Branch`
#' column.
#'
#' For example, to combine files saved by the pipeline
#' <https://github.com/oist/plessy_nf_GenomicBreaks/>, pass the output of
#' `lapply(c(Primates = "path/to/formatStats.rds", ...), readRDS)`.
#'
#' Columns are matched by name, and filled with `NA` in the Branches that do
#' not have them, because the statistics computed by the pipeline depend on its
#' version.
#'
#' Each tree has its own node IDs.  Therefore, run [`recordAncestor()`] and
#' [`recordClades()`] on each table before combining them.  The name of the
#' Branch is then added to the IDs in the `MRCA` column, so that functions such
#' as [`MRCA_2D_plot()`] do not mix the nodes of different trees.
#'
#' There are no comparisons between genomes of different Branches, so a tree
#' can not be computed from a combined table.
#'
#' @param branches A named list of results data frames produced by
#'        [`formatStats()`].  The names are the names of the Branches.
#'
#' @returns A results data frame with the rows of all the tables and a `Branch`
#' column.  It is an error if a pair of genomes is present in several tables,
#' as it would be counted several times.
#'
#' @family Data load functions
#'
#' @author Claude Opus 5.6 (Anthropic)
#'
#' @importFrom dplyr bind_rows
#' @export
#'
#' @examples
#' # Two genera, as if they had been aligned separately.
#' results <- combineBranches(list(
#'   Halobacterium = subset(Halo_DF, focalClade == "Halobacterium"),
#'   Haloferax     = subset(Halo_DF, focalClade == "Haloferax")))
#' table(results$Branch, results$MRCA)
#' MRCA_2D_plot(results)

combineBranches <- function(branches) {
  if (is.null(names(branches)) || ! all(nzchar(names(branches))) || anyDuplicated(names(branches)))
    stop("Each table must have a unique name, which is the name of its Branch.")

  results        <- bind_rows(branches)
  results$Branch <- rep(names(branches), vapply(branches, nrow, integer(1)))

  pairs      <- paste(results$species1, results$species2, sep = "___")
  duplicates <- pairs[duplicated(pairs)]
  if (length(duplicates))
    stop(length(duplicates), " pairs are in several Branches, for example ", duplicates[1], " in ",
         paste(results$Branch[pairs == duplicates[1]], collapse = " and "), ".")

  # Like in recordAncestor(), zero means that the pair is not in the tree.
  if ("MRCA" %in% names(results))
    results$MRCA <- ifelse(is.na(results$MRCA) | results$MRCA == 0, 0, paste(results$Branch, results$MRCA))

  results
}
