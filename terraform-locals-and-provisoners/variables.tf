variable "ec2_tags" {
    type = map
    default = {}
}

variable "environment" {
    type = string
    default = "dev"
}

variable "project" {
    type = string
    default = "roboshop"
}