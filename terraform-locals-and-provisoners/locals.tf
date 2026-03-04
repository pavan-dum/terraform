locals {

    common_tags = {
        Name = "${var.project}-${var.environment}"
        terraform = "true"
        Environment = "dev"
    }

    ec2_final_tags = merge (local.common_tags, var.ec2_tags)
}

