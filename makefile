setup:
	@if ! command -v terraform >/dev/null 2>&1; then \
		mkdir -p ~/bin && \
		curl -fsSLo /tmp/tf.zip https://releases.hashicorp.com/terraform/1.17.3/terraform_1.17.3_linux_amd64.zip && \
		unzip -o /tmp/tf.zip -d ~/bin && rm /tmp/tf.zip && \
		echo 'export PATH=$$HOME/bin:$$PATH' >> ~/.bashrc; \
	fi
	@echo "Ready to play! Run: make play"

play:
	cd terraform && terraform init && terraform apply -auto-approve

quit:
	cd terraform && terraform destroy -auto-approve
