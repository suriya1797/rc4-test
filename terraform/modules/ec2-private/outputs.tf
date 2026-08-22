output "instance_ids" {
  description = "IDs of the launched instances"
  value       = aws_instance.this[*].id
}

output "private_ip_addresses" {
  description = "Private IP addresses of the launched instances"
  value       = aws_instance.this[*].private_ip
}
