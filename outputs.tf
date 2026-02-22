output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_1_id" {
  value = aws_subnet.public_1.id
}

output "public_subnet_2_id" {
  value = aws_subnet.public_2.id
}

output "alb_dns_name" {
  value = aws_lb.web_alb.dns_name
}

output "s3_bucket_name" {
  value = aws_s3_bucket.app_bucket.bucket
}