output "ec2_instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.main.id
}

output "ec2_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.main.public_ip
}

output "ec2_public_dns" {
  description = "The public DNS name of the EC2 instance"
  value       = aws_instance.main.public_dns
}

output "security_group_id" {
  description = "The ID of the security group"
  value       = aws_security_group.main.id
}

output "key_pair_name" {
  description = "The name of the SSH key pair"
  value       = aws_key_pair.main.key_name
}

output "ssh_connection_command" {
  description = "Command to connect via SSH"
  value       = "ssh -i ~/.ssh/cmtr-k5vl9gpq-key ec2-user@${aws_instance.main.public_ip}"
}
