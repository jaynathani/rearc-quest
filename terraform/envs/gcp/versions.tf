terraform {
  required_version = ">= 1.10"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.0"
    }
  }

  # the bucket name is passed to terraform init. GCS locks state by itself
  backend "gcs" {
    bucket = "rearc-quest-518915-tfstate"
    prefix = "envs/gcp"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
