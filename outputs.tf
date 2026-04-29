# Outputs for EC2 Module
# These values are returned to app owners after provisioning

output "instance_id" {
  description = "EC2 instance ID — use this for support tickets and monitoring"
  value       = aws_instance.this.id
}

output "private_ip" {
  description = "Private IP address — use this for internal service connections"
  value       = aws_instance.this.private_ip
}

output "public_ip" {
  description = "Public IP address (if assigned) — use this for external access"
  value       = aws_instance.this.public_ip
}

output "instance_type" {
  description = "Instance type that was provisioned"
  value       = aws_instance.this.instance_type
}

output "availability_zone" {
  description = "Availability zone where the instance is running"
  value       = aws_instance.this.availability_zone
}

output "tags" {
  description = "All tags applied to the instance"
  value       = aws_instance.this.tags_all
}