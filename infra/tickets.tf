# Where the ticket files are kept.
data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "tickets" {
  bucket = "bookings-${var.environment}-tickets-${data.aws_caller_identity.current.account_id}"
}

resource "aws_s3_bucket_public_access_block" "tickets" {
  bucket                  = aws_s3_bucket.tickets.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "tickets" {
  bucket = aws_s3_bucket.tickets.id
  versioning_configuration {
    status = "Enabled"
  }
}
