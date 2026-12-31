# A private network with two firewalls, one for the web servers and one for the database.
resource "aws_vpc" "main" {
  cidr_block = var.network
  tags       = { Name = "bookings-${var.environment}" }
}

resource "aws_security_group" "web" {
  name        = "bookings-${var.environment}-web"
  description = "Web servers"
  vpc_id      = aws_vpc.main.id
}

resource "aws_vpc_security_group_ingress_rule" "web_https" {
  security_group_id = aws_security_group.web.id
  description       = "Customers"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}

resource "aws_security_group" "database" {
  name        = "bookings-${var.environment}-database"
  description = "Database"
  vpc_id      = aws_vpc.main.id
}

resource "aws_vpc_security_group_ingress_rule" "database_from_web" {
  security_group_id            = aws_security_group.database.id
  description                  = "Web servers only"
  referenced_security_group_id = aws_security_group.web.id
  from_port                    = 5432
  to_port                      = 5432
  ip_protocol                  = "tcp"
}

# Terraform only looks at the rules it made. These say that no others may exist,
# so a rule added by hand shows up as a difference.
resource "aws_vpc_security_group_rules_exclusive" "web" {
  security_group_id = aws_security_group.web.id
  ingress_rule_ids  = [aws_vpc_security_group_ingress_rule.web_https.id]
  egress_rule_ids   = []
}

resource "aws_vpc_security_group_rules_exclusive" "database" {
  security_group_id = aws_security_group.database.id
  ingress_rule_ids  = [aws_vpc_security_group_ingress_rule.database_from_web.id]
  egress_rule_ids   = []
}
