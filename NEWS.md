# ScrambledTreeBuilder 2.0.0

## Breaking changes

* Standardise function argument names: use `pairwise_data` for data frames,
  `pairwise_matrix` for matrices, and `species_tree` or `tree` for trees.  This
  renames arguments of `averageResults()`, `extractValues()`, `makeMatrix()`,
  `makeTidyTree()`, `makeValueTibble()`, `orderWithTree()`, `recordAncestor()`,
  `recordClades()`, `remove_outliers()`, `subMatrix()`, `thinByMin()`,
  `treeHeatMap()` and `visualizeTree()`.
* The S7 class of the trees is named `stbTree` instead of `ConvenientTblTree`
  (avoiding conflict with `ape::speciesTree`).
* `MRCA_2D_plot()` now takes a results table annotated with
  `recordAncestor()`, and runs `MRCAs()` internally, which is not exported
  anymore.  It plots the pairs and the error bars by default.
* `MRCA_2D_plot()` and `ellipsePlot()` take the names of the statistics to plot
  as `x` and `y`, instead of `dim1` and `dim2`.
* `visualizeTree()` draws an axis of the pairwise distances used to build
  the tree, as numbers (default) or percentages (`axis = "percent"`), or not
  (`axis = "none"`).
* `formatStats()` only accepts YAML files that contain nothing else than numeric
  values, and does not remove `_samplesheet` from the names of the pairs
  anymore (legacy files).

## New features

* New `combineBranches()` function to analyse together several clades
  (_Branches_) that were aligned separately.  It concatenates their results
  tables and adds a `Branch` column.  `MRCA_2D_plot()` colors the data by Branch
  when there are no focal clades.
* `MRCA_2D_plot()` adds hover information to make the plot ready for Plotly
  (interactive features contributed by Takahiro Fujita).
* New `computeENR()` and `cladeENRtable()` functions for detecting outlier
  clades.
* `visualizeTree()` can color the branches of a tree by a species trait
  stored on its tips, such as the chromosome number (`trait` option), and
  print the trait values next to the species names.  New
  `ancestralStates()` function that reconstructs ancestral values of a
  species trait by parsimony or by maximum likelihood (with `ape::ace()`,
  including an ordered model for chromosome numbers).
* `visualizeTree()` can mark nodes with points instead of labels
  (`points = TRUE`), and label nothing with `value = NULL`.
* New `makeTraitTibble()` function to copy species traits from a taxon
  table to the tips of a tree, and new `Halo_Taxons` example taxon table.
* New `subsampleSpecies()` function to choose a subset of species whose
  most recent common ancestors cover a pairwise distance evenly, with
  replicates from different clades, to reduce all-versus-all comparisons
  without losing time points.  The number of species can be fixed, or
  found from the number of replicates wanted per bin.  New
  `plotSubsample()` function to report the result, and new
  `salvageSpecies()` function to find the species to keep because their
  position in the tree is uncertain (long terminal branches, sides of weakly
  supported deep nodes).
* New `cladeBars()` function to mark focal clades with bars next to the tips
  of tree plots instead of boxes behind the branches.
* New `getDivergenceTime()` and `getTimeline()` functions to retrieve divergence
  times from [TimeTree](https://timetree.org/) (contributed by Priscila Biller).

## Bug fixes and other changes

* `formatStats()` is about 7 times faster on large datasets.  It stops when the
  YAML files do not all have the same fields.
* `averageResults()` works on tables without focal clades.
* `subTree()` now outputs trees with proper `isTip` and `y` columns.
* Fix `MRCAs()` so that it does not output averages values for species in the
  results table but not in the input tree.
* Fix again accidental discarding of YAML files with `gz` in their name.
* Use `linewidth` instead of the deprecated `label.size` in `visualizeTree()`
  (requires ggplot2 >= 3.5.0).
* Add `hover_text`, `type`, `size` and `alpha` columns to `oikData` `2025_07_17`
  so that it matches the plot data of `MRCA_2D_plot()`.

# ScrambledTreeBuilder 1.3.0

* Expand `recordClades()` to work on taxon tables (one genome per line).
* New `removeAssemblies()` function for on-the-fly filtering.

# ScrambledTreeBuilder 1.2.0

* Fix diagonal values in `Halo_PercentDiff`.
* Fix detection of YAML files.
* Make `formatStats()` robust to the presence of character values.
* Stop dropping zero-valued columns in `formatStats()`.
* New `residualBootstrapTree()` function.
* `makeMatrix()` now warns and returns `NULL` if a column is not found.
* `makeValueTibble()` returns the original tree if `NULL` is passed instead of
   a matrix.
* Added `treeHeatMap()` to visualise distance matrices with their values sorted
  like the branches of a phylogenetic tree, and optional focal clade
  highlighting.

# ScrambledTreeBuilder 1.1.0

* Add `oikData` `2025_02_25` that uses the experimental windowed scrambling
  index.

# ScrambledTreeBuilder 1.0.2

* Make `formatStats()` more robust when computing `percent_aligned`

# ScrambledTreeBuilder 1.0.1

* Fix error messages in `subMatrix()` and document that it also works with
  focal clades.

# ScrambledTreeBuilder 1.0.0

* First release with semantic versioning.

# ScrambledTreeBuilder 0.0.0.9001

* Versions used before June 2025.
