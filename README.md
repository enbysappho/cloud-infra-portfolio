# Huawei Cloud infrastructure as code (Terraform)

![terraform-checks](https://github.com/enbysappho/cloud-infra-portfolio/actions/workflows/terraform.yml/badge.svg)

Reusable Terraform modules for the networking and compute services I first
built by hand in the Huawei Cloud console during my Cloud Computing Technology
course (VPC, security groups, ECS, EIP, ELB, VPC peering). This repo turns that
manual work into reviewable, repeatable code with CI and secret scanning.

## Status (read this first)
| Item | State |
|---|---|
| Modules written (network, compute, eip, elb, peering) | done |
| CI: `terraform fmt`, `validate`, `tflint`, `gitleaks` on every push | configured |
| `terraform apply` against a real account | **not yet recorded**; see `docs/verification.md` |
| VPN module (region-to-region) | planned |
| Remote state backend (OBS) | planned |

## Architecture

```
 VPC A 192.168.0.0/16                      VPC B 10.0.0.0/16
+---------------------------+  peering   +----------------------+
| subnet 192.168.0.0/24     |<---------->| subnet 10.0.0.0/24   |
|  dev-web-1   dev-web-2    |  (routes   |  dev-peer-1          |
|     \          /          |  both ways)|                      |
|   shared ELB :8881 -> :8889          |  +----------------------+
|   security group: 22, icmp, 8889     |
|   from 100.125.0.0/16 (LB health)    |
+---------------------------+
```

## Layout
| Path | Purpose |
|---|---|
| `modules/network` | VPC, subnet, security group |
| `modules/compute` | ECS from a public image + key pair |
| `modules/eip` | Elastic IP + association |
| `modules/elb` | Shared load balancer, HTTP listener, round-robin pool, health monitor, members |
| `modules/peering` | VPC peering connection + routes on both sides |
| `envs/dev` | Composition: two VPCs, three servers, peering, ELB, optional EIP |
| `docs/` | Lessons learned, verification checklist |
| `scripts/check-secrets.sh`, `.pre-commit-config.yaml` | Keep keys and credentials out of git |

## Design decisions
- **Non-overlapping CIDRs are explicit locals.** Peering and VPN fail with overlapping ranges; my first manual attempt hit this.
- **No credentials in code.** The provider reads `HW_ACCESS_KEY`, `HW_SECRET_KEY`, `HW_REGION_NAME` from the environment; keys, tfvars and state are git-ignored.
- **SSH is restricted to one CIDR** you provide (your IP/32), not the whole internet.
- **Health-check range is allowed on the backend port** (100.125.0.0/16), the lesson from a failing shared-ELB health check.

## Usage
```bash
export HW_ACCESS_KEY=... HW_SECRET_KEY=... HW_REGION_NAME=cn-east-3
cd envs/dev
cp example.tfvars terraform.tfvars    # key pair name + your IP/32
terraform init && terraform plan
terraform apply
# ... run the checks in docs/verification.md ...
terraform destroy                      # stop billing
```
`make fmt | validate | lint | secrets` run the same checks as CI locally.

## Cost warning
ECS, EIP, ELB and VPN gateways bill while they exist. Always destroy after testing.
