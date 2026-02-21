variable "ami_id" {
    type = string
    default = "ami-0220d79f3f480ecf5"
}

variable "Environment" {
    default = "prod"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "ec2_tags" {
    type = map
    default = {
        Name: "mongo"
        Terraform = "true"
        Project = "roboshop"
        Environment = "dev"
    }
}

variable "from_port" {
    type = number
    default = 0
}

variable "to_port" {
    type = number
    default = 0
}

variable "cidr_blocks" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "sg_tags" {
    type = map
    default = {
            Name = "allow-all-terraform"
            Project = "roboshop"
            Terraform = "true"
            Environment = "dev"
    }
}