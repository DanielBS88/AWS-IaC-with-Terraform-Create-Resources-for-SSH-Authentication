# Security Group
resource "aws_security_group" "main" {
  name        = "cmtr-k5vl9gpq-sg"
  description = "Security group for SSH access"
  vpc_id      = aws_vpc.main.id # ← MUDANÇA: referencia VPC criada

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "cmtr-k5vl9gpq-sg"
    Project = var.project_tag
    ID      = var.id_tag
  }
}

# EC2 Instance
resource "aws_instance" "main" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.main.key_name
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.main.id]

  associate_public_ip_address = true

  tags = {
    Name    = "cmtr-k5vl9gpq-ec2"
    Project = var.project_tag
    ID      = var.id_tag
  }
}
