provider "aws" {
  region = "us-east-1"
}

provider "aws" {
  alias  = "Region1"
  region = "us-east-1"

}

provider "aws" {
  alias  = "Region2"
  region = "us-east-2"

}

resource "aws_instance" "terraform_instance1" {
  ami           = "ami-0703bfb5ad27af657"
  instance_type = "t3.micro"
  provider      = aws.Region1

  tags = {
    Name = "TerraformInstance1"
  }
}


resource "aws_instance" "terraform_instance2" {
  ami           = "ami-0f10001f8e372b3a6"
  instance_type = "t3.micro"
  provider      = aws.Region2

  tags = {
    Name = "TerraformInstance2"
  }
}