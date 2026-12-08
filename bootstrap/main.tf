resource "aws_s3_bucket" "tf_state" {
  bucket = "terraform-state-bucket-2032-8368462977-2040" # the bucket should be globaly unique

  tags = {
    Name        = "Terraform Remote State"
    Environment = "bootstrap"
  }
}

resource "aws_s3_bucket_versioning" "tf_state_versioning" {
  bucket = aws_s3_bucket.tf_state.id

  versioning_configuration {
    status = "Enabled"
  }
}



resource "aws_dynamodb_table" "tf_locks" {
  name         = "terraform-state-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "Terraform State Locks"
    Environment = "bootstrap"
  }
}