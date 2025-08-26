module "asg" {
  source  = "terraform-aws-modules/autoscaling/aws"
  name    = "app-asg-${var.environment}"
  launch_template_name = "app-launch-template-${var.environment}"
  vpc_zone_identifier  = var.private_subnets
  min_size             = 1
  max_size             = 3
  desired_capacity     = 1

  launch_template = {
    name_prefix   = "app-${var.environment}"
    image_id      = var.ami_id
    instance_type = var.instance_type
    security_groups = [var.security_group_id]
    user_data      = base64encode(file("${path.module}/user_data.sh"))
  }

  target_group_arns = [var.target_group_arn]

  scaling_policies = [
    {
      name               = "cpu-policy"
      adjustment_type    = "ChangeInCapacity"
      scaling_adjustment = 1
      cooldown           = 300
      metric_type        = "ASGAverageCPUUtilization"
      threshold          = 70
      comparison_operator = "GreaterThanOrEqualToThreshold"
    }
  ]
}