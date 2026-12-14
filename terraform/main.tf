# Latest Ubuntu 24.04 LTS AMI dynamically fetch karega
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Local SSH public key ko AWS par upload karega
resource "aws_key_pair" "taskflow_key" {
  key_name   = "taskflow-deployer-key"
  public_key = file(var.public_key_path)
}

# Firewall rules: SSH (22), Frontend (3001), Backend API (5000)
resource "aws_security_group" "taskflow_sg" {
  name        = "taskflow-app-sg"
  description = "Allow SSH, Frontend (3001), and Backend (5000) traffic"

  ingress {
    description = "SSH Access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "TaskFlow Frontend"
    from_port   = 3001
    to_port     = 3001
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "TaskFlow Backend API"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "taskflow-sg"
  }
}

# Free Tier EC2 Server + Automatic Docker & App Setup
resource "aws_instance" "taskflow_server" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.taskflow_key.key_name
  vpc_security_group_ids = [aws_security_group.taskflow_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y docker.io
              systemctl enable --now docker
              usermod -aG docker ubuntu

              docker network create taskflow-net
              docker volume create taskflow-mongo-data

              docker run -d --name taskflow-mongo --restart unless-stopped \
                --network taskflow-net -v taskflow-mongo-data:/data/db mongo:7

              sleep 10

              docker run -d --name taskflow-backend --restart unless-stopped \
                --network taskflow-net -p 5000:5000 \
                -e PORT=5000 -e MONGO_URI=mongodb://taskflow-mongo:27017/taskflow \
                ${var.dockerhub_username}/taskflow-backend:latest

              docker run -d --name taskflow-frontend --restart unless-stopped \
                --network taskflow-net -p 3001:80 \
                ${var.dockerhub_username}/taskflow-frontend:latest
              EOF

  tags = {
    Name    = "TaskFlow-Production-Server"
    Project = "TaskFlow-DevOps"
  }
}