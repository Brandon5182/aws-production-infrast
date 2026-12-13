resource "aws_autoscaling_policy" "cpu_tracking_label" {
  name                   = "production-cpu-scaling"
  policy_type            = "TargetTrackingScaling"
  autoscaling_group_name = aws_autoscaling_group.production.name
  target_tracking_configuration {
    target_value     = 50.0
    disable_scale_in = false
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
  }
}