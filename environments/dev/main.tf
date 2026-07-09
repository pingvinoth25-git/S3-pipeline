module "s3" {
  source  = "../../modules/s3"
  bucname = "my-tfm-test-bucket"
  Envname = "dev"
}