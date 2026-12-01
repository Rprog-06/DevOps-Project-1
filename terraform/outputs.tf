

output "vpc_id" {
  description = "Existing default VPC ID"
  value       = data.aws_vpc.default.id
}

output "vpc_cidr" {
  description = "Default VPC CIDR block"
  value       = data.aws_vpc.default.cidr_block
}

output "subnet_ids" {
  description = "Available subnets in the default VPC"
  value       = data.aws_subnets.default.ids
}
output "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  value       = data.aws_ami.amazon_linux.id
}

output "ami_name" {
  description = "Amazon Linux 2023 AMI name"
  value       = data.aws_ami.amazon_linux.name
}
output "selected_subnet_id" {
  description = "Subnet selected for EC2 deployment"
  value       = data.aws_subnet.selected.id
}

output "selected_availability_zone" {
  description = "Availability zone selected for deployment"
  value       = data.aws_subnet.selected.availability_zone
}
output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.app.id
}

output "instance_public_ip" {
  description = "EC2 public IP address"
  value       = aws_instance.app.public_ip
}

output "security_group_id" {
  description = "Application security group ID"
  value       = aws_security_group.app.id
}
