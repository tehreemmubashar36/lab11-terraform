variable "tags" {
  type    = map(string)
  default = { Environment = "dev", Owner = "platform-team" }
}

variable "server_config" {
  type    = object({ name = string, instance_type = string, storage_gb = number })
  default = { name = "web-server", instance_type = "t3.micro", storage_gb = 20 }
}

variable "server_names" {
  type    = list(string)
  default = ["web-2", "web-1", "web-2"]
}

variable "server_metadata" {
  type    = tuple([string, number, bool])
  default = ["web-1", 4, true]
}

variable "zones" {
  type    = set(string)
  default = ["ap-south-1b", "ap-south-1a", "ap-south-1b"]
}

output "collections" {
  value = {
    list   = var.server_names
    tuple  = var.server_metadata
    set    = var.zones
    owner  = var.tags["Owner"]
    type   = var.server_config.instance_type
    first  = var.server_names[0]
    unique = distinct(var.server_names)
    plus   = concat(var.server_names, ["web-3"])
    n_list = length(var.server_names)
    n_set  = length(var.zones)
  }
}
