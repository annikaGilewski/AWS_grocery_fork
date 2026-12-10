
# AWS Provider konfigurieren
provider "aws" {
  region = "eu-central-1"
}


# S3 Bucket für GroceryMate
resource "aws_s3_bucket" "avatars" {
  bucket = "grocerymate-avatars-annika-2026-xyz"

  tags = {
    Name        = "grocerymate-avatars"
    Environment = "Dev"
    Project     = "GroceryMate"
    ManagedBy   = "Terraform"
    Purpose     = "User Avatars"
  }
}

# Versionierung aktivieren
resource "aws_s3_bucket_versioning" "avatars" {
  bucket = aws_s3_bucket.avatars.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Öffentlichen Zugriff vollständig blockieren
resource "aws_s3_bucket_public_access_block" "avatars" {
  bucket = aws_s3_bucket.avatars.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Verschlüsselung aktivieren
resource "aws_s3_bucket_server_side_encryption_configuration" "avatars" {
  bucket = aws_s3_bucket.avatars.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
