### General Variables
variable "region" {
  description = "Default region for provider"
  type        = string
  default     = "us-east-1"
}

variable "app_name" {
  description = "Name of the web application"
  type        = string
  default     = "web-app"
}

### EC2 Variables
variable "ami_search_criteria" {
  type = object({
    owner               = string
    name_pattern        = string
    architecture        = string
    virtualization_type = string
  })

  default = {
    owner               = "099720109477" # Canonical
    name_pattern        = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
    architecture        = "x86_64" # Use "arm64" for T4g/M6g instances
    virtualization_type = "hvm"
  }
}

variable "instance_type" {
  description = "ec2 instance type"
  type        = string
  default     = "t2.micro"
}

### S3 Variables
variable "bucket_prefix" {
  description = "prefix of s3 bucket for app data"
  type        = string
}

### DNS Variables
# variable "domain" {
#   description = "Domain for website"
#   type        = string
# }

### Database Variables
variable "db_name" {
  description = "Name of DB"
  type        = string
}

variable "db_user" {
  description = "Username for DB"
  type        = string
}

variable "db_pass" {
  description = "Password for DB"
  type        = string
  sensitive   = true
}
