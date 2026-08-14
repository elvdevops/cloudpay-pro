###############################################################
# Cluster
###############################################################

output "cluster_arn" {

  description = "MSK Cluster ARN"

  value = aws_msk_cluster.this.arn

}

output "cluster_name" {

  description = "MSK Cluster Name"

  value = aws_msk_cluster.this.cluster_name

}

output "bootstrap_brokers_tls" {

  description = "TLS Bootstrap Brokers"

  value = aws_msk_cluster.this.bootstrap_brokers_tls

}

output "bootstrap_brokers_sasl_iam" {

  description = "IAM SASL Bootstrap Brokers"

  value = aws_msk_cluster.this.bootstrap_brokers_sasl_iam

}

output "zookeeper_connect_string" {

  description = "ZooKeeper Connect String"

  value = aws_msk_cluster.this.zookeeper_connect_string

}

output "current_version" {

  description = "Current Cluster Version"

  value = aws_msk_cluster.this.current_version

}
