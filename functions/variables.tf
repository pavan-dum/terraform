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


variable "ingress_rules" {

        default = [
            {
                port = 22
                cidr_blocks = ["0.0.0.0/0"]
                description = "allowing port no 22 from internet"
            },
            {
                port = 443
                cidr_blocks = ["0.0.0.0/0"]
                description = "allowing port no 443 from internet"
            }
        ]

}


variable "common_tags" {
    default = {
        Environment = "dev"
        terraform = "true"
        Project = "roboshop"
    }
}

variable "ec2_tags" {
    default = {
        Environment = "prod"
        Name = "funcions_demo"
    }
}