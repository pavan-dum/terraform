variable "instances" {
    type = map
    default = {
        mongodb = "t3.micro"
        cart = "t3.micro"
        mysqldb = "t3.small"

    }
}

variable "zone_id" {
    type = string
    default = "Z02160638EY77GSSE3BP"
}

variable "domain_name" {
    type = string
    default = "dpavan.online"
}