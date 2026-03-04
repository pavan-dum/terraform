resource "aws_instance" "example2" {
  ami           = "ami-0220d79f3f480ecf5"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_tls.id]
  connection {
    type ="ssh"
    user = "ec2-user"
    password = "DevOps321"
    host = self.public_ip
  }


  provisioner "remote-exec" {
    inline = [
      "sudo dnf install nginx -y",
      "sudo systemctl start nginx",
      "sudo systemctl enable nginx"
    ]
  }

  provisioner "remote-exec" {
    when = destroy
    inline = ["sudo systemctl stop nginx"]
  }


  tags = local.ec2_final_tags
}


resource "aws_security_group" "allow_tls" {
  name        = "allow_terraform" # this is for aws, above one is for terraform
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
