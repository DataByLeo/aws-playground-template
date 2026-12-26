# Folder to run in. Example: make play DIR=examples/lambda-demo
DIR ?= terraform
TF_VERSION := 1.17.3

export TF_VAR_project_name ?= $(notdir $(CURDIR))
export PATH := $(HOME)/bin:$(PATH)

.PHONY: setup plan play quit

setup:
	@if ! command -v terraform >/dev/null 2>&1; then \
		mkdir -p $(HOME)/bin && \
		curl -fsSLo /tmp/tf.zip https://releases.hashicorp.com/terraform/$(TF_VERSION)/terraform_$(TF_VERSION)_linux_amd64.zip && \
		unzip -o /tmp/tf.zip -d $(HOME)/bin && rm /tmp/tf.zip; \
	fi
	@echo "Ready! Run: make plan"

plan:
	cd $(DIR) && terraform init && terraform plan

play:
	cd $(DIR) && terraform init && terraform apply -auto-approve

quit:
	cd $(DIR) && terraform init && terraform destroy -auto-approve
