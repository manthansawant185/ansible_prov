output "aws_ansible_controller_ip" {
  description = "Public IP of the Ansible Controller instance"
  value = {
    public_ip  = aws_instance.aws_ansible_controller.public_ip
    private_ip = aws_instance.aws_ansible_controller.private_ip
  }
}

output "aws_ansible_client1_ip" {
  description = "Public IP of the Ansible Client 1 instance"
  value = {
    public_ip  = aws_instance.aws_ansible_client1.public_ip
    private_ip = aws_instance.aws_ansible_client1.private_ip
  }
}

output "aws_ansible_client2_ip" {
  description = "Public IP of the Ansible Client 2 instance"
  value = {
    public_ip  = aws_instance.aws_ansible_client2.public_ip
    private_ip = aws_instance.aws_ansible_client2.private_ip
  }
}

output "aws_ansible_client3_ip" {
  description = "Public IP of the Ansible Client 3 instance"
  value = {
    public_ip  = aws_instance.aws_ansible_client3.public_ip
    private_ip = aws_instance.aws_ansible_client3.private_ip
  }
}
