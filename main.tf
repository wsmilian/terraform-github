terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 5.0"
    }
  }
}

provider "github" {
  # You can use GITHUB_TOKEN environment variable or specify token here (not recommended for production)
  owner = "wsmilian"
}

resource "github_repository" "example" {
  name        = "terraform-github"
  description = "A demo repository created with Terraform"
  visibility  = "public"
}
