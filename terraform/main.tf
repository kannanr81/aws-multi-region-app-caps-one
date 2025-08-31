provider "aws" {
  region = var.region
}

resource "aws_ecr_repository" "multi_region_repo" {
  name = "multi-region-demo"
}

resource "aws_dynamodb_table" "global_table" {
  name           = "MultiRegionTable"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }

  replica {
    region_name = "us-east-1"
  }

  replica {
    region_name = "ap-south-1"
  }
}
