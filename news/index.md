# Changelog

## ScrambledTreeBuilder 2.0.0

### Breaking changes

- Standardise function argument names: use `pairwise_data` for data
  frames, `pairwise_matrix` for matrices, and `species_tree` or `tree`
  for trees. This renames arguments of
  [`averageResults()`](https://oist.github.io/ScrambledTreeBuilder/reference/averageResults.md),
  [`extractValues()`](https://oist.github.io/ScrambledTreeBuilder/reference/extractValues.md),
  [`makeMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeMatrix.md),
  [`makeTidyTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTidyTree.md),
  [`makeValueTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeValueTibble.md),
  [`orderWithTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/orderWithTree.md),
  [`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md),
  [`recordClades()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordClades.md),
  [`remove_outliers()`](https://oist.github.io/ScrambledTreeBuilder/reference/remove_outliers.md),
  [`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md),
  [`thinByMin()`](https://oist.github.io/ScrambledTreeBuilder/reference/thinByMin.md),
  [`treeHeatMap()`](https://oist.github.io/ScrambledTreeBuilder/reference/treeHeatMap.md)
  and
  [`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md).
- The S7 class of the trees is named `stbTree` instead of
  `ConvenientTblTree` (avoiding conflict with
  [`ape::speciesTree`](https://rdrr.io/pkg/ape/man/speciesTree.html)).
- [`MRCA_2D_plot()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md)
  now takes a results table annotated with
  [`recordAncestor()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordAncestor.md),
  and runs
  [`MRCAs()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCAs.md)
  internally, which is not exported anymore. It plots the pairs and the
  error bars by default.
- [`MRCA_2D_plot()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md)
  and
  [`ellipsePlot()`](https://oist.github.io/ScrambledTreeBuilder/reference/ellipsePlot.md)
  take the names of the statistics to plot as `x` and `y`, instead of
  `dim1` and `dim2`.
- [`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)
  draws an axis of the pairwise distances used to build the tree, as
  numbers (default) or percentages (`axis = "percent"`), or not
  (`axis = "none"`).
- [`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md)
  only accepts YAML files that contain nothing else than numeric values,
  and does not remove `_samplesheet` from the names of the pairs anymore
  (legacy files).

### New features

- New
  [`combineBranches()`](https://oist.github.io/ScrambledTreeBuilder/reference/combineBranches.md)
  function to analyse together several clades (*Branches*) that were
  aligned separately. It concatenates their results tables and adds a
  `Branch` column.
  [`MRCA_2D_plot()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md)
  colors the data by Branch when there are no focal clades.
- [`MRCA_2D_plot()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md)
  adds hover information to make the plot ready for Plotly (interactive
  features contributed by Takahiro Fujita).
- New
  [`computeENR()`](https://oist.github.io/ScrambledTreeBuilder/reference/computeENR.md)
  and
  [`cladeENRtable()`](https://oist.github.io/ScrambledTreeBuilder/reference/cladeENRtable.md)
  functions for detecting outlier clades.
- [`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)
  can color the branches of a tree by a species trait stored on its
  tips, such as the chromosome number (`trait` option), and print the
  trait values next to the species names. New
  [`ancestralStates()`](https://oist.github.io/ScrambledTreeBuilder/reference/ancestralStates.md)
  function that reconstructs ancestral values of a species trait by
  parsimony or by maximum likelihood (with
  [`ape::ace()`](https://rdrr.io/pkg/ape/man/ace.html), including an
  ordered model for chromosome numbers).
- [`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)
  can mark nodes with points instead of labels (`points = TRUE`), and
  label nothing with `value = NULL`.
- New
  [`makeTraitTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeTraitTibble.md)
  function to copy species traits from a taxon table to the tips of a
  tree, and new `Halo_Taxons` example taxon table.
- New
  [`subsampleSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/subsampleSpecies.md)
  function to choose a subset of species whose most recent common
  ancestors cover a pairwise distance evenly, with replicates from
  different clades, to reduce all-versus-all comparisons without losing
  time points. The number of species can be fixed, or found from the
  number of replicates wanted per bin. New
  [`plotSubsample()`](https://oist.github.io/ScrambledTreeBuilder/reference/plotSubsample.md)
  function to report the result, and new
  [`salvageSpecies()`](https://oist.github.io/ScrambledTreeBuilder/reference/salvageSpecies.md)
  function to find the species to keep because their position in the
  tree is uncertain (long terminal branches, sides of weakly supported
  deep nodes).
- New
  [`cladeBars()`](https://oist.github.io/ScrambledTreeBuilder/reference/cladeBars.md)
  function to mark focal clades with bars next to the tips of tree plots
  instead of boxes behind the branches.
- New
  [`getDivergenceTime()`](https://oist.github.io/ScrambledTreeBuilder/reference/getDivergenceTime.md)
  and
  [`getTimeline()`](https://oist.github.io/ScrambledTreeBuilder/reference/getTimeline.md)
  functions to retrieve divergence times from
  [TimeTree](https://timetree.org/) (contributed by Priscila Biller).

### Bug fixes and other changes

- [`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md)
  is about 7 times faster on large datasets. It stops when the YAML
  files do not all have the same fields.
- [`averageResults()`](https://oist.github.io/ScrambledTreeBuilder/reference/averageResults.md)
  works on tables without focal clades.
- [`subTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/subTree.md)
  now outputs trees with proper `isTip` and `y` columns.
- Fix
  [`MRCAs()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCAs.md)
  so that it does not output averages values for species in the results
  table but not in the input tree.
- Fix again accidental discarding of YAML files with `gz` in their name.
- Use `linewidth` instead of the deprecated `label.size` in
  [`visualizeTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/visualizeTree.md)
  (requires ggplot2 \>= 3.5.0).
- Add `hover_text`, `type`, `size` and `alpha` columns to `oikData`
  `2025_07_17` so that it matches the plot data of
  [`MRCA_2D_plot()`](https://oist.github.io/ScrambledTreeBuilder/reference/MRCA_2D_plot.md).

## ScrambledTreeBuilder 1.3.0

- Expand
  [`recordClades()`](https://oist.github.io/ScrambledTreeBuilder/reference/recordClades.md)
  to work on taxon tables (one genome per line).
- New
  [`removeAssemblies()`](https://oist.github.io/ScrambledTreeBuilder/reference/removeAssemblies.md)
  function for on-the-fly filtering.

## ScrambledTreeBuilder 1.2.0

- Fix diagonal values in `Halo_PercentDiff`.
- Fix detection of YAML files.
- Make
  [`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md)
  robust to the presence of character values.
- Stop dropping zero-valued columns in
  [`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md).
- New
  [`residualBootstrapTree()`](https://oist.github.io/ScrambledTreeBuilder/reference/residualBootstrapTree.md)
  function.
- [`makeMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeMatrix.md)
  now warns and returns `NULL` if a column is not found.
- [`makeValueTibble()`](https://oist.github.io/ScrambledTreeBuilder/reference/makeValueTibble.md)
  returns the original tree if `NULL` is passed instead of a matrix.
- Added
  [`treeHeatMap()`](https://oist.github.io/ScrambledTreeBuilder/reference/treeHeatMap.md)
  to visualise distance matrices with their values sorted like the
  branches of a phylogenetic tree, and optional focal clade
  highlighting.

## ScrambledTreeBuilder 1.1.0

- Add `oikData` `2025_02_25` that uses the experimental windowed
  scrambling index.

## ScrambledTreeBuilder 1.0.2

- Make
  [`formatStats()`](https://oist.github.io/ScrambledTreeBuilder/reference/formatStats.md)
  more robust when computing `percent_aligned`

## ScrambledTreeBuilder 1.0.1

- Fix error messages in
  [`subMatrix()`](https://oist.github.io/ScrambledTreeBuilder/reference/subMatrix.md)
  and document that it also works with focal clades.

## ScrambledTreeBuilder 1.0.0

- First release with semantic versioning.

## ScrambledTreeBuilder 0.0.0.9001

- Versions used before June 2025.
