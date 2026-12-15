library(aws.s3)

bucket_name <- "contriraphael"
file_path <- "s3://contriraphael/diffusion/loto_201911.csv"

loto_raw <- aws.s3::s3read_using(
  FUN = readr::read_delim,
  delim = ";",
  object = file_path,
  bucket = bucket_name,
  locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)


loto_raw[1]



