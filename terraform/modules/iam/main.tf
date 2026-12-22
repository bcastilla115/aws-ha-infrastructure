resource "aws_iam_instance_profile" "app" {
  name = "${var.project_name}-${var.environment}-app-profile"
  role = data.aws_iam_role.app.name

  tags = var.tags
}