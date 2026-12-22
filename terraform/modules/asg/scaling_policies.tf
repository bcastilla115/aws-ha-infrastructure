resource "aws_autoscaling_policy" "request_tracking" {
  name                   = "${local.name_prefix}-request-tracking"
  autoscaling_group_name = aws_autoscaling_group.web.name
  policy_type            = "TargetTrackingScaling"

  estimated_instance_warmup = var.instance_warmup

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ALBRequestCountPerTarget"

      resource_label = "${var.alb_arn_suffix}/${var.target_group_arn_suffix}"
    }

    target_value     = var.request_count_target
    disable_scale_in = false
  }
}