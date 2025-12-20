data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = [var.ami_search_criteria.owner]

  filter {
    name   = "name"
    values = [var.ami_search_criteria.name_pattern]
  }

  filter {
    name   = "architecture"
    values = [var.ami_search_criteria.architecture]
  }

  filter {
    name   = "virtualization-type"
    values = [var.ami_search_criteria.virtualization_type]
  }
}

resource "aws_instance" "instance_1" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.instances.id]
  subnet_id              = data.aws_subnets.default_subnet.ids[0]
  user_data              = <<-EOF
              #!/bin/bash
              echo "Hello, World 1" > index.html
              python3 -m http.server 8080 &
              EOF
}

resource "aws_instance" "instance_2" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.instances.id]
  user_data              = <<-EOF
              #!/bin/bash
              echo "Hello, World 2" > index.html
              python3 -m http.server 8080 &
              EOF
}
