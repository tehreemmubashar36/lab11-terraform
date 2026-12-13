variable "environment" {
  type = string
  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "environment must be dev, test or prod."
  }
}

variable "project_name" { type = string }
variable "subnet_count" { type = number }
variable "monitoring" { type = bool }

locals {
  resource_name      = "${var.project_name}-${var.environment}"
  is_production      = var.environment == "prod"
  monitoring_enabled = var.monitoring || local.is_production
  subnet_names       = [for i in range(var.subnet_count) : "${local.resource_name}-subnet-${i + 1}"]
}

output "project" {
  value = {
    name       = local.resource_name
    production = local.is_production
    monitoring = local.monitoring_enabled
    subnets    = local.subnet_names
  }
}
