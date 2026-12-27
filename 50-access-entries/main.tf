resource "aws_eks_access_entry" "bastion" {
    cluster_name = local.eks_cluster_name
    principal_arn = local.bastion_iam_role_id
    type    = "STANDARD"
}

resource "aws_eks_access_policy_association" "bastion" {
  cluster_name = local.eks_cluster_name
  policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
  principal_arn = local.bastion_iam_role_id

  access_scope {
    type = "Cluster"
  }

    depends_on = [aws_eks_access_entry.bastion]
}