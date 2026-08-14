###############################################################
# Instance
###############################################################

output "instance_id" {

  description = "Bastion Instance ID"

  value = aws_instance.bastion.id

}

output "private_ip" {

  description = "Private IP"

  value = aws_instance.bastion.private_ip

}

output "public_ip" {

  description = "Public IP"

  value = aws_instance.bastion.public_ip

}

output "availability_zone" {

  description = "Availability Zone"

  value = aws_instance.bastion.availability_zone

}

###############################################################
# Elastic IP
###############################################################

output "elastic_ip" {

  description = "Elastic IP"

  value = try(
    aws_eip.bastion[0].public_ip,
    null
  )

}
