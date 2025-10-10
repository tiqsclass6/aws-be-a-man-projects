#!/bin/bash
# Use this for your user data (script from top to bottom)
# install httpd (Linux 2 version)
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd

# Get the IMDSv2 token
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

# Background the curl requests
curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/local-ipv4 &> /tmp/local_ipv4 &
curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/placement/availability-zone &> /tmp/az &
curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/network/interfaces/macs/ &> /tmp/macid &
wait

macid=$(cat /tmp/macid)
local_ipv4=$(cat /tmp/local_ipv4)
az=$(cat /tmp/az)
vpc=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/network/interfaces/macs/${macid}/vpc-id)

echo "
<!doctype html>
<html lang="en" class="h-100">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Be A Man - 3.2</title>
  <style>
    :root{
      /* Colombian flag colors */
      --col-yellow:#FCD116;
      --col-blue:#0033A0;
      --col-red:#CE1126;

      /* Layout */
      --max-w: 1100px;
      --gap: 24px;
      --radius: 12px;
    }

    /* Base */
    *{ box-sizing: border-box; }
    body{
      margin:0;
      color:#fff;
      font-family:Arial, sans-serif;
      text-align:center;
      background:
        url("https://static.vecteezy.com/system/resources/previews/003/334/870/large_2x/wallpaper-by-colombia-flag-and-waving-flag-by-fabric-free-photo.jpg")
        no-repeat center / cover fixed;
    }
    h1{ margin:20px 0; }

    /* Generic container & responsive grid */
    .container{
      max-width:var(--max-w);
      margin:0 auto;
      padding:0 16px;
    }
    .grid-2{
      display:grid;
      grid-template-columns:repeat(2, minmax(280px, 1fr));
      gap:var(--gap);
      align-items:start;
    }
    @media (max-width:820px){
      .grid-2{ grid-template-columns:1fr; }
    }

    /* Image frames (consistent size) */
    .image-frame{
      width:100%;
      aspect-ratio:16/9;            /* same proportions for both images */
      border-radius:var(--radius);
      overflow:hidden;
      animation:flagCycle 4s infinite; /* red -> yellow -> blue -> red */
    }
    .image-frame img{
      width:100%;
      height:100%;
      object-fit:cover;
      display:block;
      transition:transform .25s ease;
    }
    .image-frame:hover img{ transform:scale(1.04); }

    /* Cards */
    .card{
      text-align:left;
      background:rgba(0,0,0,.7);
      border-radius:var(--radius);
      padding:20px 28px;
      transition:transform .25s ease;
    }
    .card:hover{ transform:translateY(-3px); }
    .card h3{
      margin:6px 0 14px;
      text-align:center;
      color:var(--col-yellow);
    }

    /* Glows */
    .aws-card{
      box-shadow:0 0 14px rgba(206,17,38,.7), 0 0 34px rgba(206,17,38,.5);   /* red */
    }
    .deliverables-card{
      box-shadow:0 0 14px rgba(0,51,160,.7), 0 0 34px rgba(0,51,160,.5);     /* blue */
    }

    /* Text helpers */
    .highlight{ color:#00ffcc; }
    .red{ color:var(--col-red); }
    .yellow{ color:var(--col-yellow); }
    .blue{ color:var(--col-blue); }

    /* Image glow animation */
    @keyframes flagCycle{
      0%   { box-shadow:0 0 20px rgba(206,17,38,.65), 0 0 26px rgba(206,17,38,.45);} /* red */
      33%  { box-shadow:0 0 20px rgba(252,209,22,.65), 0 0 26px rgba(252,209,22,.45);} /* yellow */
      66%  { box-shadow:0 0 20px rgba(0,51,160,.65), 0 0 26px rgba(0,51,160,.45);}    /* blue */
      100% { box-shadow:0 0 20px rgba(206,17,38,.65), 0 0 26px rgba(206,17,38,.45);}  /* red */
    }

    /* Respect reduced motion preferences */
    @media (prefers-reduced-motion: reduce){
      .image-frame{ animation:none; }
      .image-frame img, .card{ transition:none; }
    }
  </style>
</head>
<body>
  <h1>Be A Man - 3.2</h1>

  <!-- Standalone images -->
  <section class="container grid-2" aria-label="Feature images">
    <div class="image-frame">
      <img src="https://cf.bstatic.com/xdata/images/hotel/max1024x768/538631911.jpg?k=4e45d8ccb1b9d182d3ebbcc18aa1a458a8a36a24eaa5f2a5e5e4ecea1bfab46a&o=&hp=1"
           alt="Santa Marta, Colombia seaside resort at dusk">
    </div>
    <div class="image-frame">
      <img src="https://www.attinc.com/wp-content/uploads/2014/09/AdobeStock_573814977_Editorial_Use_Only-Large.jpeg"
           alt="F-35 aircraft engine on display">
    </div>
  </section>

  <!-- Cards -->
  <section class="container grid-2" aria-label="Details">
    <div class="card aws-card">
      <h3>AWS Instance Details</h3>
      <p><b>Instance Name: <span class="highlight">$hostname_fqdn</span></b></p>
      <p><b>Instance Private IP Address: <span class="highlight">$local_ipv4</span></b></p>
      <p><b>Availability Zone: <span class="highlight">$az</span></b></p>
      <p><b>Virtual Private Cloud (VPC): <span class="highlight">$vpc</span></b></p>
    </div>

    <div class="card deliverables-card">
      <h3>Task Deliverables</h3>
      <p><b>Nickname: <span class="yellow">T.I.Q.S.</span></b></p>
      <p><b>Desired Salary: <span class="yellow">500,000 USD</span></b></p>
      <p><b>Happy Place: <span class="blue">Santa Marta, Colombia</span></b></p>
      <p><b>Favorite Hobby: <span class="red">Building F-35 Aircraft Engines</span></b></p>
    </div>
  </section>
</body>
</html>
" > /var/www/html/index.html

# Clean up the temp files
rm -f /tmp/local_ipv4 /tmp/az /tmp/macid
