resource "aws_s3_bucket" "example" {
  bucket = var.bucname

  tags = {
    Name        = "${var.bucname}-${var.Envname}"
    Environment = var.Envname
  }
}