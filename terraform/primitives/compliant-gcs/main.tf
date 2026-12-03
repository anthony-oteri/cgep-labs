terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = "cgep-lab-ao-2026"
  region  = "us-east1"
}

module "compliant_bucket" {
  source = "../../modules/compliant-gcs-bucket"

  project_id     = "cgep-lab-ao-2026"
  location       = "us-east1"
  environment    = "dev"
  bucket_suffix  = "dev-data-ao26"
  retention_days = 90
}

output "bucket_name" {
  value = module.compliant_bucket.bucket_name
}

output "bucket_url" {
  value = module.compliant_bucket.bucket_url
}

output "kms_key_id" {
  value = module.compliant_bucket.kms_key_id
}

output "compliance_attestation" {
  value = module.compliant_bucket.compliance_attestation
}
