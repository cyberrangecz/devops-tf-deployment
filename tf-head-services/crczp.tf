resource "random_password" "grafana_secret" {
  length  = 64
  special = false
}

module "helm" {
  source                        = "git::https://github.com/cyberrangecz/tf-module-helm.git?ref=v4.0.0"
  acme_contact                  = var.acme_contact
  netbird_client_management_url = var.netbird_domain != "" ? "https://${var.netbird_domain}" : ""
  aws_config                    = local.aws_config
  deploy_head_timeout           = var.deploy_head_timeout
  gen_user_count                = var.gen_user_count
  git_config                    = var.git_config
  grafana_client_secret         = random_password.grafana_secret.result
  head_host                     = var.head_host
  helm_repository               = var.helm_repository
  certs_version                 = var.certs_version
  cert_manager_version          = var.cert_manager_version
  cnpg_version                  = var.cnpg_version
  head_version                  = var.head_version
  image_tags                    = var.image_tags
  gen_users_version             = var.gen_users_version
  postgres_version              = var.postgres_version
  oidc_providers                = length(var.oidc_providers) > 0 ? var.oidc_providers : local.oidc_providers
  proxy_host                    = local.proxy_host
  proxy_key                     = local.proxy_key
  self_signed                   = var.self_signed
  smtp_config                   = var.smtp_config
  tls_private_key               = var.tls_private_key
  tls_public_key                = var.tls_public_key
  users                         = var.users
  value_files                   = [var.kubernetes_api_url != "" ? "values.yaml" : "values-aws.yaml"]
  valkey_storage_class          = var.kubernetes_api_url != "" ? "local-path" : "gp3"
  openstack_config = {
    authUrl                     = var.os_auth_url
    applicationCredentialId     = var.application_credential_id
    applicationCredentialSecret = var.application_credential_secret
    consoleType                 = var.os_console_type
  }
}

module "monitoring" {
  count                         = var.enable_monitoring ? 1 : 0
  source                        = "git::https://github.com/cyberrangecz/tf-module-monitoring.git?ref=v2.1.0"
  application_credential_id     = var.application_credential_id
  application_credential_secret = var.application_credential_secret
  grafana_oidc_provider         = local.grafana_oidc_provider
  head_host                     = var.head_host
  os_auth_url                   = var.os_auth_url
  os_region                     = var.os_region
  depends_on = [
    module.helm
  ]
}

module "netbird" {
  count                        = var.netbird_domain != "" ? 1 : 0
  source                       = "git::https://github.com/cyberrangecz/tf-module-netbird.git?ref=v2.3.0"
  netbird_domain               = var.netbird_domain
  netbird_pat_secret_namespace = "crczp"
  self_signed                  = var.netbird_self_signed
  acme_contact                 = var.acme_contact
  tls_private_key              = var.netbird_tls_private_key
  tls_public_key               = var.netbird_tls_public_key
  depends_on                   = [module.helm]
}
