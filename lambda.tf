resource "aws_lambda_function" "data_ingestion" {
  filename         = "lambda/data_ingestion_lambda.zip"
  function_name    = "data_ingestion_lambda"
  role             = aws_iam_role.lambda_exec.arn
  handler          = "lambda_function.lambda_handler"
  runtime          = "python3.10"
  source_code_hash = filebase64sha256("lambda/data_ingestion_lambda.zip")
}

resource "aws_lambda_function" "data_processing" {
  filename         = "lambda/data_processing_lambda.zip"
  function_name    = "data_processing_lambda"
  role             = aws_iam_role.lambda_exec.arn
  handler          = "lambda_function.lambda_handler"
  runtime          = "python3.10"
  source_code_hash = filebase64sha256("lambda/data_processing_lambda.zip")
}

resource "aws_lambda_function" "daily_report" {
  filename         = "lambda/daily_report_lambda.zip"
  function_name    = "daily_report_lambda"
  role             = aws_iam_role.lambda_exec.arn
  handler          = "lambda_function.lambda_handler"
  runtime          = "python3.10"
  source_code_hash = filebase64sha256("lambda/daily_report_lambda.zip")
}
