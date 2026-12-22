locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

resource "aws_autoscaling_group" "web" {
  name = "${local.name_prefix}-asg"

  min_size         = var.min_size
  desired_capacity = var.desired_capacity
  max_size         = var.max_size

  vpc_zone_identifier = var.private_subnet_ids

  target_group_arns = [var.target_group_arn]

  health_check_type         = "ELB"
  health_check_grace_period = var.instance_warmup
  default_instance_warmup   = var.instance_warmup

  launch_template {
    id      = aws_launch_template.web.id
    version = tostring(aws_launch_template.web.latest_version)
  }

  instance_refresh {
    strategy = "Rolling"

    preferences {
      min_healthy_percentage = local.refresh_min_healthy_percentage
      max_healthy_percentage = local.refresh_max_healthy_percentage
      instance_warmup        = var.instance_warmup
    }
  }

  dynamic "tag" {
    for_each = merge(var.tags, {
      Name = "${local.name_prefix}-web"
    })

    content {
      key                 = tag.key
      value               = tag.value
      propagate_at_launch = true
    }
  }

  lifecycle {
    ignore_changes = [desired_capacity]
  }
}