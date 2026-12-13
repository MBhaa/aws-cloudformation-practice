# AWS CloudFormation Practice
My practice templates from the AWS re/Start course.
## Templates
- my-first-vpc.yaml: VPC, 2 public subnets, internet gateway, web server
- my-vpc-v2.yaml: version 2, adds 2 private subnets
## How to deploy
aws cloudformation deploy --template-file my-first-vpc.yaml --stack-name my-first-vpc
## What I learned
- Creation order and dependencies (!Ref, DependsOn)
- Subnetting without overlap