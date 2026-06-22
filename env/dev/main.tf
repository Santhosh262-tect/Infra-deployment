module "vpc" {
    source     = "../../modules/vpc"
    cidr_block = "10.0.0./16"
    cidr_sub   = "10.0.1./24"
    subnet_az  = var.aws_region
    env        = "dev"
}

module "ec2" {
    source         = "../../modules/ec2"
    ami_id         = "ami-01a00762f46d584a1"
    instance_type  = "t3.micro"
    subnet_id      = module.vpc.subnet_id
    ec2_count      = 2
    env            = "dev"
}
