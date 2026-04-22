provider "aws" {
 region = "ap-south-1"
}
resource "aws_s3_bucket" "website_bucket" {
 bucket = "dan-amzn-bucket"
 website {
   index_document = "index.html"
 }
}
resource "aws_s3_bucket_public_access_block" "public_access" {
 bucket = aws_s3_bucket.website_bucket.id
 block_public_acls   = false
 block_public_policy = false
}
resource "aws_s3_bucket_policy" "bucket_policy" {
 bucket = aws_s3_bucket.website_bucket.id
 policy = jsonencode({
   Version = "2012-10-17"
   Statement = [{
     Effect = "Allow"
     Principal = "*"
     Action = "s3:GetObject"
     Resource = "${aws_s3_bucket.website_bucket.arn}/*"
   }]
 })
}
