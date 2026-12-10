resource "aws_sns_topic" "production" {
  name = "production-alerts"

  tags = {
    Name = "production-alerts"
  }
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.production.arn
  protocol  = "email"
  endpoint  = var.alert_email
}