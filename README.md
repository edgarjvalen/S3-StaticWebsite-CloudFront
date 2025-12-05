# AWS Static Website with CloudFront CDN
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)

A Terraform infrastructure-as-code project that deploys a static website to AWS S3 and distributes it globally through CloudFront for optimal performance and security.

## Project Overview

This project demonstrates cloud infrastructure automation using Terraform to build a production-ready static website hosting solution on AWS. The infrastructure is fully defined as code, making it reproducible, version-controlled, and easy to maintain.

## Architecture

The solution implements a secure, scalable architecture using AWS managed services:

- **Amazon S3** - Object storage for website files with private bucket access
- **Amazon CloudFront** - Global Content Delivery Network (CDN) with edge caching
- **Origin Access Control (OAC)** - Secure authentication between CloudFront and S3 using AWS Signature v4
- **IAM Policy** - Fine-grained access control restricting S3 access to only the specific CloudFront distribution

## Key Features

**Security**
- Private S3 bucket with no public access
- CloudFront Origin Access Control for authenticated requests
- HTTPS-only access with automatic redirect
- Geo-restriction capabilities for content access control
- Least-privilege IAM policies

**Performance**
- Global CDN distribution with edge locations worldwide
- Configurable cache behaviors (TTL settings)
- Compressed content delivery
- IPv6 support

**Infrastructure as Code**
- Fully automated deployment using Terraform
- Version-controlled infrastructure
- Reproducible environments
- Easy teardown and recreation

## Technical Implementation

### Resources Created (8 total)

1. **S3 Bucket** - Stores static website files
2. **S3 Bucket Ownership Controls** - Enforces bucket owner control over all objects
3. **S3 Bucket Public Access Block** - Prevents accidental public exposure
4. **S3 Bucket Website Configuration** - Defines index and error documents
5. **S3 Bucket Policy** - Grants read-only access to CloudFront with conditional restrictions
6. **S3 Objects** - Uploads `index.html` and `error.html` to the bucket
7. **CloudFront Origin Access Control** - Creates secure identity for CloudFront-to-S3 authentication
8. **CloudFront Distribution** - Configures CDN with caching, SSL, and distribution settings

### Security Highlights

The architecture implements defense-in-depth security:
- S3 bucket is completely private with all public access blocked
- CloudFront uses Origin Access Control with IAM condition checking the source ARN
- Only the specific CloudFront distribution can access the S3 bucket
- All traffic is served over HTTPS with automatic HTTP-to-HTTPS redirect
- Optional geo-restrictions implemented for content access control

## Outputs

The Terraform configuration provides key information after deployment:
- **CloudFront Domain** - The URL where the website is accessible
- **Bucket Name** - The S3 bucket storing website content
- **Distribution ID** - Used for cache invalidation operations

## Project Structure

```
.
├── main.tf           # Primary infrastructure configuration
├── variables.tf      # Input variables for customization
├── outputs.tf        # Output values after deployment
├── index.html        # Website homepage
├── error.html        # Custom 404 error page
├── .gitignore        # Git exclusions for sensitive files
└── README.md         # Project documentation
```

## Skills Demonstrated

- **Infrastructure as Code** - Terraform for declarative infrastructure management
- **AWS Services** - S3, CloudFront, IAM policies, OAC
- **Cloud Security** - Private bucket access, least-privilege policies, HTTPS enforcement
- **Networking** - CDN configuration, edge locations, caching strategies
- **DevOps Practices** - Version control, reproducible infrastructure, automation

## Cost Optimization

The architecture leverages AWS Free Tier where applicable and uses cost-effective configurations:
- S3 Standard storage class for infrequent updates
- CloudFront regional edge caching
- No NAT gateways or EC2 instances required
- Pay-per-use pricing model with no upfront costs

## Future Enhancements

Potential additions to expand the project:
- Custom domain with Route53 DNS management
- SSL/TLS certificate provisioning with AWS Certificate Manager
- CI/CD pipeline with GitHub Actions or AWS CodePipeline
- Multi-environment setup (dev, staging, production)
- CloudWatch monitoring and alerting
- S3 versioning and lifecycle policies
- WAF integration for enhanced security

## Technologies Used

- **Terraform** - Infrastructure as Code tool
- **AWS (Amazon Web Services)** - Cloud provider
  - S3 (Simple Storage Service)
  - CloudFront
  - IAM (Identity and Access Management)
- **Git** - Version control