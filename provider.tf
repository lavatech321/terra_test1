provider "aws" {
  region     = "us-east-1"
  access_key = "${var.ACCESS_KEY_ID}"
  secret_key = "${var.SECRET_KEY_ID}"
}
