resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  alarm_name          = "production-high-cpu"
  alarm_description   = "High CPU utilization in production ASG"
  namespace           = "AWS/EC2"
  metric_name         = "CPUUtilization"
  comparison_operator = "GreaterThanThreshold"
  threshold           = 70
  statistic           = "Average"
  period              = 300
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  treat_missing_data  = "missing"
  dimensions = {
    AutoScalingGroupName = aws_autoscaling_group.production.name
  }
  alarm_actions = [aws_sns_topic.production.arn]
}

resource "aws_cloudwatch_metric_alarm" "unhealthy_targets" {
  alarm_name          = "production-unhealthy-targets"
  alarm_description   = "Unhealthy targets detected in production ALB"
  namespace           = "AWS/ApplicationELB"
  metric_name         = "UnHealthyHostCount"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  threshold           = 1
  statistic           = "Maximum"
  period              = 60
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  treat_missing_data  = "missing"
  dimensions = {
    LoadBalancer = aws_lb.production.arn_suffix
    TargetGroup  = aws_lb_target_group.production.arn_suffix
  }
  alarm_actions = [aws_sns_topic.production.arn]
}

resource "aws_cloudwatch_metric_alarm" "low_healthy_targets" {
  alarm_name          = "production-low-healthy-targets"
  alarm_description   = "Insufficient healthy targets in production ALB"
  namespace           = "AWS/ApplicationELB"
  metric_name         = "HealthyHostCount"
  comparison_operator = "LessThanThreshold"
  threshold           = 2
  statistic           = "Minimum"
  period              = 60
  evaluation_periods  = 2
  datapoints_to_alarm = 2
  treat_missing_data  = "missing"
  dimensions = {
    LoadBalancer = aws_lb.production.arn_suffix
    TargetGroup  = aws_lb_target_group.production.arn_suffix
  }
  alarm_actions = [aws_sns_topic.production.arn]
}