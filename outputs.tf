output "master_public_ip" {
  value = aws_instance.ansible_host_instance.public_ip
}

output "slave_public_ips" {
  value = aws_instance.ansible_slave_instance[*].public_ip
}

output "slave_private_ips" {
  value = aws_instance.ansible_slave_instance[*].private_ip
}
