#!/bin/bash
# User data script for EC2 with Apache + metadata HTML

# Update and install Apache
yum update -y
yum install -y httpd -y
systemctl start httpd
systemctl enable httpd

# Get IMDSv2 token
TOKEN=$(curl -s -f -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

# Fetch metadata
local_ipv4=$(curl -s -f -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/local-ipv4)
az=$(curl -s -f -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/placement/availability-zone)
macid=$(curl -s -f -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/network/interfaces/macs/ | head -n 1)
vpc=$(curl -s -f -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/network/interfaces/macs/${macid}/vpc-id)
hostname_fqdn=$(hostname -f)

# Write HTML file
cat <<EOF > /var/www/html/index.html
<!doctype html>
<html lang="en" class="h-100">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Class 7 - Be A Man 1.1</title>
  <style>
    body { background: url("https://static.vecteezy.com/system/resources/previews/030/638/155/large_2x/flag-wallpaper-of-brazil-free-photo.jpg") no-repeat center center fixed;
           background-size: cover; color: #ffffff; font-family: Arial, sans-serif;
           text-align: center; margin: 0; padding: 0; }
    h1 { color: #ffffff; margin-top: 20px; }
    img { max-width: 75%; height: auto; border-radius: 8px;
          animation: tealPulse 3s infinite; transition: transform 0.3s ease; }
    img:hover { transform: scale(1.05); }
    .cards { display: flex; justify-content: center; gap: 20px; flex-wrap: wrap;
             margin: 30px auto; max-width: 90%; }
    .card { background: rgba(0,0,0,0.7); border-radius: 12px; padding: 20px 30px;
            flex: 1 1 300px; max-width: 500px; text-align: left;
            transition: transform 0.3s ease; }
    .card:hover { transform: scale(1.05); }
    .card h3 { margin-top: 0; color: #ffcc00; text-align: center; }
    .highlight { color: #00ffcc; }
    .red { color: #ff4444; }
    .yellow { color: #ffeb3b; }
    @keyframes tealPulse {
      0%,100% { box-shadow: 0 0 12px rgba(0,255,204,0.6), 0 0 24px rgba(0,255,204,0.4);}
      50% { box-shadow: 0 0 20px rgba(0,255,204,0.9), 0 0 40px rgba(0,255,204,0.7);}
    }
    @keyframes goldPulse {
      0%,100% { box-shadow: 0 0 12px rgba(255,215,0,0.6), 0 0 24px rgba(255,215,0,0.4);}
      50% { box-shadow: 0 0 20px rgba(255,215,0,0.9), 0 0 40px rgba(255,215,0,0.7);}
    }
    @keyframes redPulse {
      0%,100% { box-shadow: 0 0 12px rgba(255,50,50,0.6), 0 0 24px rgba(255,50,50,0.4);}
      50% { box-shadow: 0 0 20px rgba(255,50,50,0.9), 0 0 40px rgba(255,50,50,0.7);}
    }
    .aws-card { animation: goldPulse 3s infinite; }
    .deliverables-card { animation: redPulse 3s infinite; }
  </style>
</head>
<body>
  <h1>Class 7 - Be A Man 1.1</h1>
  <a href="https://www.sothebysrealty.com/eng/sales/detail/180-l-4339-75gq5y/estrada-bertioga-guaruja-sp-11446-001">
    <img src="https://img-v2.gtsstatic.net/reno/imagereader.aspx?url=https%3A%2F%2Fm.sothebysrealty.com%2F1103i215%2Fc6qe5mn9xpvsmka6fsy05mndm4i215&w=3840&q=75&option=N&permitphotoenlargement=false&fallbackimageurl=https://www.sothebysrealty.com/resources/siteresources/commonresources/images/nophoto/no_image_new.png" 
         alt="Sao Paulo, Brazil">
  </a>
  <div class="cards">
    <div class="card aws-card">
      <h3>AWS Instance Details</h3>
      <p><b>Instance Name:</b> <span class="highlight">$hostname_fqdn</span></p>
      <p><b>Instance Private IP Address:</b> <span class="highlight">$local_ipv4</span></p>
      <p><b>Availability Zone:</b> <span class="highlight">$az</span></p>
      <p><b>Virtual Private Cloud (VPC):</b> <span class="highlight">$vpc</span></p>
    </div>
    <div class="card deliverables-card">
      <h3>Task Deliverables</h3>
      <p><b>Gratitude:</b> <span class="red">I, T.I.Q.S, thank Darth Malgus Theo WAF and John Sweeney, for teaching me about EC2s in AWS.</span></p>
      <p><b>Motivation:</b> <span class="red">One step closer to escaping Keisha!</span></p>
      <p><b>Goal:</b> <span class="red">With this class, I will net \$300,000 per year!</span></p>
      <p><b>Next Objective:</b> <span class="yellow">Be A Man 1.2</span></p>
    </div>
  </div>
</body>
</html>
EOF
