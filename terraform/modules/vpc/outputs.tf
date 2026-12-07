output "vpc_id" {
  description = "Identifiant du VPC principal"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Liste des IDs des sous-réseaux publics (Tier 1 - Load Balancer)"
  value       = aws_subnet.public[*].id
}

output "private_app_subnet_ids" {
  description = "Liste des IDs des sous-réseaux privés applicatifs (Tier 2 - API)"
  value       = aws_subnet.private_app[*].id
}

output "private_db_subnet_ids" {
  description = "Liste des IDs des sous-réseaux privés base de données (Tier 3 - RDS)"
  value       = aws_subnet.private_db[*].id
}