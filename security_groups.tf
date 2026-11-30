resource "aws_security_group" "alb" {
  name        = "${var.project_name}-alb"
  description = "ALB: HTTP and HTTPS from the internet"
  vpc_id      = module.vpc.vpc_id
  tags        = { Name = "${var.project_name}-alb" }
}

resource "aws_security_group" "app" {
  name        = "${var.project_name}-app"
  description = "App servers: 8080 from the ALB only"
  vpc_id      = module.vpc.vpc_id
  tags        = { Name = "${var.project_name}-app" }
}

resource "aws_security_group" "db" {
  name        = "${var.project_name}-db"
  description = "Database: 3306 from the app tier only"
  vpc_id      = module.vpc.vpc_id
  tags        = { Name = "${var.project_name}-db" }
}

# ALB: in from the internet
resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "alb_https" {
  security_group_id = aws_security_group.alb.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}

# ALB: out to the app on 8080 only
resource "aws_vpc_security_group_egress_rule" "alb_to_app" {
  security_group_id            = aws_security_group.alb.id
  referenced_security_group_id = aws_security_group.app.id
  ip_protocol                  = "tcp"
  from_port                    = 8080
  to_port                      = 8080
}

# App: in from the ALB group only
resource "aws_vpc_security_group_ingress_rule" "app_from_alb" {
  security_group_id            = aws_security_group.app.id
  referenced_security_group_id = aws_security_group.alb.id
  ip_protocol                  = "tcp"
  from_port                    = 8080
  to_port                      = 8080
}

# App: out on 443 (SSM and updates, through NAT)
resource "aws_vpc_security_group_egress_rule" "app_https_out" {
  security_group_id = aws_security_group.app.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
}
