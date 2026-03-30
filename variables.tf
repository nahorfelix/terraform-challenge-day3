variable "aws_region" {
  description = "Region for the provider and subnet lookup."
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type (t2.micro is Free Tier eligible where available)."
  type        = string
  default     = "t2.micro"
}

variable "server_port" {
  description = "HTTP port for the web server (Apache will listen here)."
  type        = number
  default     = 8080
}

variable "name_prefix" {
  description = "Prefix for resource names."
  type        = string
  default     = "day3-web"
}
