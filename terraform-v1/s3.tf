# S3 Bucket para arquivos estáticos
resource "aws_s3_bucket" "static" {
  bucket = "${var.project_name}-static-${random_id.bucket_suffix.hex}"

  tags = {
    Name = "${var.project_name}-static-bucket"
  }
}

# Ownership controls (SUBSTITUI o bucket_acl)
resource "aws_s3_bucket_ownership_controls" "static" {
  bucket = aws_s3_bucket.static.id
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

# Versioning
resource "aws_s3_bucket_versioning" "static" {
  bucket = aws_s3_bucket.static.id
  versioning_configuration {
    status = "Enabled"
  }
}

# Public Access Block
resource "aws_s3_bucket_public_access_block" "static" {
  bucket = aws_s3_bucket.static.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Random suffix para bucket name
resource "random_id" "bucket_suffix" {
  byte_length = 8
}