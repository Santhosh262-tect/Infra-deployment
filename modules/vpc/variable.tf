variable "cidr_block"{
    type        = string
    description = " vpc id"
}

variable "cidr_sub"{
    type        = string
    description = " subnet id"
}

variable "env"{
    type        = string
    description = "environment name"
}

variable "subnet_az"{
    type        = string
    description = "availability zone of subnet"
}
