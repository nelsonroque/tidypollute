# tidypollute <img src="man/figures/logo.png" align="right" width="120" alt="" />

<p class="lead">Air quality data in R.</p>

Download and combine EPA AirData files, look up monitoring sites, and summarize
pollution exposure by location and date. For personal monitors, the package
retrieves readings from the Atmotube Cloud API.

[Tutorials][articles] · [Function reference][reference] · [GitHub releases][releases]

## Install

Install the package from GitHub with `remotes`. Run the first line once if
you need to install `remotes`.

```r
install.packages("remotes")
remotes::install_github(
  "nelsonroque/tidypollute"
)
```

## Download daily ozone data

The EPA analyte code for ozone is `44201`. This example downloads the 2023
daily file and shows the date, state, and average concentration.

```r
library(tidypollute)

ozone <- get_epa_airdata(
  analyte = "44201",
  start_year = 2023,
  end_year = 2023,
  freq = "daily",
  output_dir = tempdir()
)

columns <- c(
  "date_local",
  "state_name",
  "arithmetic_mean"
)
head(ozone[columns])
```

Set `output_dir` to a project folder to keep the downloaded and extracted
files after the R session ends.

## Explore the tutorials

- [Download and visualize EPA AirData][epa-tutorial].
- [Link pollution measurements to participant exposure windows][exposure-tutorial].
- [Join air quality readings to Census tract data][census-tutorial].
- [Retrieve Atmotube Cloud readings with your API key][atmotube-tutorial].

## Contributing

[Open an issue][issues] to report a bug or suggest an improvement. Please
follow the [GitHub Community Code of Conduct][code-of-conduct].

Maintainers publish a release by pushing a tag that matches the version in
`DESCRIPTION`. The [release workflow][release-workflow] builds and checks the
source package with its vignettes.

## Acknowledgements

Development of `tidypollute` was supported by NIA grant P01-AG003949 and
[Dr. Nelson Roque][maintainer]’s Penn State start-up funds. Thank you to
[Dr. Charles B Hall][hall], [Dr. Dean Hosgood][hosgood], and Hailey Andrews
for reviewing the manuscript, to [Dr. Alexis Santos-Lozada][santos-lozada],
[Dr. Johnny Felt][felt], and Hailey Andrews for brainstorming function names,
and to Karishma Christmas for documentation support.

## Data resources

- [EPA AirData download catalog][airdata]
- [EPA AQS API documentation][aqs]
- [EPA daily air quality reports][daily]
- [AirNow AQI colors][aqi] and [air quality webcams][webcams]
- [Census reference files][census] and [Census geographic identifiers][geoids]

[articles]: https://nelsonroque.github.io/tidypollute/articles/
[reference]: https://nelsonroque.github.io/tidypollute/reference/
[releases]: https://github.com/nelsonroque/tidypollute/releases
[epa-tutorial]: https://nelsonroque.github.io/tidypollute/articles/v02-easy-request.html
[exposure-tutorial]: https://nelsonroque.github.io/tidypollute/articles/v03-link-health-outcomes.html
[census-tutorial]: https://nelsonroque.github.io/tidypollute/articles/v04-tidycensus.html
[atmotube-tutorial]: https://nelsonroque.github.io/tidypollute/articles/v05-atmotube.html
[issues]: https://github.com/nelsonroque/tidypollute/issues
[code-of-conduct]: https://docs.github.com/en/site-policy/github-terms/github-community-code-of-conduct
[release-workflow]: https://github.com/nelsonroque/tidypollute/blob/main/.github/workflows/release.yml
[maintainer]: https://www.linkedin.com/in/nelsonroque/
[hall]: https://einsteinmed.edu/faculty/6913/charles-hall
[hosgood]: https://einsteinmed.edu/faculty/13282/dean-hosgood
[santos-lozada]: https://hhd.psu.edu/contact/alexis-santos-santos-lozada
[felt]: https://healthyaging.psu.edu/people/jzf434
[airdata]: https://aqs.epa.gov/aqsweb/airdata/download_files.html
[aqs]: https://aqs.epa.gov/aqsweb/documents/data_api.html
[daily]: https://www.epa.gov/outdoor-air-quality-data/air-data-daily-air-quality-tracker-pdf-report
[aqi]: https://www.airnow.gov/aqi/aqi-basics/
[webcams]: https://www.airnow.gov/resources/web-cams/
[census]: https://www.census.gov/geographies/reference-files.html
[geoids]: https://www.census.gov/programs-surveys/geography/guidance/geo-identifiers.html
