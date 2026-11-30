# create VPC
resource "aws_vpc" "vpc1"{
    cidr_block = "10.0.0.0/23"
    tags={
        name=vpc1
    }
}

# create public subnet
resource "aws-subnet" "sub1"{
    cidr_block="10.0.0.0/24"
    vpc_id=aws_vpc.vpc1.id
    map_public_ip_on_launch=true
}

# create private subnet
resource "aws-subnet" "sub1"{
    cidr_block="10.0.1.0/24"
    vpc_id=aws_vpc.vpc1.id
}

#create a public route table
resource "aws_route_table" "rt1"{
    vpc_id=aws_vpc.vpc1.id
    route{
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw1.vpc_id
    }
}

#create a private route table
resource "aws_route_table" "rt2"{
    vpc_id=aws_vpc.vpc1.id
    route{
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.nat1.vpc_id
    }
}

#create a route table association
resource "aws_route_table_association" "rta1" {
  route_table_id = aws_route_table.rt1.id
  subnet_id = aws_subnet.sub1.id
}

#create a route table association
resource "aws_route_table_association" "rta2" {
  route_table_id = aws_route_table.rt2.id
  subnet_id = aws_subnet.sub2.id
}

#create internet gateway
resource "aws-aws_internet_gateway" "igw1" {
    vpc_id=aws_vpc.vpc1.id
  
}

#elastic ip
resource "aws_eip" "eip1"{
    domain = "vpc"
}

#nat gateway
resource "aws_nat-gateway" "nat1" {
  allocation_id=aws_eip.eip1.vpc_id
  subnet_id = aws_subnet.sub1.id
}

#security group
resource "aws_security_group" "sg1" {
    vpc_id=aws_vpc.vpc1.id
    ingress{
        description = SSH
        from_port = 22
        to_port = 22
        protocol = tcp
        cidr_blocks = ["0.0.0.0/0"]

    }

      egress{
        from_port = 0
        to_port = 0
        protocol = "-1" 
        cidr_blocks = ["0.0.0.0/0"]

    }
  
}



