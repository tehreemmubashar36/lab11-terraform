variable "optional_tag" {
  type    = string
  default = null
}

variable "anything" {
  type    = any
  default = null
}

output "server_tags" {
  value = merge({ Name = "web-server" }, var.optional_tag != null ? { Custom = var.optional_tag } : {})
}

output "anything_out" { value = var.anything }
