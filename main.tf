terraform {
required_version = ">= 1.5.0"
required_providers {
google = {
source = "hashicorp/google"
version = "~> 5.40"
}
}
}


provider "google" {
project = var.project_id
}


resource "google_storage_bucket" "site" {
name = var.bucket_name
location = var.location
force_destroy = true


uniform_bucket_level_access = true
website {
main_page_suffix = "index.html"
not_found_page = "404.html"
}
}


# Make the bucket publicly readable (static site)
resource "google_storage_bucket_iam_member" "public" {
bucket = google_storage_bucket.site.name
role = "roles/storage.objectViewer"
member = "allUsers"
}


# Upload basic pages
resource "google_storage_bucket_object" "index" {
name = "index.html"
bucket = google_storage_bucket.site.name
content = <<EOF
<!doctype html><html><head><meta charset="utf-8"/>
<title>TF Static Site</title></head>
<body style="font-family:system-ui;padding:40px">
<h1>🎯 Hello from Terraform!</h1>
<p>This static site is served directly from Cloud Storage.</p>
</body></html>
EOF
content_type = "text/html"
}


resource "google_storage_bucket_object" "notfound" {
name = "404.html"
bucket = google_storage_bucket.site.name
content = "<h1>404 — Not Found</h1>"
content_type = "text/html"
}