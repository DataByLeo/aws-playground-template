terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 6.28" }
  }
}

provider "aws" {
  region = "eu-north-1" # Stockholm
}

variable "budget_email" {
  description = "Where the budget alert is sent. Set TF_VAR_budget_email, never commit it."
  type        = string
}

# Safety Net: Alert if monthly spend ever exceeds $5
resource "aws_budgets_budget" "arcade_limit" {
  name         = "cloud-play-5-dollar-limit"
  budget_type  = "COST"
  limit_amount = "5.0"
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.budget_email]
  }
}

data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "${path.module}/../src/handler.py"
  output_path = "${path.module}/lambda_payload.zip"
}

resource "aws_iam_role" "lambda_role" {
  name = "play_starter_lambda_role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "basic_logs" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_lambda_function" "play_worker" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "play-starter-worker"
  role             = aws_iam_role.lambda_role.arn
  handler          = "handler.lambda_handler"
  runtime          = "python3.12"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
}

resource "aws_lambda_function_url" "play_url" {
  function_name      = aws_lambda_function.play_worker.function_name
  authorization_type = "NONE"
}

output "live_api_url" {
  value = aws_lambda_function_url.play_url.function_url
}
