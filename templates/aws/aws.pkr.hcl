source "amazon-ebs" "aws" {
  ami_name      = "linux-aws_{{timestamp}}"
  instance_type = var.instance_type
  region        = local.region
  source_ami    = local.ami_id
  communicator  = "ssh"
  ssh_username  = "simon"
  ssh_password  = "password"
  ssh_interface = "public_ip"
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }
  imds_support = "v2.0" # enforces imdsv2 support on the resulting AMI
  vpc_id       = local.vpc_id
  subnet_id    = local.subnet_id
  tags = {
    owner = "valiyev"
  }
}

build {
  name = "packer-aws"
  sources = [
    "source.amazon-ebs.aws"
  ]
  provisioner "shell" {
    inline = [
      "mkdir .ssh"
      "curl http://169.254.169.254/latest/meta-data/public-keys/0/openssh-key > .ssh/authorized_keys"
      "chmod 0600 .ssh/authorized_keys"
      "echo Connected at '${build.User}@${build.Host}:${build.Port}'"
    ]
  }
}
