variable "instances" {
    type = list(string)
    default = ["catalogue", "mongo", "cart", "user", "redis", "rabbitmq", "mysql", "shipping", "payment", "frontend"]
}

variable "zone_id" {
    type = string
    default = "Z02160638EY77GSSE3BP"
}

variable "domain_name" {
    type = string
    default = "dpavan.online"
}