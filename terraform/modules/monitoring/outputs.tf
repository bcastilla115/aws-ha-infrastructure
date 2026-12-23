output "access_log_group_name" {
  description = "Nginx access log group"
  value       = aws_cloudwatch_log_group.nginx_access.name
}

output "error_log_group_name" {
  description = "Nginx error log group"
  value       = aws_cloudwatch_log_group.nginx_error.name
}

output "alarm_names" {
  description = "Application monitoring alarms"

  value = [
    aws_cloudwatch_metric_alarm.unhealthy_hosts.alarm_name,
    aws_cloudwatch_metric_alarm.healthy_hosts.alarm_name,
    aws_cloudwatch_metric_alarm.target_5xx.alarm_name
  ]
}

output "agent_config" {
  description = "CloudWatch Agent log collection configuration"

  value = jsonencode({
    agent = {
      run_as_user = "root"
    }

    logs = {
      logs_collected = {
        files = {
          collect_list = [
            {
              file_path       = "/var/log/nginx/access.log"
              log_group_name  = aws_cloudwatch_log_group.nginx_access.name
              log_stream_name = "{instance_id}"
            },
            {
              file_path       = "/var/log/nginx/error.log"
              log_group_name  = aws_cloudwatch_log_group.nginx_error.name
              log_stream_name = "{instance_id}"
            }
          ]
        }
      }
    }
  })
}