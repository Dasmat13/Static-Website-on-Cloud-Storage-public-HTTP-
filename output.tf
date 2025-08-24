output "website_url" {
description = "HTTP endpoint for the static site"
value = "http://storage.googleapis.com/${google_storage_bucket.site.name}/index.html"
}