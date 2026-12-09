# Verification checklist (what each piece should prove)

Run after `terraform apply` in `envs/dev`, then `terraform destroy`.

| Check | How | Expected |
|---|---|---|
| Same-VPC traffic | From `dev-web-1`: `ping <dev-web-2 ip>` | replies |
| Security group | Remove the ICMP rule, ping again | no replies; re-add, replies return |
| VPC peering | From `dev-web-1`: `ping <peer_vm_private_ip>` | replies, TTL 63 (one router hop) |
| Load balancer | Start `python3 -m http.server 8889` on both web servers with a different file each; `curl http://<elb_vip>:8881/` repeatedly | listing alternates between the two servers |
| Health check | Block 100.125.0.0/16 on 8889 | backends turn unhealthy |
| Clean-up | `terraform destroy`; check ECS, EIP, ELB, VPC lists | all empty |

Paste the outputs of a real run into `docs/evidence/` (text only: no account IDs or public IPs).
