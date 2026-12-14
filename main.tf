resource "aws_security_group" "web_sg" {
  name        = "allow-ssh-everywhere"
  description = "Testing AI Security Gate"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "rdp_open" {
  name        = "allow-rdp-world"
  description = "Vulnerable RDP rule"

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
# trigger fresh audit
# audit run
