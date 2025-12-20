# You need to update your domain's nameservers to use the AWS nameservers.
# data "aws_route53_zone" "primary" {
#   name         = var.domain
#   private_zone = false
# }

# resource "aws_route53_record" "root" {
#   zone_id = data.aws_route53_zone.primary.zone_id
#   name    = var.domain
#   type    = "A"

#   alias {
#     name                   = aws_lb.load_balancer.dns_name@main.tf#L7-13
#     zone_id                = aws_lb.load_balancer.zone_id
#     evaluate_target_health = true
#   }
# }
