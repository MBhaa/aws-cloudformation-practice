#!/bin/bash
# Launch one web server in ANY Region.
# Usage: ./launch-web.sh us-east-1
# The AMI ID is looked up for the Region, so it never fails with "AMI not found".

region="${1:-us-east-1}"
instance_type="t3.micro"

# 1. Get the newest Amazon Linux 2023 AMI ID for THIS Region
ami_id=$(aws ssm get-parameters \
  --names /aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64 \
  --region "$region" --query "Parameters[0].Value" --output text)
echo "Region: $region  AMI: $ami_id"

# 2. Write the user data script into a file
cat > userdata.sh <<'UD'
#!/bin/bash
dnf install -y httpd
echo "<h1>Launched by my script</h1>" > /var/www/html/index.html
systemctl enable --now httpd
whoami > /tmp/who-ran-me.txt
UD

# 3. Launch the instance in the default VPC of this Region
aws ec2 run-instances \
  --region "$region" \
  --image-id "$ami_id" \
  --instance-type "$instance_type" \
  --user-data file://userdata.sh \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=script-web}]" \
  --query "Instances[0].InstanceId" --output text
