resource "aws_security_group" "sg" {
    vpc_id = aws_vpc.dev.id
    name = "Hari-sg"
    description = "Security group for Hari VPC"
    tags = {
        Name ="${var.vpc_name}-sg"
    }
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
}
  
    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]

    }
}