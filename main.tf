
provider "aws" {
  region = "ap-south-1"
}

# 🔐 Key Pair
resource "aws_key_pair" "deployer" {
  key_name   = "deployer-key"
  public_key = file("C:/Users/sudhakar/.ssh/id_ed25519.pub")
}

# 🔥 Security Group (Allow SSH)
resource "aws_security_group" "allow_ssh" {
  name = "allow_ssh"

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

 ingress {
   description = "HTTP"
   from_port   = 80
   to_port     = 80
   protocol    = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
 }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 🖥️ EC2 Instance
resource "aws_instance" "example" {
  ami           = "ami-0f559c3642608c138"
  instance_type = "t3.micro"

  key_name        = aws_key_pair.deployer.key_name
  security_groups = [aws_security_group.allow_ssh.name]

  tags = {
    Name = "Terraform-EC2"
  }
}

