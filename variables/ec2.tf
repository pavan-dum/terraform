resource "aws_instance" "roboshop" {
    ami = var.ami_id
    instance_type= var.Environment=="dev" ? "t3.small" : "t3.micro"
    vpc_security_group_ids = [aws_security_group.allow_all_tls.id]

    tags = var.ec2_tags
}


resource "aws_security_group" "allow_all_tls" {
    name = "allow_terraform"
    description = " allow all from terraform"

    ingress {
            from_port        = var.from_port
            to_port          = var.to_port
            protocol         = "-1"
            cidr_blocks      = var.cidr_blocks
            ipv6_cidr_blocks = ["::/0"]
    }

    egress {
            from_port        = var.from_port
            to_port          = var.to_port
            protocol         = "-1"
            cidr_blocks      = var.cidr_blocks
            ipv6_cidr_blocks = ["::/0"]
    }

    tags = var.sg_tags
} 