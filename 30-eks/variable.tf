variable "project" {
    type = string
    description = "The project name"
    default = "roboshop"
}

variable "environment" {
    type = string
    description = "The environment name"
    default = "dev"
}

variable "eks_version" {
    type = string
    description = "The EKS Kubernetes version"
    default = "1.34"
}