# What the running service may do.
data "aws_iam_policy_document" "run_as_service" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["ecs-tasks.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "service" {
  name               = "bookings-${var.environment}"
  assume_role_policy = data.aws_iam_policy_document.run_as_service.json
}

data "aws_iam_policy_document" "service" {
  statement {
    actions   = ["s3:GetObject", "s3:PutObject"]
    resources = ["${aws_s3_bucket.tickets.arn}/*"]
  }
  statement {
    actions   = ["sqs:SendMessage", "sqs:ReceiveMessage", "sqs:DeleteMessage"]
    resources = [aws_sqs_queue.confirmations.arn]
  }
}

resource "aws_iam_role_policy" "service" {
  name   = "bookings"
  role   = aws_iam_role.service.name
  policy = data.aws_iam_policy_document.service.json
}

# The same idea as the firewall rules. A policy added by hand has nowhere to hide.
resource "aws_iam_role_policies_exclusive" "service" {
  role_name    = aws_iam_role.service.name
  policy_names = [aws_iam_role_policy.service.name]
}

resource "aws_iam_role_policy_attachments_exclusive" "service" {
  role_name   = aws_iam_role.service.name
  policy_arns = []
}
