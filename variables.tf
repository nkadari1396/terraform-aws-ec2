variable "ami_id" {
    type = string
    #default = "ami-0220d79f3f480ecf5"
}

variable "instance_type" {
    type = string

    validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "The instance_type must be one of the following: t3.micro, t3.small, or t3.medium."
  }

}

variable "security_group_ids" {
    type = list(string)
    default = ["sg-0c37ea65a77d410b1"]
}