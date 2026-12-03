
# outputs.tf - Values needed by GitHub and the other Terraform projects.

output "deploy_role_arn" {
  description = "Save this in GitHub as the repository variable AWS_ROLE_ARN."
  value       = aws_iam_role.deploy.arn
}

output "frontend_state" {
  description = "Paste this into frontend/state.tf"
  value       = <<-EOT
    terraform {
      backend "s3" {
        bucket       = "${aws_s3_bucket.state.bucket}"
        key          = "frontend.tfstate"
        region       = "${var.region}"
        encrypt      = true
        use_lockfile = true
      }
    }
  EOT
}

output "backend_state" {
  description = "Paste this into backend/state.tf"
  value       = <<-EOT
    terraform {
      backend "s3" {
        bucket       = "${aws_s3_bucket.state.bucket}"
        key          = "backend.tfstate"
        region       = "${var.region}"
        encrypt      = true
        use_lockfile = true
      }
    }
  EOT
}
