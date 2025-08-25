provider "aws" {
  region = "us-east-1"  # Set your preferred region
}

resource "aws_instance" "web" {
  ami           = "ami-0c55b159cbfafe1f0"  # Amazon Linux 2 example AMI
  instance_type = "t3.micro"

  tags = {
    Name = "example-instance"
  }
}

output "instance_ip" {
  value = aws_instance.web.public_ip
}

