
variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}
variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "devops-demo-eks"
}
variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
}
variable "public_subnets" {
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}
variable "instance_types" {
  type        = list(string)
  default     = ["t3.small"]
}
variable "desired_size" {
  type        = number
  default     = 2
}
variable "max_size" {
  type        = number
  default     = 3
}
variable "min_size" {
  type        = number
  default     = 1
}
