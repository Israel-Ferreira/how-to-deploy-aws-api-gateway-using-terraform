terraform {
    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 4.0"
        }
    }
}

provider "aws" {
    /*
    ** Configurando a Região para Virginia (Não é a moça do Tigrinho) **
    */
    region = "us-east-1" 
}


