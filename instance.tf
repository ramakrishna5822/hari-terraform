resource "aws_instance" "server" {
    ami="ami-0c55b159cbfafe1f0"
    instance_type="t3.micro"
    key_name="hari-key"
    vpc_security_group_ids=[aws_security_group.sg.id]
    subnet_id=aws_subnet.subnets[0].id
    associate_public_ip_address=true
    tags = {
        Name = "Hari-Instance"
    }
}