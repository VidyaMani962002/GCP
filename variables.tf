variable "project_id" {
  description = "GCP Project ID"
  type        = string
  default     = "playground-s-11-fadf1fbb"
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}
# To update: You can leave it as us-central1 or change to your preferred region where you want the bucket deployed.

# Common GCP regions: us-east1, us-west1, europe-west1, asia-south1

variable "bucket_name" {
  description = "Name of the GCS bucket for static website"
  type        = string
  default     = "hieveryonein9ambatch"
}
# To update: Replace "playground-s-11-fadf1fbb" with your actual GCP project ID.

# You can find it in the GCP Console: Dashboard → Project Info → Project ID.

# Example: "my-gcp-project-12345"