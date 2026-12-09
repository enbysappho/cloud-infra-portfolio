# Lessons learned

## Overlapping CIDRs
My first network design used 192.168.0.0/16 for several VPCs. VPC peering and
VPN need non-overlapping ranges, so the design had to be redone. Now the CIDR
is a module variable and the comment in `modules/network/variables.tf` says so.
Plan the address space for every VPC (also across regions) before creating anything.

## Security groups
Servers behind a shared load balancer must allow 100.125.0.0/16 on the backend
port, otherwise the health check fails and the backend is marked unhealthy.

## Cost control
Pay-per-use resources (ECS, EIP, load balancer, VPN gateway) keep billing until
deleted. Run `terraform destroy` as soon as a test is finished.

## Secrets
Credentials are read from environment variables. Key files, tfvars and state
are in `.gitignore`, and `scripts/check-secrets.sh` checks before pushing.

## Peering needs routes on both sides
The peering connection alone does not carry traffic. `modules/peering` adds a
route in each VPC pointing the other CIDR at the connection.

## VPN (not yet codified)
A site-to-site VPN between two regions needs a VPN gateway per side, a customer
gateway, and one connection per gateway EIP (active/standby), with static routes
for the peer subnet. Both sides' subnets must not overlap. Planned as `modules/vpn`.
