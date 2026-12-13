variable "vpc_cidr_block" { type = string }
variable "subnet_cidr_block" { type = string }
variable "availability_zone" { type = string }
variable "env_prefix" { type = string }
variable "my_ip" {
  type = string
  validation {
    condition     = can(cidrhost(var.my_ip, 0))
    error_message = "my_ip must look like 1.2.3.4/32."
  }
}
variable "instance_type" {
  type    = string
  default = "t3.micro"
}
