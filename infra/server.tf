resource "aws_instance" "myapp_server" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.myapp_subnet_1.id
  vpc_security_group_ids      = [aws_security_group.myapp_sg.id]
  associate_public_ip_address = true
  key_name                    = aws_key_pair.ssh_key.key_name
  user_data                   = file("${path.module}/entry-script.sh")
  user_data_replace_on_change = true
  tags                        = { Name = "${var.env_prefix}-ec2-instance" }
}
