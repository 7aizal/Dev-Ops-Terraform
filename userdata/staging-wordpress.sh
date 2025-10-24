#!/bin/bash
set -euxo pipefail

# Update and install dependencies
yum update -y
yum install -y httpd php php-mysqlnd amazon-efs-utils awscli unzip

# Mount EFS for wp-content
mkdir -p /var/www/html/wp-content
mount -t efs ${efs_id}:/ /var/www/html/wp-content

# Download WordPress
cd /tmp
curl -O https://wordpress.org/latest.zip
unzip latest.zip
mv wordpress/* /var/www/html/

# Set permissions
chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html

# Start web service
systemctl enable httpd
systemctl start httpd
