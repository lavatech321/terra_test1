output "public_ip_web" {
	value = aws_instance.web.public_ip
}

output "private_ip_web" {
       value = aws_instance.web.private_ip
}

output "ips" {
      value = <<EOT
        Public IP: ${aws_instance.web.public_ip}
        \n
        Private IP: ${aws_instance.web.private_ip}
      EOT
}

output "ssh-cmd" {
      value = "ssh ubuntu@${aws_instance.web.public_ip}"
}