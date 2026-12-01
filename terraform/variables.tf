

variable "project_name" {
  description = "Name of the DevOps project"
  type        = string
  default     = "terraform-aws-node-project"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "development"
}

variable "app_port" {
  description = "Node.js application port"
  type        = number
  default     = 3000
}

variable "root_volume_size" {
  description = "EC2 root storage size in GiB"
  type        = number
  default     = 8
}

variable "availability_zone" {
  description = "Preferred availability zone"
  type        = string
  default     = "ap-southeast-2a"
}

