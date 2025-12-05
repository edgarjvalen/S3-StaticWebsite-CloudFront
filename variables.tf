variable aws_region {
    description = "AWS region"
    type = string
    default = "us-east-1"
}

variable "bucket-name" {
  type = string
  default = "tf-project-static-website"
}

variable "default-ttl" {
  type = number
  default = 3600
}

variable "max-ttl" {
  type = number
  default = 86400
}