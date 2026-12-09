terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

resource "local_file" "demo" {
  content  = "Day 54 Terraform State Lab\n"
  filename = "${path.module}/demo.txt"
}