resource "aws_instance" "roboshop" {
  count = length(var.instances)
  ami           = "ami-0220d79f3f480ecf5"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_tls.id]

  tags = {
    Name = var.instances[count.index]
    Project = "roboshop"
  }
}


resource "aws_security_group" "allow_tls" {
  name        = "allow_terraform_new" # this is for aws, above one is for terraform
  description = "Allow TLS inbound traffic and all outbound traffic"
  

  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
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
