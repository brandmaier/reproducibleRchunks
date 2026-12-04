#' find all metadata files
#'
#' meta data files are those that start with the
#' default prefix followed by an underscore
#' and end with the default_filetype()
#'
#' finally check whether those files exist and
#' are not directories
#'
get_all_metadata_files <- function() {
  files <- list.files(all.files = TRUE, no.. = TRUE)
  prefix <- paste0(default_prefix(), "_")
  suffix <- paste0(".", default_filetype())

  candidates <- files[startsWith(files, prefix) & endsWith(files, suffix)]
  candidates[utils::file_test("-f", candidates)]
}
