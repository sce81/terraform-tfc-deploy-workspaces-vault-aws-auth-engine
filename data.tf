data "tfe_project" "main" {
  name         = "vault-admin"
  organization = var.organization
}

data "tfe_organization" "main" {
  name = var.organization
}

locals {

  vault_projects_repo = [
    {
      identifier     = "sce81/terraform-root-module-aws-vault-oidc-authentication"
      oauth_token_id = var.oauth_token_id
      branch         = "develop"
    }
  ]


  workspace_vars = {
    common_vars = {
      "common" = {
        "vault_url" = {
          value       = "https://vault-jwt-auth-demo-public-vault-73e65a5b.66f633e2.z1.hashicorp.cloud"
          description = "Hostname of Vault Instance"
          category    = "terraform"
        },
      }
    }
    project_auth_vars = {
      ## OneTech Configuration
      "onetech-production" = {
        "vault_namespace" = {
          value       = "admin/onetech/production"
          description = "Namespace to authenticate project level vault provider at"
          category    = "terraform"
        },
      },
//      "onetech-non-production" = {
//        "vault_namespace" = {
//          value       = "admin/onetech/non-production"
//          description = "Namespace to authenticate project level vault provider at"
//          category    = "terraform"
//        },
//      },
//      ## Cloud Security Team Configuration
//      "cloud-security-production" = {
//        "vault_namespace" = {
//          value       = "admin/cloud-security/production"
//          description = "Namespace to authenticate project level vault provider at"
//          category    = "terraform"
//        },
//      },
//      "cloud-security-non-production" = {
//        "vault_namespace" = {
//          value       = "admin/cloud-security/non-production"
//          description = "Namespace to authenticate project level vault provider at"
//          category    = "terraform"
//        },
//      },
    },
  }
}

