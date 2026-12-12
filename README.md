# DataTidyRodo

[Browse the 25 datasets](https://miguelrodo.github.io/DataTidyRodo/) by topic, variable or name. Each page includes a table, a column guide, source notes and the R code to load the data.

The package contains the data. Installing it needs no access to the original course repositories. The 13 original objects from the regression and honours packages retain their names, values and attributes.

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
| Advertising and retail | `data_tidy_ad`, `data_tidy_baskets` |
| Sensors and water | `data_tidy_curved_sensor`, `data_tidy_water_samples` |
| Simulated developer and workplace data | `data_tidy_coding`, `data_tidy_perf`, `data_tidy_stress` |
| Simulated gene measurements | `data_tidy_malaria` |
| Pairwise measurements | `data_tidy_morse`, `data_tidy_sa_distance` |
| Food, wildlife and materials | `data_tidy_food`, `data_tidy_giraffe`, `data_tidy_cement` |

## Choosing a version

The collection keeps one copy of the profitability matrix and one full simulated malaria table. The latter includes the variables used in the smaller teaching files. Grocery baskets are stored as one row per product entry. The food table keeps the original nutrient and weight measurements and omits the derived copies and cluster labels.

The catalogue records the packaged file digest. For data from release archives, the commit identifies the associated course branch and the path identifies the archive member. Some source repositories are private.

## Sources and reuse

The original teaching files come from [DataTidy23RodoHonsMult (2024)](https://github.com/MiguelRodo/DataTidy23RodoHonsMult/tree/2024), [DataTidy23RodoSTA2005S](https://github.com/MiguelRodo/DataTidy23RodoSTA2005S) and [DataTidyRodoSTA2005S](https://github.com/MiguelRodo/DataTidyRodoSTA2005S). See [LICENSE](LICENSE) for terms by source.

## Maintaining the catalogue

For each new object, add a single `.rda` file in `data/`, an R help page in `man/`, a source record in `inst/datasets.csv` and a topic in `tools/topics.json`. The website publishes every row of each included dataset. Check consent, disclosure risk and reuse terms before adding research data.

Run `python3 tools/build.py` from the repository root with R installed. The site generator reads the data and help pages, checks the column guide against the fields, and writes static pages to `docs/`. Commit the regenerated pages with the package changes.
