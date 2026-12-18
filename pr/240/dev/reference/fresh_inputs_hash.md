# Hash the package versions that built something

**\[experimental\]**

## Usage

``` r
fresh_inputs_hash(packages)
```

## Arguments

- packages:

  `list` Named by package; each element has `version`, `remote_sha`, and
  optionally `repository`, as from
  [`package_versions()`](https://gilead-public.github.io/gsm.core/dev/reference/package_versions.md).

## Value

`character(1)` A 64-character lowercase hex string.

## Details

The SHA-256 of one `"<package> <version> <remote_sha>"` line per package
(a missing SHA as `NA`), sorted by name in C-locale order and joined
with `"\n"`. If any package has a `repository` (e.g. `"CRAN"`), every
line gets a fourth `<repository>` column (a missing one as `NA`);
otherwise lines keep three columns. gsm.datasim records it as each test
data build's `inputs_hash`, and gsm.core uses it to find the build that
matches the installed packages.

## See also

Other refresh:
[`fresh_digest()`](https://gilead-public.github.io/gsm.core/dev/reference/fresh_digest.md),
[`fresh_fingerprint()`](https://gilead-public.github.io/gsm.core/dev/reference/fresh_fingerprint.md),
[`package_versions()`](https://gilead-public.github.io/gsm.core/dev/reference/package_versions.md),
[`read_snapshot()`](https://gilead-public.github.io/gsm.core/dev/reference/read_snapshot.md),
[`write_snapshot_json()`](https://gilead-public.github.io/gsm.core/dev/reference/write_snapshot_json.md)

## Examples

``` r
fresh_inputs_hash(package_versions("gsm.core"))
#> [1] "2b2c520e18835a01bfde728e2099e04d7f168644dd9fa6dfa6608ce8393d5864"
```
