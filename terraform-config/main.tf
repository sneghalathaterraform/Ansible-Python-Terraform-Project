resource "aws_key_pair" "deployer" {
  key_name   = "my-key"
  public_key = file(pathexpand("~/.ssh/id_ed25519.pub"))
}
# Security Group

resource "aws_security_group" "web_sg" {

  name = "web-sg"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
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


# Environment Names

locals {

  environments = [
    "dev",
    "stage",
    "prod"
  ]
}


# EC2 Instances

resource "aws_instance" "web" {

  count = 6

  ami           = "ami-0c02fb55956c7d316"

  instance_type = "t3.micro"
    key_name      = aws_key_pair.deployer.key_name

  security_groups = [
    aws_security_group.web_sg.name
  ]

  tags = {
    Name = "server-${count.index}"
  }
}