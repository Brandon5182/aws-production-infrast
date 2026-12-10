variable "vpc_cidr" {
  description = "CIDR Block for the production VPC"
  type        = string
  default     = "10.30.0.0/16"

}

variable "alert_email" {
  description = "Email address for production alerts"
  type        = string
  sensitive   = true
}