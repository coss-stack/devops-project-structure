resource "aws_instance" "jenkins" {

  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = aws_subnet.public1.id

  key_name = var.key_name

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  tags = {
    Name = "Jenkins-Server"
  }
}

resource "aws_instance" "app" {

  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = aws_subnet.public2.id

  key_name = var.key_name

  vpc_security_group_ids = [
    aws_security_group.web_sg.id
  ]

  tags = {
    Name = "App-Server"
  }
}
