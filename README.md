# 🚀 Be A Man 1.2 — Custom Webserver on AWS EC2

![AWS](https://img.shields.io/badge/Cloud-AWS-orange?logo=amazon-aws&logoColor=white)
![EC2](https://img.shields.io/badge/Service-EC2-blue?logo=amazon-aws&logoColor=white)
![Apache](https://img.shields.io/badge/WebServer-Apache-red?logo=apache&logoColor=white)
![HTML](https://img.shields.io/badge/Frontend-HTML5-green?logo=html5&logoColor=white)
![Status](https://img.shields.io/badge/Challenge-1.2-silver?logo=github)

This guide walks you through creating a **custom webserver** hosted on an AWS EC2 instance.  
Follow each step carefully and you’ll have your own running webserver serving your custom HTML.

---

## 📘 Task

### HW - Be A Man Challenge 1.2 (10 pts)  

- Must be in a **GitHub repo link**  
- Modify currently running web server from 1.1 to add the following lines:  

  ```plaintext
  "I found my wife on a party yacht in *insert location here*! Her name is *insert name here*!"
  Include a picture of the woman you will have 5 sons by after making your cloud money”
  ```

---

## 1️⃣ Create a Security Group

1. Log into the **AWS Console**
2. Go to the **EC2 Dashboard**
3. In the search bar, type **“security group”**

   ![search-security-group](/Screenshots/search-security-groups.jpg)

4. Open **Security Groups** in a new tab

5. On the right-hand side, click the orange button **Create security group**

   ![create-security-group](/Screenshots/create-security-group.jpg)

### Security Group Details

- **Name:** `be-a-man-1.2`  
- **Description:** `be-a-man-1.2`  
- **VPC:** Default (leave as default VPC)  

### Inbound Rules

| Type | Protocol | Port Range | Source | Description |
|------|----------|------------|--------|-------------|
| HTTP | TCP      | 80         | Anywhere (0.0.0.0/0) | `webserver` (or `internet` / `HTTP`) |

![security-group-details-pt1](/Screenshots/security-group-details-pt1.jpg)

> ⚠️ Outbound rules: **Skip this section entirely**

### Tags (Optional)

- **Key:** `name`  
- **Value:** `be-a-man-1.2`

Click **Create security group**.

![security-group-details-pt2](/Screenshots/security-group-details-pt2.jpg)  
![security-group-completed](/Screenshots/security-group-completed.jpg)  
![security-group-results](/Screenshots/security-group-results.jpg)

---

## 2️⃣ Launch an EC2 Instance

1. Return to the **EC2 Dashboard**  
2. Click **Launch instance** (open in a new tab)

   ![launch-instance](/Screenshots/launch-instance.jpg)

### Instance Details

- **Name:** `aws-be-a-man-1.2`  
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
- **Firewall (Security Groups):** Select **Existing Security Group** → choose **`be-a-man-1.2`**

### Storage

- Default: `1 x 8 GiB gp3`

![launch-instance-details-pt3](/Screenshots/launch-instance-details-pt3.jpg)

---

## 3️⃣ Add User Data (Custom Script)

1. Expand the **Advanced Details** section  
2. Scroll to **User data (optional)**  
3. Paste in your **custom script** (Apache + HTML)

`Brazil.sh`: (First Be A Man 1.1)

```bash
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
      <p><b>Goal:</b> <span class="red">With this class, I will net $300,000 per year!</span></p>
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

1. Open a new browser tab  
2. Visit:  

   ```plaintext
   http://<your-public-dns>
   ```

3. 🎉 **Class 7 - Be A Man 1.1 - WebServer**

   ![aws-be-a-man-1.1.jpg](/Screenshots/be-a-man-1.1.jpg)

---

## 6️⃣ Update Your Webserver (Modify HTML Content)

Sometimes you need to **update the HTML** of your running webserver without creating a new instance.

  ![edit-security-groups](/Screenshots/edit-security-groups.jpg)

1. **Edit your security group** and add **SSH (port 22)** to inbound rules.  
   - **Type:** `SSH`
   - **Protocol:** `TCP`
   - **Port Range:** `22`
   - **Source:** `0.0.0.0/0`
   - **Description:** `SSH`

    ![edit-inbound-rules](/Screenshots/edit-inbound-rules.jpg)

2. Go to your **Instance details** in the AWS Console.
   - Click **Connect**
   - Leave settings as default and click **Connect** again

    ![ec2-instance-console1](/Screenshots/ec2-instance-console1.jpg)
    ![ec2-instance-console2](/Screenshots/ec2-instance-console2.jpg)

3. The Linux console will open. Type:  

   ```bash
   sudo vim /var/www/html/index.html
   ```

   ![sudo-vim-ec2-instance](/Screenshots/sudo-vim-ec2-instance.jpg)

4. Press `i` to enter INSERT mode and replace the previous HTML script with your **new HTML script**.

```html
<!doctype html>
<html lang="en" class="h-100">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Class 7 - Be A Man 1.2</title>
  <style>
    body {
      background: url("https://static.vecteezy.com/system/resources/previews/030/638/155/large_2x/flag-wallpaper-of-brazil-free-photo.jpg") no-repeat center center fixed;
      background-size: cover;
      color: #ffffff;
      font-family: Arial, sans-serif;
      text-align: center;
      margin: 0;
      padding: 0;
    }
    h1 {
      color: #ffffff;
      margin-top: 20px;
    }
    img {
      max-width: 75%;
      height: auto;
      border-radius: 8px;
      animation: tealPulse 3s infinite;
      transition: transform 0.3s ease;
    }
    img:hover {
      transform: scale(1.05);
    }
    .cards {
      display: flex;
      justify-content: center;
      gap: 20px;
      flex-wrap: wrap;
      margin: 30px auto;
      max-width: 90%;
    }
    .card {
      background: rgba(0,0,0,0.7);
      border-radius: 12px;
      padding: 20px 30px;
      flex: 1 1 300px;
      max-width: 500px;
      text-align: left;
      transition: transform 0.3s ease;
    }
    .card:hover {
      transform: scale(1.05);
    }
    .card h3 {
      margin-top: 0;
      color: #ffcc00;
      text-align: center;
    }
    .highlight { color: #00ffcc; }
    .red { color: #ff4444; }
    .yellow { color: #ffeb3b; }

    @keyframes tealPulse {
      0%, 100% { box-shadow: 0 0 12px rgba(0,255,204,0.6), 0 0 24px rgba(0,255,204,0.4); }
      50% { box-shadow: 0 0 20px rgba(0,255,204,0.9), 0 0 40px rgba(0,255,204,0.7); }
    }
    @keyframes goldPulse {
      0%, 100% { box-shadow: 0 0 12px rgba(255,215,0,0.6), 0 0 24px rgba(255,215,0,0.4); }
      50% { box-shadow: 0 0 20px rgba(255,215,0,0.9), 0 0 40px rgba(255,215,0,0.7); }
    }
    @keyframes redPulse {
      0%, 100% { box-shadow: 0 0 12px rgba(255,50,50,0.6), 0 0 24px rgba(255,50,50,0.4); }
      50% { box-shadow: 0 0 20px rgba(255,50,50,0.9), 0 0 40px rgba(255,50,50,0.7); }
    }

    .aws-card { animation: goldPulse 3s infinite; }
    .deliverables-card { animation: redPulse 3s infinite; }
  </style>
</head>
<body>
  <h1>Class 7 - Be A Man 1.2</h1>

  <img src="https://i.pinimg.com/736x/e5/56/67/e5566725cc651f4a14ed54088bfd0e55.jpg" alt="Rio de Janeiro, Brazil">

  <div class="cards">
    <div class="card aws-card">
      <h3>AWS Instance Details</h3>
      <p><b>Instance Name: <span class="highlight">$hostname_fqdn</span></b></p>
      <p><b>Instance Private IP Address: <span class="highlight">$local_ipv4</span></b></p>
      <p><b>Availability Zone: <span class="highlight">$az</span></b></p>
      <p><b>Virtual Private Cloud (VPC): <span class="highlight">$vpc</span></b></p>
    </div>

    <div class="card deliverables-card">
      <h3>Task Deliverables</h3>
      <p><b>Gratitude: <span class="red">I found my future wife on a party yacht in Rio de Janeiro, Brazil!</span></b></p>
      <p><b>Motivation: <span class="red">Her name is Camila Queiroz!</span></b></p>
      <p><b>Next Objective: <span class="yellow">Be A Man 2</span></b></p>
    </div>
  </div>
</body>
</html>
```

   ![sudo-vim-update-html](/Screenshots/sudo-vim-update-html.jpg)

1. When done, press `Esc` then type:  

   ```bash
   :wq
   ```

1. Go back to your WebServer tab and refresh the page.
1. 🎉 **Class 7 - Be A Man 1.2 - WebServer**

   ![be-a-man-1.2.jpg](/Screenshots/be-a-man-1.2.jpg)

---

## ✅ Notes

- Use the **.pem key pair** for SSH access if you need to log into the instance.  
- You can replace `/var/www/html/index.html` with your own HTML/CSS/JS files.  
- Always stop or terminate instances you no longer need to avoid AWS costs.  

---

## 🛠️ Troubleshooting

If your webserver doesn’t load:

1. **Security Group Rules**  
   - Inbound rules must allow HTTP (port 80) from `0.0.0.0/0`.  
   - Ensure you attached the correct SG (`be-a-man-1.1`).  

2. **Instance State**  
   - Check that the instance is running and has a Public IPv4.  

3. **Apache Service**  

   ```bash
   sudo systemctl status httpd
   sudo systemctl start httpd
   ```

4. **User Data Script**  

   ```bash
   cat /var/log/cloud-init-output.log
   ```

5. **Firewall/Browser**  
   - Ensure nothing blocks port 80 locally.  
   - Try both Public IPv4 and DNS.  

6. **File Content**  

   ```bash
   cat /var/www/html/index.html
   ```

💡 If all else fails, terminate the instance and **relaunch** with these steps.

---

## 📝 Summary

This guide showed how to build and update a **custom webserver** on AWS EC2:  

- **Be A Man 1.1**
  - Create a security group (`be-a-man-1.1`)  
  - Launch an instance (`aws-be-a-man-1.1`)  
  - Add a user data script to install Apache + HTML  
  - Verify and access via Public DNS  
  - Customize HTML content with a gratitude message and destination image  

- **Be A Man 1.2**
  - Update the running EC2 webserver using SSH and Vim  
  - Replace the original HTML with new deliverables (wife, yacht, motivation, next objective)  
  - Refresh the page to confirm changes are live  

- **General Skills**
  - Troubleshoot using security group rules, Apache service status, and cloud-init logs  
  - Maintain and update a live webserver instead of only deploying once  

👉 Completing these challenges means you’ve not only built but also **maintained and customized a live webserver in the cloud** — essential skills in the **Be A Man journey**.  

---

## ✍️ Authors & Acknowledgments

- **Author:** T.I.Q.S.  
- **Group Leader:** John Sweeney
