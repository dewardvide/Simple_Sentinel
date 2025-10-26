variable "location" {
  type    = string
  default = "northeurope"
}

variable "prefix" {
  type    = string
  default = "dev-sentinel"
}

variable "workspace_sku" {
  type    = string
  default = "PerGB2018"
}

variable "retention_days" {
  type    = number
  default = 30
}

variable "subscription_id" {
  type    = string
  default = "<your subscription id>"
}
  
  
