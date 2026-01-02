resource "aws_key_pair" "main" {
  key_name   = "cmtr-k5vl9gpq-keypair"
  public_key = var.ssh_key

  tags = {
    Name    = "cmtr-k5vl9gpq-keypair"
    Project = var.project_tag
    ID      = var.id_tag
  }
}
