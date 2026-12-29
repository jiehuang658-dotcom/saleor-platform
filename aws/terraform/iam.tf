resource "aws_iam_policy" "saleor_media" {
  name        = "saleor-media-policy"
  description = "Saleor S3 media access"
  policy      = file("${path.module}/../iam/saleor-media-policy.json")
}
