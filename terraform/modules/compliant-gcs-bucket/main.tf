locals {
  bucket_name = "cgep-${var.environment}-${var.bucket_suffix}"

  common_labels = {
    environment = var.environment
    managed_by  = "terraform"
    compliance  = "cgep-lab-2-4"
  }
}

resource "google_kms_key_ring" "bucket_ring" {
  name     = "cgep-gcs-${var.environment}-${var.bucket_suffix}"
  location = var.location
  project  = var.project_id
}

resource "google_kms_crypto_key" "bucket_key" {
  name            = "cgep-gcs-cmek-${var.environment}"
  key_ring        = google_kms_key_ring.bucket_ring.id
  rotation_period = "7776000s"

  lifecycle {
    prevent_destroy = false
  }
}

data "google_storage_project_service_account" "gcs_account" {
  project = var.project_id
}

resource "google_kms_crypto_key_iam_member" "gcs_encrypter_decrypter" {
  crypto_key_id = google_kms_crypto_key.bucket_key.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:${data.google_storage_project_service_account.gcs_account.email_address}"
}

resource "google_storage_bucket" "compliant" {
  name                        = local.bucket_name
  project                     = var.project_id
  location                    = var.location
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = true
  labels                      = local.common_labels

  versioning {
    enabled = true
  }

  encryption {
    default_kms_key_name = google_kms_crypto_key.bucket_key.id
  }

  retention_policy {
    retention_period = var.retention_days * 86400
  }

  depends_on = [google_kms_crypto_key_iam_member.gcs_encrypter_decrypter]
}
