variable "project" {
    description = "The project name"
    type = string
    default = "roboshop"
}

variable "environment" {
    description = "The environment name"
    type = string
    default = "dev"
}

variable "sg_names" {
    description = "The list of security group names"
    type = list(string)
    default = [
            "mongodb", "redis", "mysql", "rabbitmq",
            "public_alb",
            "bastion",
            "eks_control_plane",
            "eks_nodes",
            # "jenkins", "Jenkins_agent", "sonar",
            # "runners",
            # "VPN"        
    ]
}