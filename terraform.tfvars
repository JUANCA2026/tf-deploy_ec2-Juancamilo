cuenta = "dev"
proyecto = "labterraform"

key_name = "labterraform-key"
private_key_path = "./labterraform-key.pem"

vpc_id = "vpc-00f479057476a2db8"

tags = {
  "env" = "dev"
}

ec2_config = {
  instance_1 = {
    role_name = "role-labterraform-ec2"
    ami = "ami-0c02fb55956c7d316"
    instance_type = "t2.micro"
    subnet_id = "subnet-0c90bb685bbbd4f4c"

    policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
    policy_arn1 = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"

    tagsec2 = {
      Name = "lab-ec2"
    }

    root_block_device = {
      volume_size = 20
      volume_type = "gp3"
      iops = 3000
    }
  }
}

sg_config = {
  instance_1 = {
    name = "ause-sg-dev-labterraform"
    description = "SG laboratorio"
    vpc_id = "vpc-00f479057476a2db8"
    projectsecuritygroup = "labterraform"

    ingress_rules = [
      {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }
}