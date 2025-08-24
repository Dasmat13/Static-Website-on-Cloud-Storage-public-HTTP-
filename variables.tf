variable "project_id" {
    type = string 
}

variable "location" {
    type = string
    default = "US"
}

variable "bucket_name" {
    description = "globally-uniue bucket name"
    type = string
  
}