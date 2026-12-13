# ==============================================================================
# Multi-Cloud Hub-and-Spoke Networking (Azure / AWS / GCP)
# ==============================================================================

<p align="center">
  <img src="https://img.shields.io/badge/Multi--Cloud-Azure%20%7C%20AWS%20%7C%20GCP-00D2FF?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Terraform-Networking-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Connectivity-ExpressRoute%20%26%20TGW-10B981?style=for-the-badge" />
</p>

Enterprise **Multi-Cloud Hub-and-Spoke Networking** architecture spanning Azure, AWS, and GCP — featuring VNet/VPC peering, AWS Transit Gateway, ExpressRoute/VPN/Direct Connect patterns, Private Endpoints, Private DNS zones, and cross-cloud connectivity validation scripts.

---

## Multi-Cloud Topology

```mermaid
graph TD
    OnPrem["On-Premises Datacenter"] -->|ExpressRoute / Direct Connect| AzHub["Azure Hub VNet (10.0.0.0/16)"]
    OnPrem -->|Direct Connect / VPN| AwsTGW["AWS Transit Gateway (10.10.0.0/16)"]

    AzHub <-->|IPsec BGP / S2S VPN| AwsTGW
    AzHub <-->|VNet Peering| AzSpoke1["Azure Prod Spoke (10.1.0.0/16)"]
    AzHub <-->|VNet Peering| AzSpoke2["Azure App Spoke (10.2.0.0/16)"]

    AwsTGW <-->|VPC Attachment| AwsSpoke1["AWS App VPC (10.11.0.0/16)"]
    AwsTGW <-->|VPC Attachment| AwsSpoke2["AWS Data VPC (10.12.0.0/16)"]
```

---

## Repository Structure

```text
multicloud-hub-spoke-networking/
├── main.tf                         # Multi-cloud Hub VNet & Private DNS baseline
├── variables.tf                    # CIDR blocks & region variables
├── terraform.tfvars.example        # Sample non-secret configuration
├── .gitignore                      # Excludes .tfstate, .terraform/, *.tfvars
├── scripts/
│   └── validate-connectivity.ps1   # Cross-cloud DNS & TCP port reachability check
└── README.md
```

---

## Quick Start

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform validate
terraform plan -out=tfplan
```
