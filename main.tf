provider "aws" {
  region = "ap-south-1"
}

# Replace with your actual VPC and route table IDs
variable "vpc_a_id" {
  default = "vpc-0e90fda36002b739f"
}

variable "vpc_b_id" {
  default = "vpc-0a13e45f252e2c1e0"
}

variable "vpc_a_cidr" {
  default = "172.31.0.0/16"
}

variable "vpc_b_cidr" {
  default = "172.32.0.0/16"
}

variable "vpc_a_route_table_id" {
  default = "rtb-001f2c4c7757ed4c7"
}

variable "vpc_b_route_table_id" {
  default = "rtb-0c8d9bdd68f782a52"
}

# Create VPC Peering
resource "aws_vpc_peering_connection" "peer" {
  vpc_id        = var.vpc_a_id
  peer_vpc_id   = var.vpc_b_id
  auto_accept   = true

  tags = {
    Name = "vpc-a-to-vpc-b"
  }
}

# Route from VPC A to VPC B
resource "aws_route" "route_a_to_b" {
  route_table_id            = var.vpc_a_route_table_id
  destination_cidr_block    = var.vpc_b_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.peer.id
}

# Route from VPC B to VPC A
resource "aws_route" "route_b_to_a" {
  route_table_id            = var.vpc_b_route_table_id
  destination_cidr_block    = var.vpc_a_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.peer.id
}

