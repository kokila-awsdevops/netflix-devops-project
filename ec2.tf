resource "aws_instance" "streamflix" {
  ami           = "ami-0a55044e46bc4227b"
  instance_type = "m7i-flex.large"
  subnet_id     = "subnet-0c07c760953014bb6"
  key_name      = "netflixpro"

  lifecycle {
    prevent_destroy = true
  }
}
