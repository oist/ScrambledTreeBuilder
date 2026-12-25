# Add needed columns to be convenient

The `stbTree` S7 class is only a draft and lacks validation functions
that ensure that an object provides everything expected from such a
tree, in particular the `isTip` and `y` columns that can become invalid
upon subsetting.

## Usage

``` r
makeItConvenient(tree)
```

## Arguments

- tree:

  A
  [`stbTree`](https://oist.github.io/ScrambledTreeBuilder/reference/stbTree.md)
  object.

## Value

A
[`stbTree`](https://oist.github.io/ScrambledTreeBuilder/reference/stbTree.md)
object with valid `isTip` and `y` information.

## Details

This private function (re)computes `isTip` and `y`.
