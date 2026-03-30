# Day 3 — Deploying Your First Server with Terraform

**30-Day Terraform Challenge** · Chapter 2 (single server + web server sections)

## What you get on AWS

- One **EC2** instance (`t2.micro` by default) in the **default VPC**
- **Security group** allowing **inbound TCP** on `server_port` (default **8080**)
- **Amazon Linux 2023** + **httpd** via **user data**
- **Outputs:** public IP and URL — verify in browser, then **destroy**

## Commands

```powershell
cd terraform-challenge-day3
copy terraform.tfvars.example terraform.tfvars   # optional edits
terraform init
terraform plan
terraform apply
```

Open the **`url`** output: `http://<public-ip>:8080`

```powershell
terraform destroy
```

## Free Tier

Use **`t2.micro`** in **`us-east-1`**; tear down when finished.

## Architecture (diagram for submission)

- Region → default VPC → public subnet → EC2 + SG → Internet Gateway (default VPC)

## Next

**`terraform-challenge-day4`** — variables everywhere + clustered ASG + ALB.
