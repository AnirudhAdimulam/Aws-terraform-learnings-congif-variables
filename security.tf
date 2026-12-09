resource "aws_security_group" "web" {
  name        = var.project_name
  description = "security group for the practice web server"
  vpc_id      = aws_vpc.practice.id

  tags = {
    Name = "${var.project_name}-web-sg"
  }
}


resource "aws_vpc_security_group_ingress_rule" "http_from_my_ip" {
  security_group_id = aws_security_group.web.id
  description       = "HTTP from my ip address"
  cidr_ipv4         = var.my_ip_cidr
  ip_protocol       = "tcp"
  from_port         = "80"
  to_port           = "80"

}

resource "aws_vpc_security_group_egress_rule" "outbound_ipv4" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}