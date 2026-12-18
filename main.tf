locals {
  tags = {
    owner       = "platform-team"
    environment = "dev"
    cost_centre = "cc-1001"
  }
}

resource "aws_vpc" "main" {
  #checkov:skip=CKV2_AWS_11: Flow logs deferred for the dev demo, planned as a future improvement
  cidr_block           = "10.10.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags                 = merge(local.tags, { Name = "vpc-demosaas-dev" })
}

resource "aws_subnet" "app" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.10.1.0/24"
  tags       = merge(local.tags, { Name = "snet-app" })
}

resource "aws_default_security_group" "default" {
  vpc_id = aws_vpc.main.id
  tags   = merge(local.tags, { Name = "default-sg-locked-down" })
}
