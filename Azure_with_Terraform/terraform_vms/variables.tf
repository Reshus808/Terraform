variable "rg_name1" {
  type = string
}
variable "location1" {
  type = string
}

variable "rg_names2" {
  type = list(string)
}
variable "locations" {}

variable "subscription_id" {
  type    = string
  default = "486dcfaa-4bb6-43ea-88ca-bda9c9f875fc"
}

variable "rgname_using_map" {
  type = map(string)
}

variable "storage_account_using_nested" {
  type = map(object({
    location = string
    rg_name  = string
    at       = string
    art      = string
    }
  ))
}


variable "vnet_name" {
  type = string
}