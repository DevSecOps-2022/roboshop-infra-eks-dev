resource "aws_instance" "bastion" {
  ami           = local.ami_id
  key_name      = "workstation"
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.bastion_sg_id]
  subnet_id     = local.public_subnet_id
  iam_instance_profile = aws_iam_instance_profile.bastion.name
  user_data = templatefile("${path.module}/bastion.sh.tftpl", {
    partition_number = 4
    extend_size = "30G"
  })

  root_block_device {
    volume_size = 50
    volume_type = "gp2"
  }

  tags = merge(
    local.common_tags,
    {
        Name = "${local.common_name}-bastion"
    }
  )
}