.PHONY: fmt validate lint secrets plan destroy
fmt:
	terraform fmt -recursive
validate:
	cd envs/dev && terraform init -backend=false && terraform validate
lint:
	tflint --init && tflint --recursive
secrets:
	./scripts/check-secrets.sh
plan:
	cd envs/dev && terraform plan -var-file=terraform.tfvars
destroy:
	cd envs/dev && terraform destroy -var-file=terraform.tfvars
