# ##############################
# App
# ##############################
variable "project" {
  type    = string
  default = "tf-aws-eks-module"
}

variable "env" {
  type    = string
  default = "dev"
}

variable "aws_region" { type = string }

# ##############################
# AWS VPC
# ##############################
variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "vpc_subnet" {
  type = map(object({
    subnet_name = string
    cidr_block  = string
    az_suffix   = string
  }))
  default = {
    public_subnet_1a = {
      subnet_name = "public_subnet"
      cidr_block  = "10.0.1.0/24"
      az_suffix   = "a"
    }
    public_subnet_1b = {
      subnet_name = "public_subnet"
      cidr_block  = "10.0.2.0/24"
      az_suffix   = "b"
    }
    public_subnet_1c = {
      subnet_name = "public_subnet"
      cidr_block  = "10.0.3.0/24"
      az_suffix   = "b"
    }
  }
}