locals {
  timestamp = formatdate("YYYYMMDD-hhmmss", timestamp())

  ami_name = "${var.project_name}-web-${var.app_version}-${local.timestamp}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Packer"
    Version     = var.app_version
    Owner       = "Bryan-Toledo"
    CostCenter  = "Portfolio"
  }
}

source "amazon-ebs" "web" {
  region        = var.aws_region
  instance_type = var.instance_type
  ssh_username  = "ec2-user"

  vpc_id                      = var.vpc_id
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true

  temporary_security_group_source_public_ip = true

  ami_name        = local.ami_name
  ami_description = "Golden AMI for AWS HA Infrastructure"

  source_ami_filter {
    filters = {
      name                = "al2023-ami-2023.*-kernel-*-x86_64"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
      architecture        = "x86_64"
    }

    owners      = ["amazon"]
    most_recent = true
  }

  launch_block_device_mappings {
    device_name           = "/dev/xvda"
    volume_size           = 8
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  imds_support = "v2.0"

  tags          = local.common_tags
  run_tags      = local.common_tags
  snapshot_tags = local.common_tags
}

build {
  name    = "aws-ha-web"
  sources = ["source.amazon-ebs.web"]

  provisioner "ansible" {
    playbook_file = "../ansible/playbooks/image.yml"
    user          = "ec2-user"
    use_proxy     = false

    ansible_env_vars = [
      "ANSIBLE_ROLES_PATH=${abspath("../ansible/roles")}"
    ]

    extra_arguments = [
      "--extra-vars",
      "app_version=${var.app_version}",
      "--extra-vars",
      "ansible_ssh_transfer_method=sftp"
    ]
  }
}