output "vpc_id" { value = aws_vpc.myapp_vpc.id }
output "subnet_id" { value = aws_subnet.myapp_subnet_1.id }
output "route_table_id" { value = aws_route_table.myapp_rt.id }
output "instance_id" { value = aws_instance.myapp_server.id }
output "public_ip" { value = aws_instance.myapp_server.public_ip }
