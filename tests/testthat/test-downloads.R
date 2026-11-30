test_that("Atmotube sends one request for seven days and stops after the final batch", {
  intervals <- list()
  mock <- function(req) {
    query <- httr2::url_parse(req$url)$query
    intervals[[length(intervals) + 1L]] <<- c(query$start_date, query$end_date)
    if (length(intervals) > 3L) stop("Atmotube sent an unexpected extra request")
    httr2::response_json(body = list(pm25 = 12))
  }

  short <- httr2::with_mocked_responses(
    mock,
    get_atmotube_data("test-key", "aa:bb:cc:dd:ee:ff", "2024-06-01", "2024-06-07")
  )
  expect_equal(short, list(pm25 = 12L))
  expect_identical(intervals, list(c("2024-06-01", "2024-06-07")))

  intervals <- list()
  batched <- httr2::with_mocked_responses(
    mock,
    get_atmotube_data("test-key", "aa:bb:cc:dd:ee:ff", "2024-06-01", "2024-06-13")
  )
  expect_equal(batched, list(short, short))
  expect_identical(intervals, list(
    c("2024-06-01", "2024-06-07"),
    c("2024-06-07", "2024-06-13")
  ))
})

test_that("archived EPA requests default to the documented snapshot", {
  parse_html <- rvest::read_html
  page_url <- NULL
  local_mocked_bindings(
    read_html = function(x) {
      page_url <<- x
      parse_html(paste0(
        '<a href="daily_44201_1991.zip">Ozone</a>',
        '<a href="/web/20250126115248/https://aqs.epa.gov/aqsweb/airdata/daily_44201_1992.zip">Ozone</a>'
      ))
    },
    download_stack_epa_airdata = function(urls, ...) urls
  )

  base <- "https://web.archive.org/web/20250126115248/https://aqs.epa.gov/aqsweb/airdata/"
  result <- suppressMessages(get_epa_airdata(
    "44201", 1991, 1992, "daily", output_dir = tempdir(), archive = TRUE
  ))
  expect_identical(page_url, paste0(base, "download_files.html"))
  expect_identical(result$url, paste0(base, "daily_44201_", 1991:1992, ".zip"))

  get_epa_airdata_zip_links(archive = TRUE, archive_id = "20250201120000")
  expect_match(page_url, "/web/20250201120000/", fixed = TRUE)
})

test_that("an HTTP error does not leave a corrupt EPA ZIP in the cache", {
  output_dir <- tempfile()
  dir.create(output_dir)
  on.exit(unlink(output_dir, recursive = TRUE))
  local_mocked_bindings(
    GET = function(url, config) {
      writeLines("Service unavailable", config$output$path)
      structure(list(status_code = 503L), class = "response")
    },
    .package = "httr"
  )

  expect_message(
    result <- download_stack_epa_airdata("https://example.org/epa.zip", output_dir),
    "503"
  )
  expect_equal(nrow(result), 0L)
  expect_length(list.files(output_dir, all.files = TRUE, no.. = TRUE), 0L)
})
