 output "website_endpoint" {
  description = "Public URL of the static website"
  value       = "http://${google_storage_bucket.website.name}.storage.googleapis.com/index.html"
}
