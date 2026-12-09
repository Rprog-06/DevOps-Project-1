data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}
data "aws_ami" "amazon_linux" {
  owners = ["amazon"]

  filter {
    name   = "image-id"
    values = ["ami-00661ea457b6438b0"]
  }
}

data "aws_subnet" "selected" {
  vpc_id            = data.aws_vpc.default.id
  availability_zone = var.availability_zone
  default_for_az    = true

  filter {
    name   = "map-public-ip-on-launch"
    values = ["true"]
  }
}
