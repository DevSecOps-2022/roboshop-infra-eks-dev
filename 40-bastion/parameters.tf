resource "aws_ssm_parameter" "bastion_iam_role_id" {
    name  = "/${var.project}/${var.environment}/bastion_iam_role_id"
    type  = "String"
    value = aws_iam_role.bastion.arm
    overwrite = true
}

