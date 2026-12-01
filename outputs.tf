output "vpc_id" {
  description = "ID of the Production VPC"
  value       = aws_vpc.production.id
}