#!/bin/bash
dnf install -y nginx

HOSTNAME=$(hostname -f)
TOKEN=$(curl -X PUT -H "X-aws-ec2-metadata-token-ttl-seconds: 21600" -s http://169.254.169.254/latest/api/token)
PUBLIC_IP=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/public-ipv4)

cat > /usr/share/nginx/html/index.html <<HTML
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My AWS Web Server</title>
<style>
* { box-sizing: border-box; }
body {
    margin: 0;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #eef2f7;
    font-family: Arial, sans-serif;
    color: #243247;
}
.card {
    width: 90%;
    max-width: 680px;
    background: white;
    padding: 45px;
    border-radius: 18px;
    box-shadow: 0 12px 35px rgba(0,0,0,0.09);
    text-align: center;
}
.tag {
    color: #1676c5;
    font-size: 13px;
    font-weight: bold;
    letter-spacing: 2px;
}
h1 { font-size: 32px; margin: 18px 0 10px; }
.name { color: #1676c5; font-size: 25px; font-weight: bold; }
.description { color: #64748b; line-height: 1.7; }
.details {
    margin-top: 28px;
    padding: 20px;
    background: #f3f7fb;
    border-radius: 12px;
    text-align: left;
    line-height: 2;
    overflow-wrap: anywhere;
}
.success {
    margin-top: 25px;
    color: #16834a;
    font-weight: bold;
}
footer { margin-top: 28px; color: #94a3b8; font-size: 12px; }
</style>
</head>
<body>
<div class="card">
    <div class="tag">CLOUD COMPUTING PROJECT</div>
    <h1>Welcome to My AWS Web Server</h1>
    <div class="name">Tehreem Mubashar</div>
    <p class="description">Successfully deployed and hosted on Amazon EC2 using Terraform.</p>
    <div class="details">
        <strong>Public IP:</strong> $PUBLIC_IP<br>
        <strong>Instance Hostname:</strong> $HOSTNAME
    </div>
    <div class="success">✓ Nginx Web Server Running Successfully</div>
    <footer>Powered by AWS EC2 &amp; Terraform</footer>
</div>
</body>
</html>
HTML

systemctl enable --now nginx
