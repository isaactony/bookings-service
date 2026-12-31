# Confirmation emails wait here. One that fails five times is set aside for a person to look at.
resource "aws_sqs_queue" "failed" {
  name                      = "bookings-${var.environment}-failed"
  message_retention_seconds = 1209600
}

resource "aws_sqs_queue" "confirmations" {
  name                       = "bookings-${var.environment}-confirmations"
  visibility_timeout_seconds = var.confirmation_timeout
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.failed.arn
    maxReceiveCount     = 5
  })
}

# Reminders go out the day before an event.
resource "aws_sqs_queue" "reminders" {
  name                       = "bookings-${var.environment}-reminders"
  visibility_timeout_seconds = var.confirmation_timeout
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.failed.arn
    maxReceiveCount     = 5
  })
}

resource "aws_cloudwatch_log_group" "service" {
  name              = "/bookings/${var.environment}"
  retention_in_days = 30
}
