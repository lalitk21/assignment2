module "alb" {
  source  = "terraform-aws-modules/alb/aws"
  name    = "app-alb"
  subnets = var.public_subnets
  security_groups = [var.security_group_id]
  internal = false
}

output "target_group_arn" {
  value = module.alb.target_group_arn
}