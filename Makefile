init:
	@echo "Generating new RSA keypair"
	@mkdir -p ssh
	@ssh-keygen -t ed25519 -f ./ssh/multipass-k8s -C "multipass-k8s" -N "" > /dev/null 2>&1
	@echo "✅ Generated new RSA keypair"

.PHONY: provision deprovision
provision:
	sh ./provision/scripts/multipass-provision-up.sh

deprovision:
	sh ./provision/scripts/multipass-provision-down.sh