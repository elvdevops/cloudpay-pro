output "alb_sg" {
  value = aws_security_group.alb.id
}

output "bastion_sg" {
  value = aws_security_group.bastion.id
}

output "eks_cluster_sg" {
  value = aws_security_group.eks_cluster.id
}

output "eks_nodes_sg" {
  value = aws_security_group.eks_nodes.id
}

output "rds_sg" {
  value = aws_security_group.rds.id
}

output "redis_sg" {
  value = aws_security_group.redis.id
}

output "msk_sg" {
  value = aws_security_group.msk.id
}
