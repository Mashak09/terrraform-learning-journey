terraform {
  backend "s3" {
    bucket         = "my-terraform-state-bucket"
    key            = "terraform.tfstate"
    region         = "eu-north-1"        # ✅ fixed to match your region
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }

  required_version = ">= 1.2.0"
}

provider "aws" {
  region = "eu-north-1"  
}

module "ec2_instance" {
  source              = "./modules/ec2_instance"
  ami_value           = "ami-073130f74f5ffb161"       
  instance_type_value = "t3.micro"
  subnet_id_value     = "subnet-06e588a76daf387f7"  
}
