resource "aws_route53_record" "www" {
  zone_id = var.zone_id
  name    = "function-demo.${var.domain_name}"
  type    = "A"
  ttl     = 1

  records = [aws_instance.roboshop.private_ip]

  allow_overwrite = true
}