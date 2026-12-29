resource "aws_iam_policy" "saleor_media" {
  name        = "saleor-media-policy"
  description = "Saleor S3 media access"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:ListBucket"
        ]
        Resource = module.media.s3_bucket_arn
      },
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ]
        Resource = "${module.media.s3_bucket_arn}/*"
      }
    ]
  })
}

resource "aws_iam_role" "saleor_media" {
  name = "saleor-media-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "pods.eks.amazonaws.com"
      }
      Action = [
        "sts:AssumeRole",
        "sts:TagSession"
      ]
      Condition = {
        StringEquals = {
          "aws:RequestTag/kubernetes-namespace"       = "saleor-test"
          "aws:RequestTag/kubernetes-service-account" = "saleor-media"
        }
      }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "saleor_media" {
  role       = aws_iam_role.saleor_media.name
  policy_arn = aws_iam_policy.saleor_media.arn
}

resource "aws_eks_pod_identity_association" "saleor_media" {
  cluster_name    = module.eks.cluster_name
  namespace       = "saleor-test"
  service_account = "saleor-media"
  role_arn        = aws_iam_role.saleor_media.arn

  depends_on = [
    aws_iam_role_policy_attachment.saleor_media
  ]
}
