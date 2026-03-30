output "public_ip" {
  description = "Open http://<IP>:<server_port> in a browser."
  value       = aws_instance.web.public_ip
}

output "url" {
  description = "Full URL (default port in variable)."
  value       = "http://${aws_instance.web.public_ip}:${var.server_port}"
}

output "instance_id" {
  value = aws_instance.web.id
}
