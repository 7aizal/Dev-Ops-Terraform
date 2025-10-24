#!/bin/bash
set -euxo pipefail

# Update and install dependencies
yum update -y
yum install -y amazon-efs-utils nfs-utils awscli

# Mount EFS
mkdir -p /mnt/efs
mount -t efs ${efs_id}:/ /mnt/efs

# Persist mount
echo "${efs_id}:/ /mnt/efs efs defaults,_netdev 0 0" >> /etc/fstab

# Configure WordPress environment variables
cat <<EOF >> /etc/environment
DB_NAME=${db_name}
DB_USER=${db_username}
DB_PASSWORD=${db_password}
DB_HOST=${db_host}
DOMAIN_NAME=${DOMAIN_NAME}
WP_ADMIN_USER=${demo_username}
WP_ADMIN_PASS=${demo_password}
WP_ADMIN_EMAIL=${demo_email}
EOF
