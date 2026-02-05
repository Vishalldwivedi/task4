resource "aws_lb" "alb" {
  name = "strapi-alb"
  internal = false
  load_balancer_type = "application"
  security_groups = []
  subnets = var.public_subnets
}

resource "aws_lb_target_group" "tg" {
  name = "strapi-tg"
  port = 1337
  protocol = "HTTP"
  vpc_id = var.vpc_id
}

resource "aws_lb_target_group_attachment" "attach" {
  target_group_arn = aws_lb_target_group.tg.arn
  target_id = var.target_id
  port = 1337
}

resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.alb.arn
  port = 80
  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}

output "alb_dns" {
  value = aws_lb.alb.dns_name
}
