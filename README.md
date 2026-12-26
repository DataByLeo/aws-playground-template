# aws-playground-template
Template to create new AWS Projects in the future for ease of use.


## Use it
```
export TF_VAR_budget_email="you@example.com"   # gets the $5 budget alert
make setup   # installs Terraform if missing (Linux x86_64)
make play    # deploy
make quit    # destroy
```
The function URL is public: anyone who has it can call it. Run `make quit` when you are done.
