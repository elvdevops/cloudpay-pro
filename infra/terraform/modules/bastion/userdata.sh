#!/bin/bash

dnf update -y

dnf install -y \
    git \
    unzip \
    jq \
    htop \
    amazon-cloudwatch-agent

systemctl enable amazon-cloudwatch-agent

systemctl start amazon-cloudwatch-agent

echo "CloudPay Bastion Ready" > /etc/motd
