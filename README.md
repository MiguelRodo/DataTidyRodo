# DataTidyRodo

Use one R package to load the datasets from Miguel Rodo’s multivariate statistics and regression courses. Each dataset keeps its original object name, column names and attributes.

## Install

```r
# Run install.packages("remotes") first if needed.
remotes::install_github("MiguelRodo/DataTidyRodo")
```

## Load a dataset

```r
data("data_tidy_turtle", package = "DataTidyRodo")
head(data_tidy_turtle)
help("data_tidy_turtle", package = "DataTidyRodo")
```

You can also use `DataTidyRodo::data_tidy_turtle` directly. If you have an existing course script, replace its old package name with `DataTidyRodo` in the `data()` call.

## Browse the collection

Run `data(package = "DataTidyRodo")` for a list of objects. Each help page describes what a row represents, how to interpret the columns and where the data came from. The [catalogue](inst/datasets.csv) records the source commit and SHA-256 digest for each file.

| Topic | Objects |
| --- | --- |
| Multivariate measurements | `data_tidy_chicken_bone`, `data_tidy_paper`, `data_tidy_turtle` |
| Housing and profitability | `data_tidy_house_price`, `corr_mat_profit` |
| Agriculture | `data_tidy_mali`, `data_tidy_yield`, `data_tidy_biomass`, `data_tidy_tobacco` |
| Air quality and household energy | `data_tidy_air`, `data_tidy_air_quality`, `data_tidy_energy_use` |
| Advertising and sales | `data_tidy_ad` |

## Sources and reuse

The original teaching files come from [DataTidy23RodoHonsMult (2024)](https://github.com/MiguelRodo/DataTidy23RodoHonsMult/tree/2024), [DataTidy23RodoSTA2005S](https://github.com/MiguelRodo/DataTidy23RodoSTA2005S) and [DataTidyRodoSTA2005S](https://github.com/MiguelRodo/DataTidyRodoSTA2005S). See [LICENSE](LICENSE) for terms by source.
