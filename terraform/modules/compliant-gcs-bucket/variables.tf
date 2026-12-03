variable "project_id" {
  description = "GCP project ID where the KMS keyring, crypto key, and GCS bucket are created."
  type        = string
}

variable "location" {
  description = "GCP region for the KMS keyring and GCS bucket."
  type        = string
  default     = "us-east1"
}

variable "environment" {
  description = "Deployment environment label (dev, staging, prod)."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "bucket_suffix" {
  description = "Globally unique suffix appended to the compliant bucket name."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.bucket_suffix))
    error_message = "bucket_suffix must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "retention_days" {
  description = "Minimum retention period in days for objects in the bucket (AU-11)."
  type        = number
  default     = 90

  validation {
    condition     = var.retention_days >= 1
    error_message = "retention_days must be at least 1 day."
  }
}
