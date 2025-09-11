# 🚀 Be A Man 1.1 — Custom Webserver on AWS EC2

![AWS](https://img.shields.io/badge/Cloud-AWS-orange?logo=amazon-aws&logoColor=white)
![EC2](https://img.shields.io/badge/Service-EC2-blue?logo=amazon-aws&logoColor=white)
![Apache](https://img.shields.io/badge/WebServer-Apache-red?logo=apache&logoColor=white)
![HTML](https://img.shields.io/badge/Frontend-HTML5-green?logo=html5&logoColor=white)
![Status](https://img.shields.io/badge/Challenge-1.1-success?logo=github)

This guide walks you through creating a **custom webserver** hosted on an AWS EC2 instance.  
Follow each step carefully and you’ll have your own running webserver serving your custom HTML.

---

## 📘 Task

### HW - Be A Man Challenge 1.1 (10 pts)  

- Must be in a **GitHub repo link**  
- Customize your web server to display the following:  

  ```plaintext
  “I, <insert name here>, thank Theo and <insert group leader name here>, for teaching me about EC2s in AWS. One step closer to escaping Keisha!
  With this class, I will net <insert dollar amount> per year!”
  ```

- Include a picture of the **destination you will go to after making your cloud money**.  

---

## 1️⃣ Create a Security Group

- Log into the **AWS Console**

- Go to the **EC2 Dashboard**

- In the search bar, type **“security group”**

  ![search-security-group](/Screenshots/search-security-groups.jpg)

- Open **Security Groups** in a new tab

- On the right-hand side, click the orange button **Create security group**

  ![create-security-group](/Screenshots/create-security-group.jpg)

### Security Group Details

- **Name:** `be-a-man-1.1`
- **Description:** `be-a-man-1.1`
- **VPC:** Default (leave as default VPC)

### Inbound Rules

| Type  | Protocol | Port Range | Source       | Description |
|-------|----------|------------|--------------|-------------|
| HTTP  | TCP      | 80         | Anywhere (0.0.0.0/0) | `webserver` (or `internet` / `HTTP`) |

  ![security-group-details-pt1](/Screenshots/security-group-details-pt1.jpg)

> ⚠️ Outbound rules: **Skip this section entirely**  

### Tags (Optional)

- **Key:** `name`  
- **Value:** `be-a-man-1.1`  

Click **Create security group**.

  ![security-group-details-pt2](/Screenshots/security-group-details-pt2.jpg)
  ![security-group-completed](/Screenshots/security-group-completed.jpg)
  ![security-group-results](/Screenshots/security-group-results.jpg)

---

## 2️⃣ Launch an EC2 Instance

- Return to the **EC2 Dashboard**
- Click **Launch instance** (open in a new tab)

  ![launch-instance](/Screenshots/launch-instance.jpg)

### Instance Details

- **Name:** `aws-be-a-man-1.1`
- **Application and OS Image (AMI):** Leave as default (Amazon Linux 2 recommended)

  ![launch-instance-details-pt1](/Screenshots/launch-instance-details-pt1.jpg)

- **Instance Type:** Leave as default (`t3.micro` for free tier)

  ![launch-instance-details-pt2](/Screenshots/launch-instance-details-pt2.jpg)

- **Key Pair (login):** Click **Create new key pair** (save the `.pem` file safely)

   ![create-key-pair](/Screenshots/create-key-pair.jpg)
   ![key-pair-complete](/Screenshots/key-pair-complete.jpg)

### Network Settings

- **Network:** Default VPC  
- **Subnet:** Default (No preference – Default subnet availability zone)  
- **Auto-assign Public IP:** Enabled  
- **Firewall (Security Groups):** Select **Existing Security Group** → choose **`aws-be-a-man-1.1`**

### Storage

- Default: 1x `8` GiB `gp3`

![launch-instance-details-pt3](/Screenshots/launch-instance-details-pt3.jpg)

---

## 3️⃣ Add User Data (Custom Script)

1. Expand the **Advanced Details** section  
2. Scroll to **User data (optional)**  
3. Paste in your **custom script** (the shell script you’ve written for Apache + HTML)  

Example:

```shell
#!/bin/bash
# User data script for EC2 with Apache + metadata HTML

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
      <p><b>Goal:</b> <span class="red">With this class, I will net 300,000 per year!</span></p>
      <p><b>Next Objective:</b> <span class="yellow">Be A Man 1.2</span></p>
    </div>
  </div>
</body>
</html>
EOF
```

Click **Launch instance** on the right-hand side.

  ![launch-instance-details-pt4](/Screenshots/launch-instance-details-pt4.jpg)

---

## 4️⃣ Verify Your Instance

- You should see a green banner:  
   **“Successfully initiated launch to instance ID (i-xxxxxxxxxxxxx)”**

  ![launch-instance-complete](/Screenshots/launch-instance-complete.jpg)

- Click the **Instance ID** link

- In the **Instance Summary**, locate **Public DNS** and copy the value

  ![instance-summary-details](/Screenshots/instance-summary-details.jpg)

---

## 5️⃣ Access Your Webserver

- Open a new browser tab  
- Visit:  

   ```plaintext
   http://<your-public-dns>
   ```

- 🎉 Be A Man 1.1 - WebServer
  ![aws-be-a-man-1.1.jpg](/Screenshots/be-a-man-1.1.jpg)

---

## ✅ Notes

- Use the **.pem key pair** for SSH access if you need to log into the instance.  
- You can replace `/var/www/html/index.html` with your own **HTML/CSS/JS** files to customize your webserver.  
- Always stop or terminate instances you no longer need to avoid unnecessary AWS costs.  

---

## 🛠️ Troubleshooting

If your webserver doesn’t load:

1. **Security Group Rules**
   - Make sure inbound rules allow **HTTP (port 80)** from `0.0.0.0/0`.  
   - Double-check you attached the **correct security group** (`be-a-man-1.1`) to your instance.

2. **Instance State**
   - Verify the instance is in a **running** state in the EC2 Dashboard.  
   - Confirm it has a **Public IPv4 address** assigned.

3. **Apache Service**
   - SSH into the instance and check if Apache is running:  

     ```bash
     sudo systemctl status httpd
     ```

   - If not running, start it manually:  

     ```bash
     sudo systemctl start httpd
     ```

4. **User Data Script**
   - Review the cloud-init logs to see if the script executed properly:  

     ```bash
     cat /var/log/cloud-init-output.log
     ```

5. **Firewall or Browser Issues**
   - Ensure no local firewall or corporate proxy is blocking port 80.  
   - Test with both the **Public IPv4** and the **Public DNS name** in your browser.

6. **Check File Content**
   - Confirm the HTML file exists and isn’t empty:  

     ```bash
     cat /var/www/html/index.html
     ```

> 💡 If all else fails, terminate the instance and **re-launch** with the same steps to ensure your configuration is applied cleanly.

---

## 📝 Summary

This guide walked through creating a **custom webserver** on AWS EC2 from scratch.  
You:  

- Created a **security group** (`be-a-man-1.1`) with inbound HTTP (port 80).  
- Launched an **EC2 instance** (`aws-be-a-man-1.1`) using default Amazon Linux 2 settings.  
- Added a **user data script** to install Apache, enable the service, and serve a custom HTML page.  
- Verified the instance and retrieved its **Public DNS** to access the webserver.  
- Learned how to **customize HTML content**, including adding your own gratitude message and destination image.  
- Included a **troubleshooting checklist** to solve common issues (security group rules, Apache service, cloud-init logs, etc.).  

👉 Completing this challenge means you’ve built and customized a **live webserver in the cloud**,  a key step in the **Be A Man 1.1 journey**.

---

## ✍️ Authors & Acknowledgments

- **Author:** T.I.Q.S.
- **Group Leader:** John Sweeney
