data "aws_ami" "ubuntu_linux" {
  most_recent = true
  owners      = ["099720109477"]
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-resolute-26.04-amd64-server-*"]
  }
}


resource "aws_instance" "web" {
  key_name      = aws_key_pair.mykeys.key_name
  vpc_security_group_ids = [aws_security_group.mygroup.id]
  ami           = data.aws_ami.ubuntu_linux.id
  instance_type = "t3.micro"

  connection {
       type = "ssh"
       user = "ubuntu" 
       host =  self.public_ip
       private_key = file("C:/Users/Lavatech/.ssh/id_ed25519")
  }

  provisioner "remote-exec" {
       inline = [
		"sudo apt-get update",
                "sudo apt-get install ansible -y",
                "sudo apt-get install git -y",
                "sudo useradd raman",
                "sudo mkdir /mnt/code"
	]
  }


  tags = {
    Name = "web"
  }
}