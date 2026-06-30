output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.private[*].id
}

output "internet_gateway_id" {
  value = aws_internet_gateway.igw.id
}

output "eip_nat" {
  value = aws_eip.nat[*].id
}

output "route_table_private" {
  value = aws_route_table.private.id
}

output "route_private_nat" {
  value = aws_route.private_nat[*].id
}

output "route_table_association_public" {
  value = aws_route_table_association.public[*].id
}

output "vpc_cidr" {
  value = aws_vpc.main.cidr_block
}