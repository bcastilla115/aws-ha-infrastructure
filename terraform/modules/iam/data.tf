data "aws_iam_role" "app" {
  name = "${var.project_name}-${var.environment}-app-role"
}