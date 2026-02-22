#!/bin/bash
# Install nginx
amazon-linux-extras enable nginx1
yum install -y nginx

# Start nginx
systemctl enable nginx
systemctl start nginx

# Wait a few seconds
sleep 10

# Pull website from S3
aws s3 cp s3://${bucket_name}/index.html /usr/share/nginx/html/index.html
echo "<h1>Hello from: $(hostname -f)</h1>" >> /usr/share/nginx/html/index.html
