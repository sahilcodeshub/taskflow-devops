output "ec2_public_ip" {
  description = "Public IP address of the TaskFlow EC2 server"
  value       = aws_instance.taskflow_server.public_ip
}

output "frontend_url" {
  description = "Live TaskFlow Frontend URL"
  value       = "http://${aws_instance.taskflow_server.public_ip}:3001"
}

output "backend_health_url" {
  description = "Live TaskFlow Backend Health URL"
  value       = "http://${aws_instance.taskflow_server.public_ip}:5000/health"
}

output "ssh_command" {
  description = "SSH command to connect to the EC2 server"
  value       = "ssh -i C:/Users/ASUS/.ssh/taskflow-key ubuntu@${aws_instance.taskflow_server.public_ip}"
}