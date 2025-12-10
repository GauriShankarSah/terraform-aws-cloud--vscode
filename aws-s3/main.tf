resource "aws_s3_bucket" "demo-bucket" {
    bucket = "demo123-bucket-${random_id.rand_id.hex}"
}

 resource "aws_s3_object" "bucket-data-gshankar" {
    bucket = aws_s3_bucket.demo-bucket.bucket
    source = "C:/Users/gshan/OneDrive/Desktop/Folder/AWS/tf/Info.txt"
    key = "info.txt"
}