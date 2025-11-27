# Create bucket for website hosting

resource "google_storage_bucket" "website" {
  name                        = var.bucket_name
  location                    = var.region               # Optional, but recommended to match your project
  force_destroy               = true                     # Allows Terraform to delete bucket even if it has objects
  uniform_bucket_level_access = true                     # Recommended for public websites

  website {
    main_page_suffix = "index.html"                      # The main page for your website
    not_found_page   = "404.html"                        # The page shown when URL is not found
  }
}


# Make the bucket publicly readable
resource "google_storage_bucket_iam_member" "public" {
  bucket = google_storage_bucket.website.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

# Upload local files (edit the ./site folder)
locals {
  site_files = fileset("./site", "**")
}

resource "google_storage_bucket_object" "files" {
  for_each = local.site_files
  name     = each.value
  bucket   = google_storage_bucket.website.name
  source   = "./site/${each.value}"
}
