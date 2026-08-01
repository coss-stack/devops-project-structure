output "jenkins_public_ip" {

  value = aws_instance.jenkins.public_ip
}

output "application_public_ip" {

  value = aws_instance.app.public_ip
}

output "load_balancer_dns" {

  value = aws_lb.alb.dns_name
}
