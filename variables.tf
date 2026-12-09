variable "my_ip_cidr" {
  description = "public IPv4 address allowed to access the web server, with /32"
  type        = string

}

variable "vpc_cidr" {
  description = "Ipv4 address range for this projects vpc"
  type        = string
}

variable "public_subnet_cidr" {
  description = "ipv4 address range for the public subnet"
  type        = string

}

variable "instance_type" {
  description = "EC2 instance size"
  type        = string
  default     = "t3.micro"
}

variable "project_name" {
  description = "prefix used to identity this project resource"
  type        = string

}