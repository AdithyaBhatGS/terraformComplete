provider "aws" {
    region = "us-east-1"
    access_key = "<YOUR ACCESS KEY>"
    secret_key = "<YOUR SECRET KEY>"
}

locals {
    bkt_count = var.bkt-count
    bucket_name = [for idx in range(local.bkt_count): "bkt-jcncnjcnkjncwq-${idx+1}"]
}

resource "aws_s3_bucket" "sample_bkts" {
    for_each = toset(local.bucket_name)
    bucket = each.key
}
