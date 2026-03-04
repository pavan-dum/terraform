resource "aws_instance" "roboshop" {
  for_each = var.instances
  ami           = "ami-0220d79f3f480ecf5"
  instance_type = each.value
  vpc_security_group_ids = [aws_security_group.allow_tls.id]

  tags = {
    Name = each.key
    Project = "roboshop"
  }
}


resource "aws_security_group" "allow_tls" {
  name        = "allow_terraform_new" # this is for aws, above one is for terraform
  description = "Allow TLS inbound traffic and all outbound traffic"
  

  dynamic "ingress" {
    for_each = var.ingress_rules
    content {
    from_port        = ingress.value.port
    to_port          = ingress.value.port
    protocol         = "tcp"
    cidr_blocks      = ingress.value.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
    }
  }

    egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }


  tags = {
    Name = "allow_terraform"
  }
}
