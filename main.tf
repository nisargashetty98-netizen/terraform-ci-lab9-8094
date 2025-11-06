resource "random_id" "suffix" {
  byte_length = 2
}

resource "aws_s3_bucket" "lab_bucket" {
  bucket = "lab9-8094-${random_id.suffix.hex}"
  tags = {
    Project = "Lab9"
  }
}
