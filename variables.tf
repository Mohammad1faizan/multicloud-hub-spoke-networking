variable "resource_group_name" {
  type    = string
  default = "rg-multicloud-network-prod"
}

variable "location" {
  type    = string
  default = "eastus2"
}

variable "azure_hub_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
