resource "aws_s3_bucket" "raw_bucket" {
  bucket = "event-pipeline-raw-data"
  acl    = "private"
}

resource "aws_s3_bucket" "processed_bucket" {
  bucket = "event-pipeline-processed-data"
  acl    = "private"
}

resource "aws_s3_bucket" "report_bucket" {
  bucket = "event-pipeline-reports"
  acl    = "private"
}
