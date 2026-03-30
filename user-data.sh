#!/bin/bash
set -euo pipefail
dnf install -y httpd
systemctl enable httpd
cat > /var/www/html/index.html << 'HTMLEOF'
<!DOCTYPE html><html><head><title>Day 3</title></head>
<body><h1>Hello from Terraform Day 3</h1><p>Amazon Linux 2023 + httpd</p></body></html>
HTMLEOF
sed -i 's/^Listen 80/Listen ${server_port}/' /etc/httpd/conf/httpd.conf
systemctl restart httpd
