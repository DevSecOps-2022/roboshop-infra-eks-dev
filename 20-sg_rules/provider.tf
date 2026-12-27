terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "6.48.0"
        }
    }

    backend "s3" {
        bucket = "remote-state-90s-dev-hanu"
        key = "roboshop-eks-sg_rules.tfstate"
        region = "ap-southeast-2"
        encrypt = true
        use_lockfile = true
    }
}

provider "aws" {
    region = "ap-southeast-2"
    profile = "default"
}
