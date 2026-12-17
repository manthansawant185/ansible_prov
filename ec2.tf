resource "aws_instance" "aws_ansible_controller" {
  subnet_id                   = aws_subnet.anible_subnet.id
  ami                         = "ami-0b536f690ea18620e"
  instance_type               = "t3.micro"
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.ansible_sg.id]
  key_name                    = "linux-all-key-pair"
  depends_on                  = [aws_instance.aws_ansible_client1, aws_instance.aws_ansible_client2, aws_instance.aws_ansible_client3]

  user_data = <<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo yum install ansible -y
              sudo yum install sshpass -y
              sudo useradd -m ansible
              mkdir -p /home/ansible/.ssh
              sudo echo "ansible:111" | sudo chpasswd
              sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
              echo "ansible ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/ansible
              sudo systemctl restart sshd
              sudo usermod -aG wheel ansible
              sudo -u ansible ssh-keygen -t ed25519 -N "" -f /home/ansible/.ssh/id_ed25519
              sudo chown -R ansible:ansible /home/ansible/.ssh
              sudo chmod 600 /home/ansible/.ssh/id_ed25519
              sudo chmod  700 /home/ansible/.ssh
              for i in {1..30}; do
              sudo -u ansible sshpass -p "111" ssh-copy-id \
              -i /home/ansible/.ssh/id_ed25519.pub \
              -o StrictHostKeyChecking=accept-new \
              ansible@${aws_instance.aws_ansible_client2.private_ip} && break
              sleep 10
              done 
              for i in {1..30}; do
              sudo -u ansible sshpass -p "111" ssh-copy-id \
              -i /home/ansible/.ssh/id_ed25519.pub \
              -o StrictHostKeyChecking=accept-new \
              ansible@${aws_instance.aws_ansible_client3.private_ip} && break
              sleep 10
              done
              for i in {1..30}; do
              sudo -u ansible sshpass -p "111" ssh-copy-id \
              -i /home/ansible/.ssh/id_ed25519.pub \
              -o StrictHostKeyChecking=accept-new \
              ansible@${aws_instance.aws_ansible_client1.private_ip} && break
              sleep 10
              done
              mkdir -p /home/ansible
              echo "[client]" > /home/ansible/hosts
              echo "${aws_instance.aws_ansible_client1.private_ip} ansible_user=ansible" >> /home/ansible/hosts
              echo "${aws_instance.aws_ansible_client2.private_ip} ansible_user=ansible" >> /home/ansible/hosts
              echo "${aws_instance.aws_ansible_client3.private_ip} ansible_user=ansible" >> /home/ansible/hosts
              echo "[web]" >> /home/ansible/hosts
              echo "${aws_instance.aws_ansible_client1.private_ip} ansible_user=ansible" >> /home/ansible/hosts
              echo "[dev]" >> /home/ansible/hosts
              echo "${aws_instance.aws_ansible_client2.private_ip} ansible_user=ansible" >> /home/ansible/hosts
              echo "${aws_instance.aws_ansible_client3.private_ip} ansible_user=ansible" >> /home/ansible/hosts
              EOF

  tags = {
    Name = "ansible_controller_node"
  }
}

resource "aws_instance" "aws_ansible_client1" {
  subnet_id                   = aws_subnet.anible_subnet.id
  ami                         = "ami-0b536f690ea18620e"
  instance_type               = "t3.micro"
  key_name                    = "linux-all-key-pair"
  vpc_security_group_ids      = [aws_security_group.ansible_sg.id]
  associate_public_ip_address = true
  user_data                   = <<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo useradd -m ansible
              sudo echo "ansible:111" | sudo chpasswd
              sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
              echo "ansible ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/ansible
              mkdir -p /home/ansible/.ssh
              chmod 700 /home/ansible/.ssh
              sudo chown -R ansible:ansible /home/ansible/.ssh
              sudo systemctl restart sshd
              sudo usermod -aG wheel ansible
              EOF

  tags = {
    Name = "ansible_managed_node1"
  }

}

resource "aws_instance" "aws_ansible_client2" {
  subnet_id                   = aws_subnet.anible_subnet.id
  ami                         = "ami-0b536f690ea18620e"
  instance_type               = "t3.micro"
  key_name                    = "linux-all-key-pair"
  vpc_security_group_ids      = [aws_security_group.ansible_sg.id]
  associate_public_ip_address = true
  user_data                   = <<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo useradd -m ansible
              sudo echo "ansible:111" | sudo chpasswd
              sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
              echo "ansible ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/ansible
              mkdir -p /home/ansible/.ssh
              chmod 700 /home/ansible/.ssh
              sudo chown -R ansible:ansible /home/ansible/.ssh
              sudo systemctl restart sshd
              sudo usermod -aG wheel ansible
              EOF

  tags = {
    Name = "ansible_managed_node2"
  }

}

resource "aws_instance" "aws_ansible_client3" {
  subnet_id                   = aws_subnet.anible_subnet.id
  ami                         = "ami-0b536f690ea18620e"
  instance_type               = "t3.micro"
  key_name                    = "linux-all-key-pair"
  vpc_security_group_ids      = [aws_security_group.ansible_sg.id]
  associate_public_ip_address = true
  user_data                   = <<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo useradd -m ansible
              sudo echo "ansible:111" | sudo chpasswd
              sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
              echo "ansible ALL=(ALL) NOPASSWD:ALL" | sudo tee /etc/sudoers.d/ansible
              mkdir -p /home/ansible/.ssh
              chmod 700 /home/ansible/.ssh
              sudo chown -R ansible:ansible /home/ansible/.ssh
              sudo systemctl restart sshd
              sudo usermod -aG wheel ansible
              EOF

  tags = {
    Name = "ansible_managed_node3"
  }

}
