resource "aws_s3_bucket" "resume" {
  bucket = "dudebro.io"
  force_destroy = true

  tags = {
    Name        = "Resume Files"
    Environment = "Prod"
  }
}

resource "aws_s3_bucket_ownership_controls" "resume" {
  bucket = aws_s3_bucket.resume.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_acl" "resume" {
  depends_on = [aws_s3_bucket_ownership_controls.resume]

  bucket = aws_s3_bucket.resume.id
  acl    = "private"
}

resource "aws_s3_bucket_website_configuration" "resume" {
  bucket = aws_s3_bucket.resume.id
  index_document {
    suffix = "index.html"
  }
  error_document {
    key = "error.html"
  }
}

resource "aws_s3_bucket_public_access_block" "public_access_block" {
  bucket = aws_s3_bucket.resume.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_object" "upload_object" {
  for_each      = fileset("resume_files/", "*")
  bucket        = aws_s3_bucket.resume.id
  key           = each.value
  source        = "resume_files/${each.value}"
  etag          = filemd5("resume_files/${each.value}")
  content_type  = "text/html"
}