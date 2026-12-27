locals {
    bastion_sg_id = data.aws_ssm_parameter.bastion_sg_id.value
    public_subnet_id = split(",",data.aws_ssm_parameter.public_subnet_ids.value)[0]   
    common_name = "${var.project}-${var.environment}"
    ami_id = "ami-06071c9809899e1e1"
    common_tags = {
        Environment = "dev"
        Terraform   = "true"
        Name        = "${var.project}-${var.environment}"
    }
}