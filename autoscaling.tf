resource "aws_autoscaling_group" "production" {
  name                      = "production-asg"
  min_size                  = 2
  max_size                  = 4
  desired_capacity          = 2
  vpc_zone_identifier       = [aws_subnet.private_1.id, aws_subnet.private_2.id]
  target_group_arns         = [aws_lb_target_group.production.arn]
  health_check_type         = "ELB"
  health_check_grace_period = 120
  lifecycle {
    ignore_changes = [desired_capacity]
  }
  default_instance_warmup = 120
  launch_template {
    id      = aws_launch_template.production.id
    version = "$Latest"

  }
}