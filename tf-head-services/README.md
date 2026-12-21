```aws eks update-kubeconfig --region eu-central-1 --name head```
<!-- BEGIN_TF_DOCS -->
## Requirements

No requirements.

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_random"></a> [random](#provider\_random) | 3.6.3 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_helm"></a> [helm](#module\_helm) | git::https://github.com/cyberrangecz/tf-module-helm.git | v4.0.0 |
| <a name="module_monitoring"></a> [monitoring](#module\_monitoring) | git::https://github.com/cyberrangecz/tf-module-monitoring.git | v2.1.0 |
| <a name="module_netbird"></a> [netbird](#module\_netbird) | git::https://github.com/cyberrangecz/tf-module-netbird.git | v2.3.0 |

## Resources

| Name | Type |
| ---- | ---- |
| [random_password.grafana_secret](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/password) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_acme_contact"></a> [acme\_contact](#input\_acme\_contact) | Let's encrypt contact email address | `string` | n/a | yes |
| <a name="input_application_credential_id"></a> [application\_credential\_id](#input\_application\_credential\_id) | Application credentials ID for accessing OpenStack project (mutually exclusive with aws parameter) | `string` | `""` | no |
| <a name="input_application_credential_secret"></a> [application\_credential\_secret](#input\_application\_credential\_secret) | Application credentials secret for accessing OpenStack project (mutually exclusive with aws parameter) | `string` | `""` | no |
| <a name="input_aws_config"></a> [aws\_config](#input\_aws\_config) | AWS configuration (mutually exclusive with application\_credential\_id, application\_credential\_secret and os\_auth\_url parameters) | <pre>object({<br/>    accessKeyId      = string<br/>    secretAccessKey  = string<br/>    region           = string<br/>    availabilityZone = string<br/>    baseVpc          = string<br/>    baseSubnet       = string<br/>    }<br/>  )</pre> | <pre>{<br/>  "accessKeyId": "",<br/>  "availabilityZone": "eu-central-1a",<br/>  "baseSubnet": "BaseSubnetA",<br/>  "baseVpc": "BaseNet",<br/>  "region": "eu-central-1",<br/>  "secretAccessKey": ""<br/>}</pre> | no |
| <a name="input_cert_manager_version"></a> [cert\_manager\_version](#input\_cert\_manager\_version) | Version of the cert-manager helm chart (v1.22 needs Kubernetes 1.34 or newer) | `string` | `"v1.22.0"` | no |
| <a name="input_certs_version"></a> [certs\_version](#input\_certs\_version) | Version of certs helm package | `string` | `"1.0.1"` | no |
| <a name="input_cnpg_version"></a> [cnpg\_version](#input\_cnpg\_version) | Version of the CloudNativePG operator helm chart (0.30.0 ships operator 1.31 for Kubernetes 1.35 to 1.37) | `string` | `"0.30.0"` | no |
| <a name="input_deploy_head_timeout"></a> [deploy\_head\_timeout](#input\_deploy\_head\_timeout) | Timeout for deploying crczp-head helm package in seconds | `number` | `3600` | no |
| <a name="input_enable_monitoring"></a> [enable\_monitoring](#input\_enable\_monitoring) | If Prometheus monitoring should be enabled | `bool` | `false` | no |
| <a name="input_gen_user_count"></a> [gen\_user\_count](#input\_gen\_user\_count) | Number of local users to generate | `number` | n/a | yes |
| <a name="input_gen_users_version"></a> [gen\_users\_version](#input\_gen\_users\_version) | Version of gen-users helm package | `string` | `"1.0.0"` | no |
| <a name="input_git_config"></a> [git\_config](#input\_git\_config) | Git configuration | <pre>object({<br/>    providers            = map(string)<br/>    user                 = string<br/>    ansibleNetworkingUrl = string<br/>    ansibleNetworkingRev = string<br/>    topologyCacheMode    = optional(string, "AGGRESSIVE")<br/>    }<br/>  )</pre> | <pre>{<br/>  "ansibleNetworkingRev": "v2.3.0",<br/>  "ansibleNetworkingUrl": "https://github.com/cyberrangecz/ansible-stage-one.git",<br/>  "providers": {},<br/>  "user": "git"<br/>}</pre> | no |
| <a name="input_head_host"></a> [head\_host](#input\_head\_host) | FQDN/IP address of node/LB, where head services are running | `string` | n/a | yes |
| <a name="input_head_version"></a> [head\_version](#input\_head\_version) | Version of head helm package | `string` | `"7.0.0"` | no |
| <a name="input_helm_repository"></a> [helm\_repository](#input\_helm\_repository) | Repository with head helm packages | `string` | `"oci://ghcr.io/cyberrangecz/stable"` | no |
| <a name="input_image_tags"></a> [image\_tags](#input\_image\_tags) | Image tag per head subchart, e.g. { training = "v3.3.0" }; subcharts left out keep the tag from the head chart | `map(string)` | `{}` | no |
| <a name="input_kubernetes_api_url"></a> [kubernetes\_api\_url](#input\_kubernetes\_api\_url) | Kubernetes API URL | `string` | `""` | no |
| <a name="input_kubernetes_token"></a> [kubernetes\_token](#input\_kubernetes\_token) | Token for authentication to Kubernetes API (AWS EKS) | `string` | `""` | no |
| <a name="input_netbird_domain"></a> [netbird\_domain](#input\_netbird\_domain) | Full FQDN where self-hosted NetBird is served (e.g. vpn.example.com). Setting this deploys NetBird and enables the sandbox integration; leaving it empty disables NetBird entirely. | `string` | `""` | no |
| <a name="input_netbird_self_signed"></a> [netbird\_self\_signed](#input\_netbird\_self\_signed) | Use a self-signed certificate instead of Let's Encrypt for the NetBird FQDN. | `bool` | `false` | no |
| <a name="input_netbird_tls_private_key"></a> [netbird\_tls\_private\_key](#input\_netbird\_tls\_private\_key) | Base64 encoded custom TLS private key for the NetBird host. If not specified together with netbird\_tls\_public\_key, a certificate is generated. | `string` | `""` | no |
| <a name="input_netbird_tls_public_key"></a> [netbird\_tls\_public\_key](#input\_netbird\_tls\_public\_key) | Base64 encoded custom TLS public key (certificate) for the NetBird host. If not specified together with netbird\_tls\_private\_key, a certificate is generated. | `string` | `""` | no |
| <a name="input_oidc_providers"></a> [oidc\_providers](#input\_oidc\_providers) | List of OIDC providers. Set issuerIdentifier and userInfoUrl to empty string if not used. | <pre>list(object({<br/>    url              = string<br/>    logoutUrl        = string<br/>    clientId         = string<br/>    label            = string<br/>    issuerIdentifier = string<br/>    userInfoUrl      = string<br/>    responseType     = string<br/>    refreshToken     = optional(bool)<br/>    }<br/>  ))</pre> | `[]` | no |
| <a name="input_os_auth_url"></a> [os\_auth\_url](#input\_os\_auth\_url) | OpenStack authentication URL (mutually exclusive with aws parameter) | `string` | `""` | no |
| <a name="input_os_console_type"></a> [os\_console\_type](#input\_os\_console\_type) | OpenStack console type (novnc, xvpvnc, spice-html5, rdp-html5, serial, webmks); null keeps the sandbox service default (OpenStack only) | `string` | `null` | no |
| <a name="input_os_region"></a> [os\_region](#input\_os\_region) | OpenStack region | `string` | `""` | no |
| <a name="input_postgres_version"></a> [postgres\_version](#input\_postgres\_version) | Version of postgres helm package | `string` | `"2.0.0"` | no |
| <a name="input_region"></a> [region](#input\_region) | AWS region | `string` | `"eu-central-1"` | no |
| <a name="input_self_signed"></a> [self\_signed](#input\_self\_signed) | Use selfsigned certificates instead of Let's Encrypt for fqdn | `bool` | `false` | no |
| <a name="input_smtp_config"></a> [smtp\_config](#input\_smtp\_config) | SMTP configuration for Sandbox Service notificatins | <pre>object({<br/>    smtp_server           = string<br/>    smtp_port             = number<br/>    smtp_encryption       = string<br/>    sender_email          = string<br/>    sender_email_password = string<br/>    }<br/>  )</pre> | <pre>{<br/>  "sender_email": "",<br/>  "sender_email_password": "",<br/>  "smtp_encryption": "",<br/>  "smtp_port": 25,<br/>  "smtp_server": ""<br/>}</pre> | no |
| <a name="input_tls_private_key"></a> [tls\_private\_key](#input\_tls\_private\_key) | Base64 encoded tls private key. If not specified, it will be generated. | `string` | `""` | no |
| <a name="input_tls_public_key"></a> [tls\_public\_key](#input\_tls\_public\_key) | Base64 encoded tls public key. If not specified, it will be generated | `string` | `""` | no |
| <a name="input_users"></a> [users](#input\_users) | Dictionary with with users, that should be created in CyberRangeCZ Platform. For users from external OIDC providers, set password to empty string. | <pre>map(<br/>    object({<br/>      iss              = string<br/>      email            = string<br/>      fullName         = string<br/>      givenName        = string<br/>      familyName       = string<br/>      admin            = bool<br/>      keycloakUsername = string<br/>      keycloakPassword = string<br/>      }<br/>  ))</pre> | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_keycloak_password"></a> [keycloak\_password](#output\_keycloak\_password) | Password for Keycloak admin users |
| <a name="output_monitoring_admin_password"></a> [monitoring\_admin\_password](#output\_monitoring\_admin\_password) | Password for Prometheus and Grafana admin users |
| <a name="output_netbird_owner_password"></a> [netbird\_owner\_password](#output\_netbird\_owner\_password) | Password of the first NetBird owner user |
<!-- END_TF_DOCS -->
