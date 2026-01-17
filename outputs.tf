output "instance_hostname" {
  description = "EC2_terraform_learning."
  value       = aws_instance.app_server.private_dns
}
