output "bucket_name" {
  description = "Name of the created compliant GCS bucket."
  value       = google_storage_bucket.compliant.name
}

output "bucket_url" {
  description = "GCS URL for the created bucket."
  value       = google_storage_bucket.compliant.url
}

output "kms_key_id" {
  description = "Resource ID of the customer-managed KMS crypto key."
  value       = google_kms_crypto_key.bucket_key.id
}

output "kms_key_ring_id" {
  description = "Resource ID of the KMS key ring."
  value       = google_kms_key_ring.bucket_ring.id
}

output "compliance_attestation" {
  description = "Summary of enforced compliance controls on the bucket and key."
  value = {
    environment                 = var.environment
    cmek_encryption_enabled     = true
    key_rotation_period_seconds = 7776000
    uniform_bucket_level_access = true
    public_access_prevention    = "enforced"
    versioning_enabled          = true
    retention_period_seconds    = var.retention_days * 86400
    required_labels             = local.common_labels
  }
}
