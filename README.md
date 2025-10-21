# 🌎  Be A Man 4.1 - Windows Public Jumpbox and Linux Private WebServers

![AWS](https://img.shields.io/badge/AWS-VPC-orange?style=flat-square)
![EC2](https://img.shields.io/badge/EC2-Instances-blue?style=flat-square)
![Windows](https://img.shields.io/badge/Bastion-Host-lightgrey?style=flat-square)
![Linux](https://img.shields.io/badge/Linux-WebServers-green?style=flat-square)
![Networking](https://img.shields.io/badge/Networking-MultiAZ-yellow?style=flat-square)
![Automation](https://img.shields.io/badge/Scripts-brazil--colombia--peru.sh-red?style=flat-square)
![Validation](https://img.shields.io/badge/Verification-SSH%20%26%20HTTP%20Success-brightgreen?style=flat-square)
![Cleanup](https://img.shields.io/badge/Teardown-VPC%20%26%20Resources-critical?style=flat-square)

This guide walks you step-by-step through creating, configuring, and verifying a secure multi-AZ environment **entirely from the AWS Console**.

![diagram.png](/Screenshots/diagram.png)

---

## 📦 Project Task

**Submission must include a public GitHub repository link.**

### 🎯 Objective

Create a multi-AZ environment in AWS **using the AWS Console**:

- Build a **VPC** in your preferred region with **at least 3 Availability Zones (AZs)**.
- Launch **one Windows bastion host** in a **public subnet**.
- Launch **one Linux web server per AZ**, each in a **separate private subnet**.
- Each Linux web server must serve a web page with **unique text** and **a different image**.

---

### 🏗️ Architecture Requirements

- **VPC**: 1× public subnet + **3× private subnets** (one per AZ)
- **Internet Gateway** attached; **NAT Gateway** for private instances to reach the internet for package installs
- **Security Groups**:
  - **Bastion SG**: Allow **RDP (3389)** from *your IP only*; allow egress to private subnets
  - **Web SG**: Allow **SSH (22)** and **HTTP (80)** **only from the bastion SG**
- **EC2 Instances**:
  - **Windows Server** (bastion) with a public IP
  - **3× Linux servers** (private IPs only), one per AZ

---

### 🖥️ Content Requirements (Linux Web Pages)

Each Linux web server must:

- Display its **Availability Zone** (e.g., using instance metadata)
- Show **unique text** describing the server
- Include a **different image** per server  
  *(You can store images in your repo under `/assets` and reference them using raw GitHub URLs or upload them directly to each instance.)*

---

## ✅ Prerequisites

- Active AWS account
- Region with at least **three AZs** (e.g., `us-east-1`)
- Your **public IP address** for the Windows’s RDP access
- A **key pair** created in **EC2 → Key Pairs**
- Three **Amazon Linux 2023 WebServer**

---

## 🗂️ Project Structure

This project includes a `README.md` file, user data scripts for Linux instances, and a collection of screenshots documenting each step. The structure is as follows:

```plaintext
.BE-A-MAN-4.1
├── Screenshots
|   ├── be-a-man-4.1-key-pair-copy.jpg
|   ├── be-a-man-4.1-ssh.jpg
|   ├── be-a-man-4.1.jpg
|   ├── be-a-man-powershell-console.jpg
|   ├── create-ec2-instance-pt1.jpg
|   ├── create-ec2-instance-pt2.jpg
|   ├── create-ec2-instance-pt3.jpg
|   ├── create-ec2-instance-pt4.jpg
|   ├── create-ec2-instance-pt5.jpg
|   ├── create-ec2-instance-pt6.jpg
|   ├── create-ec2-instance-pt7.jpg
|   ├── create-ec2-instance-pt8.jpg
|   ├── create-ec2-instance-pt9.jpg
|   ├── create-ec2-instance-pt10.jpg
|   ├── create-ec2-instance-pt11.jpg
|   ├── create-ec2-instance-pt12.jpg
|   ├── create-ec2-instance-pt13.jpg
|   ├── create-ec2-instance-pt14.jpg
|   ├── create-key-pair-pt1.jpg
|   ├── create-key-pair-pt2.jpg
|   ├── create-security-group-pt1.1.jpg
|   ├── create-security-group-pt1.jpg
|   ├── create-security-group-pt2.jpg
|   ├── create-security-group-pt3.jpg
|   ├── create-security-group-pt4.jpg
|   ├── create-security-group-pt5.jpg
|   ├── create-security-group-pt6.jpg
|   ├── create-vpc-pt1.jpg
|   ├── create-vpc-pt2.jpg
|   ├── create-vpc-pt3.jpg
|   ├── create-vpc-pt4.jpg
|   ├── create-vpc-pt5.jpg
|   ├── create-vpc-pt6.jpg
|   ├── create-vpc-pt7.jpg
|   ├── create-vpc-pt8.jpg
|   ├── release-elastic-ips-pt1.jpg
|   ├── release-elastic-ips-pt2.jpg
|   ├── release-elastic-ips-pt3.jpg
|   ├── route-table-verify-pt1.jpg
|   ├── route-table-verify-pt2.jpg
|   ├── route-table-verify-pt3.jpg
|   ├── route-table-verify-pt4.jpg
|   ├── terminate-ec2-instances-pt1.jpg
|   ├── terminate-ec2-instances-pt2.jpg
|   ├── terminate-ec2-instances-pt3.jpg
|   ├── terminate-nat-gateways-pt1.jpg
|   ├── terminate-nat-gateways-pt2.jpg
|   ├── terminate-nat-gateways-pt3.jpg
|   ├── terminate-security-groups-pt1.jpg
|   ├── terminate-security-groups-pt2.jpg
|   ├── terminate-security-groups-pt3.jpg
|   ├── terminate-vpc-pt1.jpg
|   ├── terminate-vpc-pt2.jpg
|   ├── terminate-vpc-pt3.jpg
|   ├── windows-connect-pt1.jpg
|   ├── windows-connect-pt2.jpg
|   ├── windows-connect-pt3.jpg
|   ├── windows-connect-pt4.jpg
|   ├── windows-connect-pt5.jpg
|   ├── windows-connect-pt6.jpg
|   ├── windows-connect-pt7.jpg
|   ├── windows-connect-pt8.jpg
|   ├── windows-connect-pt9.jpg
|   ├── windows-connect-pt10.jpg
|   ├── windows-connect-pt11.jpg
|   ├── windows-connect-pt12.jpg
├── 1-brazil.sh         # Brazilian Linux WebServer in AZ us-east-1a.
├── 2-colombia.sh       # Colombian Linux WebServer in AZ us-east-1b.
├── 3-peru.sh           # Peruvian Linux WebServer in AZ us-east-1b.
├── README.md           # The main guide (this file).
```

---

## 🗺️ Network Design

### 📘 T.I.Q.S. VPC Documentation

```plaintext

VPC Details:
=======================
Name:    be-a-man-4.1-vpc
Region:  N. Virginia (us-east-1)
AZs:     us-east-1a, us-east-1b, us-east-1c


VPC CIDR: 10.230.0.0/16
=======================
1a. Public Subnet CIDR (for Windows:)               10.230.1.0/24 / us-east-1a
1b. Public Subnet CIDR (for the VPC Console ONLY:)  10.230.2.0/24 / us-east-1b
1c. Public Subnet CIDR (for the VPC Console ONLY:)  10.230.3.0/24 / us-east-1c

2a. Private Subnet CIDR (for Brazil WebServer:)     10.230.11.0/24 / us-east-1a
2b. Private Subnet CIDR (for Colombia WebServer:)   10.230.12.0/24 / us-east-1b
2c. Private Subnet CIDR (for Peru WebServer:)       10.230.13.0/24 / us-east-1c

```

---

## ⚙️ Step 1 – Create the VPC

1. Go to **VPC → Your VPCs → Create VPC**
  ![create-vpc-pt1.jpg](/Screenshots/create-vpc-pt1.jpg)
  ![create-vpc-pt2.jpg](/Screenshots/create-vpc-pt2.jpg)

2. Choose **VPC and more**

3. Enter:
   - **Name:** `be-a-man-4.1`
   - **IPv4 CIDR:** `10.230.0.0/16`
     ![create-vpc-pt3.jpg](/Screenshots/create-vpc-pt3.jpg)
   - **Number of AZs:** `3`
   - **Number of public subnets:** `3`
   - **Number of private subnets:** `3`
     ![create-vpc-pt4.jpg](/Screenshots/create-vpc-pt4.jpg)
   - **NAT gateways:** `1 per AZ`
     ![create-vpc-pt5.jpg](/Screenshots/create-vpc-pt5.jpg)

4. VPC Endpoints: **None**

5. DNS options:
   - **Enable DNS hostnames:** *Checked*
   - **Enable DNS support:** *Checked*

6. Click **Create VPC**
   ![create-vpc-pt6.jpg](/Screenshots/create-vpc-pt6.jpg)
   ![create-vpc-pt7.jpg](/Screenshots/create-vpc-pt7.jpg)
   ![create-vpc-pt8.jpg](/Screenshots/create-vpc-pt8.jpg)

### AWS automatically provisions

- **3 public subnets** `(each in a unique AZ)`
- **3 private subnets** `(each in a unique AZ)`
- **Internet Gateway**
- **3 NAT Gateways and route tables** (`each in a unique AZ`) for outbound traffic

---

## 🧱 Step 2 – Configure Security Groups

### Create Public Security Group

1. Go to **EC2 → Security Groups → Create security group**

2. Name: `be-a-man-4.1-public-sg`

3. Description: `be-a-man-4.1-public-sg`

4. VPC: `be-a-man-4.1-vpc`

5. Inbound rules:
   - Type: **RDP (3389)** | Source: *My IP*

6. Description - optional: **RDP**
   ![create-security-group-pt1.jpg](/Screenshots/create-security-group-pt1.jpg)
   ![create-security-group-pt1.1.jpg](/Screenshots/create-security-group-pt1.1.jpg)

7. Click **Create security group**
   ![create-security-group-pt2.jpg](/Screenshots/create-security-group-pt2.jpg)
   ![create-security-group-pt3.jpg](/Screenshots/create-security-group-pt3.jpg)

### Create Private Security Group

1. Go to **EC2 → Security Groups → Create security group**

2. Name: `be-a-man-4.1-private-sg`

3. Description: `be-a-man-4.1-private-sg`

4. VPC: `be-a-man-4.1-vpc`

5. Inbound rules:
   - **SSH (22)** | Source: *be-a-man-4.1-public-sg*
   - **HTTP (80)** | Source: *be-a-man-4.1-public-sg*

6. Description - optional: **HTTP**
   ![create-security-group-pt4.jpg](/Screenshots/create-security-group-pt4.jpg)

7. Click **Create security group**
   ![create-security-group-pt2.jpg](/Screenshots/create-security-group-pt2.jpg)
   ![create-security-group-pt5.jpg](/Screenshots/create-security-group-pt5.jpg)
   ![create-security-group-pt6.jpg](/Screenshots/create-security-group-pt6.jpg)

---

## 💻 Step 3 – Launch the Public EC2 Instance (Windows Bastion Host)

1. Go to **EC2 → Launch Instance**
   ![create-ec2-instance-pt1.jpg](/Screenshots/create-ec2-instance-pt1.jpg)

2. Name: `be-a-man-4.1-windows`
   ![create-ec2-instance-pt2.jpg](/Screenshots/create-ec2-instance-pt2.jpg)

3. AMI: **Microsoft Windows Server 2025 Base**

4. Instance type: `t3.xlarge`
   ![create-ec2-instance-pt3.jpg](/Screenshots/create-ec2-instance-pt3.jpg)

5. Key pair: your existing key
   - Key pair name: `be-a-man-4.1-key`
   - Key pair type: **RSA**
   - Private key file format: **.pem**
   - Click **Create key pair**
      ![create-key-pair-pt1.jpg](/Screenshots/create-key-pair-pt1.jpg)
      ![create-key-pair-pt2.jpg](/Screenshots/create-key-pair-pt2.jpg)

6. Network settings:
   - Click **Edit**
   - VPC: `be-a-man-4.1-vpc`
   - Subnet: **be-a-man-4.1-subnet-public1-us-east-1a**
   - Auto-assign public IP: **Enabled**
   - Security group: **be-a-man-4.1-public-sg**

7. **Launch instance**
   ![create-ec2-instance-pt4.jpg](/Screenshots/create-ec2-instance-pt4.jpg)

---

## 🐧 Step 4 – Launch Three Private Linux Web Servers

Repeat this for each AZ.

1. **Launch Instance**

2. Name:
   - EC2 Instance Name 1: `be-a-man-4.1-linux-1a`
   - EC2 Instance Name 2: `be-a-man-4.1-linux-1b`
   - EC2 Instance Name 3: `be-a-man-4.1-linux-1c`
   ![create-ec2-instance-pt5.jpg](/Screenshots/create-ec2-instance-pt5.jpg)
   ![create-ec2-instance-pt10.jpg](/Screenshots/create-ec2-instance-pt10.jpg)
   ![create-ec2-instance-pt12.jpg](/Screenshots/create-ec2-instance-pt12.jpg)

3. AMI: **Amazon Linux 2023**

4. Instance type: `t3.micro`
   ![create-ec2-instance-pt6.jpg](/Screenshots/create-ec2-instance-pt6.jpg)

5. Key pair: `be-a-man-4.1-key`

6. Click Edit
   ![create-ec2-instance-pt7.jpg](/Screenshots/create-ec2-instance-pt7.jpg)

7. Network:
   - VPC: `be-a-man-4.1-vpc`
   - Subnet:
      - EC2 Instance 1: `be-a-man-4.1-subnet-private1-us-east-1a`
      - EC2 Instance 2: `be-a-man-4.1-subnet-private2-us-east-1b`
      - EC2 Instance 3: `be-a-man-4.1-subnet-private3-us-east-1c`
   - Auto-assign public IP: **Disabled**
   - Security group: **be-a-man-4.1-private-sg**
   ![create-ec2-instance-pt8.jpg](/Screenshots/create-ec2-instance-pt8.jpg)
   ![create-ec2-instance-pt11.jpg](/Screenshots/create-ec2-instance-pt11.jpg)
   ![create-ec2-instance-pt13.jpg](/Screenshots/create-ec2-instance-pt13.jpg)

8. Under **Advanced → User Data**, paste your custom scripts:

   - 🇧🇷 `1-brazil.sh`

      ```shell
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
      <title>Brazil - Be A Man 4.1</title>
      <style>
         body { background: url("https://static.vecteezy.com/system/resources/previews/030/638/155/large_2x/flag-wallpaper-of-brazil-free-photo.jpg") no-repeat center center fixed;
               background-size: cover; color: #ffffff; font-family: Arial, sans-serif;
               text-align: center; margin: 0; padding: 0; }
         h1 { color: #ffffff; margin-top: 20px; }
         img { max-width: 35%; height: auto; border-radius: 8px;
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
         .green { color: #7cfc00; }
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
      <h1>Brazil - Be A Man 4.1</h1>
      <img src="https://media.allure.com/photos/57a4ca2a9e3bb3db386b9c8b/master/pass/Lais_r.jpg" alt="Main Image">
      <div class="cards">
         <div class="card aws-card">
            <h3>AWS Instance Details</h3>
            <p><b>Instance Name: <span class="highlight">$hostname_fqdn</span></b></p>
            <p><b>Instance Private IP Address: <span class="highlight">$local_ipv4</span></b></p>
            <p><b>Availability Zone: <span class="highlight">$az</span></b></p>
            <p><b>Virtual Private Cloud (VPC): <span class="highlight">$vpc</span></b></p>
         </div>
         <div class="card deliverables-card">
            <h3>Profile Details</h3>
            <p><b>Country: <span class="green">Brazil</span></b></p>
            <p><b>Location: <span class="green">Sao Paulo</span></b></p>
            <p><b>Desired Income: <span class="green">500,000 USD</span></b></p>
         </div>
      </div>
      </body>
      </html>
      EOF
      ```

   - 🇨🇴 `2-colombia.sh`

      ```shell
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
      <title>Colombia - Be A Man 4.1</title>
      <style>
         body { background: url("https://static.vecteezy.com/system/resources/previews/030/638/155/large_2x/flag-wallpaper-of-brazil-free-photo.jpg") no-repeat center center fixed;
               background-size: cover; color: #ffffff; font-family: Arial, sans-serif;
               text-align: center; margin: 0; padding: 0; }
         h1 { color: #ffffff; margin-top: 20px; }
         img { max-width: 25%; height: auto; border-radius: 8px;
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
      <h1>Colombia - Be A Man 4.1</h1>
      <img src="https://pbs.twimg.com/media/GPABvBfXsAEnWNB.jpg" alt="Main Image">
      <div class="cards">
         <div class="card aws-card">
            <h3>AWS Instance Details</h3>
            <p><b>Instance Name: <span class="highlight">$hostname_fqdn</span></b></p>
            <p><b>Instance Private IP Address: <span class="highlight">$local_ipv4</span></b></p>
            <p><b>Availability Zone: <span class="highlight">$az</span></b></p>
            <p><b>Virtual Private Cloud (VPC): <span class="highlight">$vpc</span></b></p>
         </div>
         <div class="card deliverables-card">
            <h3>Profile Details</h3>
            <p><b>Country: <span class="yellow">Colombia</span></b></p>
            <p><b>Location: <span class="yellow">Santa Marta</span></b></p>
            <p><b>Desired Income: <span class="yellow">400,000 USD</span></b></p>
         </div>
      </div>
      </body>
      </html>
      EOF
      ```

   - 🇵🇪 `3-peru.sh`

      ```shell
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
      <title>Peru - Be A Man 4.1</title>
      <style>
         body { background: url("https://static.vecteezy.com/system/resources/previews/030/638/155/large_2x/flag-wallpaper-of-brazil-free-photo.jpg") no-repeat center center fixed;
               background-size: cover; color: #ffffff; font-family: Arial, sans-serif;
               text-align: center; margin: 0; padding: 0; }
         h1 { color: #ffffff; margin-top: 20px; }
         img { max-width: 35%; height: auto; border-radius: 8px;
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
         .crimson { color: #dc143c; }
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
      <h1>Peru - Be A Man 4.1</h1>
      <img src="https://scontent.fsan1-2.fna.fbcdn.net/v/t1.6435-9/87036238_1689572411196599_4529812289519353856_n.jpg?_nc_cat=107&ccb=1-7&_nc_sid=833d8c&_nc_ohc=zumdE6LfO1wQ7kNvwHAzyPw&_nc_oc=Adkp6-vScwv1u-i2N1w2QNCtrKGX5oic3aZsAKTohAfYT60TRhc0jVfMhfLziRJ2EOxYdGA2EC_cjtaSZC1GVh3p&_nc_zt=23&_nc_ht=scontent.fsan1-2.fna&_nc_gid=Ia_tZA834EVpeW7C66QNRw&oh=00_Afc80GIS2qcB8AhsJWkW2oHdjhknjxS0a7l_abhvkTuj9g&oe=6914DE13" alt="Main Image">
      <div class="cards">
         <div class="card aws-card">
            <h3>AWS Instance Details</h3>
            <p><b>Instance Name: <span class="highlight">$hostname_fqdn</span></b></p>
            <p><b>Instance Private IP Address: <span class="highlight">$local_ipv4</span></b></p>
            <p><b>Availability Zone: <span class="highlight">$az</span></b></p>
            <p><b>Virtual Private Cloud (VPC): <span class="highlight">$vpc</span></b></p>
         </div>
         <div class="card deliverables-card">
            <h3>Profile Details</h3>
            <p><b>Country: <span class="crimson">Peru</span></b></p>
            <p><b>Location: <span class="crimson">Lima</span></b></p>
            <p><b>Desired Income: <span class="crimson">500,000 USD</span></b></p>
         </div>
      </div>
      </body>
      </html>
      EOF
      ```

9. Launch all three instances.
   ![create-ec2-instance-pt9.jpg](/Screenshots/create-ec2-instance-pt9.jpg)
   ![create-ec2-instance-pt14.jpg](/Screenshots/create-ec2-instance-pt14.jpg)

---

## 🌐 Step 5 – Verify Routing and Connectivity

- From **VPC → Route Tables**, confirm:
  - **Public route table** routes `0.0.0.0/0` → **Internet Gateway**
  ![route-table-verify-pt1.jpg](/Screenshots/route-table-verify-pt1.jpg)
  
  - **Private route table** routes `0.0.0.0/0` → **NAT Gateway**
   ![route-table-verify-pt2.jpg](/Screenshots/route-table-verify-pt2.jpg)
   ![route-table-verify-pt3.jpg](/Screenshots/route-table-verify-pt3.jpg)
   ![route-table-verify-pt4.jpg](/Screenshots/route-table-verify-pt4.jpg)

---

## 🪟 Step 6 – Connect to Windows via RDP

1. In EC2, select your Windows instance → **Connect → RDP client**
   ![windows-connect-pt1.jpg](/Screenshots/windows-connect-pt1.jpg)

2. Download the RDP file
   ![windows-connect-pt2.jpg](/Screenshots/windows-connect-pt2.jpg)

3. Get your RDP Password
   ![windows-connect-pt3.jpg](/Screenshots/windows-connect-pt3.jpg)
   ![windows-connect-pt4.jpg](/Screenshots/windows-connect-pt4.jpg)

4. Upload your Key Pair and Decrypt the Password
   ![windows-connect-pt5.jpg](/Screenshots/windows-connect-pt5.jpg)
   ![windows-connect-pt6.jpg](/Screenshots/windows-connect-pt6.jpg)
   > NOTE: The username for the Windows RDP is `Administrator`

5. After successful decryption, copy your password
   ![windows-connect-pt7.jpg](/Screenshots/windows-connect-pt7.jpg)

6. Open your saved **Remote Desktop Connection** and click **Connect**
   ![windows-connect-pt8.jpg](/Screenshots/windows-connect-pt8.jpg)
   ![windows-connect-pt9.jpg](/Screenshots/windows-connect-pt9.jpg)

7. Paste your RDP password and click **Yes** to initialize the Windows RDP Connection
   ![windows-connect-pt10.jpg](/Screenshots/windows-connect-pt10.jpg)
   ![windows-connect-pt11.jpg](/Screenshots/windows-connect-pt11.jpg)

8. Confirm desktop loads.
   ![windows-connect-pt12.jpg](/Screenshots/windows-connect-pt12.jpg)

---

## 🔐 Step 7 – SSH into the Linux Servers (from Windows)

1. Open your **Bastion Host Windows File Explorer** and Navigate to:

   ```plaintext
   "C:\Users\Administrator\.ssh"
   ```

2. Open your **File Explorer on your Local Computer** and Navigate to:

   ```plaintext
   "C:\Users\computername\Downloads"
   ```
  
3. Copy your `be-a-man-4.1-key.pem` file from your **Downloads** folder on your *local computer* to the `.ssh` folder of the **Bastion Host Windows File Explorer**.

   ![be-a-man-4.1-key-pair-copy.jpg](/Screenshots/be-a-man-4.1-key-pair-copy.jpg)

4. In your Bastion Host Windows open **Powershell** and *Run As Administrator*.

   ![be-a-man-powershell-console.jpg](/Screenshots/be-a-man-powershell-console.jpg)

5. Test connectivity: *For all three (3) Linux EC2 Instances*

   ```powershell
   ssh -i be-a-man-4.1-key.pem ec2-user@<linux1-private-ip>
   ssh -i be-a-man-4.1-key.pem ec2-user@<linux2-private-ip>
   ssh -i be-a-man-4.1-key.pem ec2-user@<linux3-private-ip>
   ```

   ![be-a-man-4.1-ssh.jpg](/Screenshots/be-a-man-4.1-ssh.jpg)

6. Open **Edge** web browser and enter the Private IP addresses of all three (3) Linux EC2 Instances.

   ```plaintext
   http://<private-ip-linux1>
   http://<private-ip-linux2>
   http://<private-ip-linux3>
   ```

   ![be-a-man-4.1.jpg](/Screenshots/be-a-man-4.1.jpg)

---

## 🧹 Step 8 – Clean Up

1. Terminate all **Windows and Linux** EC2 instances
   ![terminate-ec2-instances-pt1.jpg](/Screenshots/terminate-ec2-instances-pt1.jpg)
   ![terminate-ec2-instances-pt2.jpg](/Screenshots/terminate-ec2-instances-pt2.jpg)
   ![terminate-ec2-instances-pt3.jpg](/Screenshots/terminate-ec2-instances-pt3.jpg)

2. Delete all three (3) **NAT Gateways**
   ![terminate-nat-gateways-pt1.jpg](/Screenshots/terminate-nat-gateways-pt1.jpg)
   ![terminate-nat-gateways-pt2.jpg](/Screenshots/terminate-nat-gateways-pt2.jpg)
   ![terminate-nat-gateways-pt3.jpg](/Screenshots/terminate-nat-gateways-pt3.jpg)

3. Release the Elastic IP addresses of all three (3) **NAT Gateways**
   ![release-elastic-ips-pt1.jpg](/Screenshots/release-elastic-ips-pt1.jpg)
   ![release-elastic-ips-pt2.jpg](/Screenshots/release-elastic-ips-pt2.jpg)
   ![release-elastic-ips-pt3.jpg](/Screenshots/release-elastic-ips-pt3.jpg)

4. Delete the following Security Groups:
   - `be-a-man-4.1-public-sg`
   - `be-a-man-4.1-private-sg`

   ![terminate-security-groups-pt1.jpg](/Screenshots/terminate-security-groups-pt1.jpg)
   ![terminate-security-groups-pt2.jpg](/Screenshots/terminate-security-groups-pt2.jpg)
   ![terminate-security-groups-pt3.jpg](/Screenshots/terminate-security-groups-pt3.jpg)

5. Delete `be-a-man-4.1-vpc`.
   ![terminate-vpc-pt1.jpg](/Screenshots/terminate-vpc-pt1.jpg)
   ![terminate-vpc-pt2.jpg](/Screenshots/terminate-vpc-pt2.jpg)
   ![terminate-vpc-pt3.jpg](/Screenshots/terminate-vpc-pt3.jpg)

> NOTE: Deleting the VPC will remove all routes, subnets, and the Internet Gateway (IGW).

---

## 🔧 Troubleshooting

If you encounter issues during setup, verification, or cleanup, here are some common problems and solutions:

**1. RDP Connection Fails:**

- Ensure your public IP is correctly added to the public security group's inbound rules for **RDP (port 3389)**.
- Verify the Windows instance is in a **Running** state and has a public IP assigned.
- If password decryption fails, confirm the key pair (`.pem` file) matches the one used during instance launch.

**2. SSH Connection from Windows Bastion Fails:**

- Confirm the .pem key file is copied to the correct path on the Windows bastion (e.g., `C:\Users\Administrator\.ssh)` and has proper permissions **(read-only for Administrator).**
- Use the private IP of the Linux instances in the SSH command.
- Ensure the private security group allows **SSH (port 22)** from the public security group.
- If **Permission denied (publickey)**, try running `chmod 400 be-a-man-4.1-key.pem` if testing locally, or recreate the key pair.

**3. Web Pages Not Loading on Linux Instances:**

- SSH into the Linux instance and check if Apache is running:

   ```bash
   systemctl status httpd
   ```

> NOTE: Restart if needed: systemctl restart httpd.

- Verify the user data script executed successfully by checking `/var/log/cloud-init-output.log` for errors.
- Ensure the private security group allows **HTTP (port 80)** from the public security group.
- If metadata fetch fails in the script, confirm *IMDSv2* is accessible and the instance has outbound internet access via NAT Gateway.

**4. NAT Gateway or Routing Issues:**

- Check route tables: Public subnets should route to the Internet Gateway; Private subnets to NAT Gateways.
- If outbound traffic from private instances fails, ensure NAT Gateways are in a **Available** state and have Elastic IPs allocated.
- Wait 5-10 minutes after creation for resources to fully provision.

**5. Cleanup Errors (e.g., Cannot Delete VPC):**

- Ensure all dependent resources are terminated: **EC2 instances, NAT Gateways, Elastic IPs, and security groups**.
- If a resource is in use, check for hidden dependencies like network interfaces or endpoints.
- Use the AWS Console's **Resource map** in VPC to identify lingering items.

---

## ✍️ Authors & Acknowledgments

- **Author:** T.I.Q.S.
- **Group Leader:** John Sweeney
