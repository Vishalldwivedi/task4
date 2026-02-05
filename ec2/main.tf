resource "aws_instance" "strapi" {
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_name
  vpc_security_group_ids = [var.sg_id]

  user_data = <<EOF
#!/bin/bash
sudo apt update -y
sudo apt install docker.io -y
sudo systemctl start docker

docker run -d \
  -p 1337:1337 \
  --name strapi \
  naskio/strapi
EOF
}

output "instance_id" {
  value = aws_instance.strapi.id
}
