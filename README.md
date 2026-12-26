# aws-playground-template
Starter for new AWS projects with Terraform: a budget alert, a makefile and a dev container.

## Use it
1. Click **Use this template** and create your repo.
2. Set your alert address (never commit it):
```
export TF_VAR_budget_email="you@example.com"
```
3. Run:
```
make setup   # installs Terraform if missing (Linux x86_64)
make plan    # preview
make play    # deploy
make quit    # destroy, including the budget
```
The folder name becomes the prefix for resource names. State is stored locally; set up an S3 backend before deploying from CI.

## Example
`examples/lambda-demo` is a small Lambda with a **public** URL:
`make play DIR=examples/lambda-demo`, then `make quit DIR=examples/lambda-demo`.
Open `examples/lambda-demo/index.html` and paste the URL to try it.
