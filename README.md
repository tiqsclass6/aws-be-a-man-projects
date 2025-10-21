# Be A Man Projects — Challenges

![AWS](https://img.shields.io/badge/Cloud-AWS-orange?logo=amazon-aws&logoColor=white)
![EC2](https://img.shields.io/badge/Service-EC2-blue?logo=amazon-aws&logoColor=white)
![Apache](https://img.shields.io/badge/WebServer-Apache-red?logo=apache&logoColor=white)
![HTML](https://img.shields.io/badge/Frontend-HTML5-green?logo=html5&logoColor=white)
![Git](https://img.shields.io/badge/Git-Branching-yellow?logo=git&logoColor=white)

![Status 1.1](https://img.shields.io/badge/Challenge-1.1-success?logo=github)
![Status 1.2](https://img.shields.io/badge/Challenge-1.2-success?logo=github)
![Status 3.1](https://img.shields.io/badge/Challenge-3.1-in--progress?logo=github)
![Status 3.2](https://img.shields.io/badge/Challenge-3.2-in--progress?logo=github)
![Status 4.1](https://img.shields.io/badge/Challenge-4.1-active?logo=github)

This repository contains multiple **Be A Man challenges (1.1, 1.2, 3.1, 3.2, and 4.1)**.
Each challenge is tracked in its own branch with unique deliverables and tasks.

---

## [🌐 Branch: Be A Man 1.1](https://github.com/tiqsclass6/aws-be-a-man-projects/tree/be-a-man-1.1)

### Purpose

* Deploy a **custom webserver** on AWS EC2
* Create a security group with inbound HTTP
* Launch an EC2 instance (`aws-be-a-man-1.1`)
* Use a user data script to:

  * Install Apache
  * Fetch EC2 metadata
  * Serve a custom HTML page

### Tasker 1

### HW - Be A Man Challenge 1.1 (10 pts)

* Must be in a GitHub repo link

* Customize the web server to say:

  ```plaintext
  “I, <insert name here>, thank Theo and <insert group leader name here>,
  for teaching me about EC2s in AWS. One step closer to escaping Keisha!
  With this class, I will net <insert dollar amount> per year!”
  ```

* Include a picture of the **destination you will go to after making your cloud money**

---

## [🌐 Branch: Be A Man 1.2](https://github.com/tiqsclass6/aws-be-a-man-projects/tree/be-a-man-1.2)

### Repurpose

* Build on **Be A Man 1.1**
* Connect to the **running EC2 instance** via SSH
* Use **Vim** to edit `/var/www/html/index.html`
* Add additional deliverables (wife, yacht, motivation)

### Tasker 2

### HW - Be A Man Challenge 1.2 (10 pts)

* Must be in a GitHub repo link

* Modify the currently running web server from 1.1 to add:

  ```plaintext
  "I found my wife on a party yacht in <insert location here>! 
  Her name is <insert name here>!"
  ```

* Include a picture of the **woman you will have 5 sons by after making your cloud money**

---

## [🌐 Branch: Be A Man 3.1](https://github.com/tiqsclass6/aws-be-a-man-projects/tree/be-a-man-3.1)

### HW - Be A Man Challenge 3.1 (10 pts)

* **Must be in a GitHub repo link**
* Using **Git Bash** or **Command**, point the command line to “see” only your **Desktop**.
* From there, **list the folder + subfolder contents** of:

  * **Windows:** `scripts_chocolatey`
* **Take a screenshot** of your terminal output and **upload** it to your repo.

---

## [🌐 Branch: Be A Man 3.2](https://github.com/tiqsclass6/aws-be-a-man-projects/tree/be-a-man-3.2)

### HW - Be A Man Challenge 3.2 (10 pts)

* **Must be in a GitHub repo link**
* Create a **walkthrough of how to complete a git merge request** (Pull Request), including:

  * Step-by-step instructions
  * **Screenshots** of:

    * The opened PR
    * The successful merge
    * The updated content on `main`

---

## [🌐 Branch: Be A Man 4.1](https://github.com/tiqsclass6/aws-be-a-man-projects/tree/be-a-man-4.1)

### Tasker 4

### HW - Be A Man Challenge 4.1 (15 pts)

* Must be in a GitHub repo link
* Include:
  * **Terraform files** for VPC, subnets, firewall rules, and VMs
  * **Custom startup scripts** for each region
  * **Screenshots** of successful `terraform apply` and running instances
* Demonstrate region-specific firewall access (e.g., `Iowa → São Paulo → Tokyo` path)
* Web server must display:
  * Personalized **message**, **mascot**, and **dream home image**
* Showcase working **VPC connectivity and secure access path**

---

## 📝 Summary

Through these challenges, you will learn how to:

* Launch and configure a **custom webserver** on AWS EC2
* Serve personalized content through Apache and HTML
* Connect to a live instance and update it in real time
* Troubleshoot AWS instances with security groups, Apache service, and logs
* Build confidence in maintaining a **live cloud service**
* Scale infrastructure using multi-region Terraform deployments
* Perform Git operations including listing, branching, and pull requests
* Practice Git merge workflows with pull requests and screenshots
* **Automate and secure infrastructure** using Terraform for multi-region design

👉 Completing these tasks is the **next step in the Be A Man journey** toward mastering cloud automation.

---

## ✍️ Authors & Acknowledgments

* **Author:** T.I.Q.S.
* **Group Leader:** John Sweeney
