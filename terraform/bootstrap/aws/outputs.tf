output "tfstate_bucket_id" {
  value = aws_s3_bucket.state.id
}

output "ecr_repository_url" {
  value = aws_ecr_repository.quest.repository_url
}
