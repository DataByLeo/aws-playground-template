setup:
	@if ! command -v terraform >/dev/null 2>&1; then \
		mkdir -p ~/bin && \
		curl -sLo /tmp/tf.zip https://hashicorp.com && \
		unzip -o /tmp/tf.zip -d ~/bin && rm /tmp/tf.zip && \
		echo 'export PATH=$$HOME/bin:$$PATH' >> ~/.bashrc; \
	fi
	@echo "Ready to play! Run: make play"

play:
	cd terraform && terraform init && terraform apply -auto-approve

quit:
	cd terraform && terraform destroy -auto-approve
