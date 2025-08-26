resource "aws_s3_bucket" "static_assets" {
  bucket = var.s3_bucket_name
  acl    = "private"
  tags = {
    Environment = var.environment
  }
}