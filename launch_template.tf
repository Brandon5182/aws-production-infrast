data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
  }
  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

}

resource "aws_launch_template" "production" {
  name_prefix            = "production-lt-"
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.ec2.id]
  update_default_version = true
  image_id               = data.aws_ami.amazon_linux.id
  user_data              = filebase64("${path.module}/user_data.sh")
  iam_instance_profile {
    name = aws_iam_instance_profile.ec2.name
  }
  block_device_mappings {
    device_name = data.aws_ami.amazon_linux.root_device_name
    ebs {
      volume_size           = 10
      volume_type           = "gp3"
      encrypted             = true
      delete_on_termination = true

    }
  }
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
    instance_metadata_tags      = "disabled"

  }

}