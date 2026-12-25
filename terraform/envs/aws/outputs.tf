output "app_url" {
  value = "https://${aws_lb.main.dns_name}"
}
