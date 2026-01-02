variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "ssh_key" {
  description = "Provides custom public SSH key"
  type        = string
}

variable "project_tag" {
  description = "Project tag for resource management"
  type        = string
  default     = "epam-tf-lab"
}

variable "id_tag" {
  description = "ID tag for resource identification"
  type        = string
  default     = "cmtr-k5vl9gpq"
}

variable "ami_id" {
  description = "AMI ID for EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}
