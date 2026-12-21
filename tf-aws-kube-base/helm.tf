data "aws_security_group" "eks_ingress" {
  name = "eks-ingress-sg"
}

resource "helm_release" "traefik" {
  name             = "traefik"
  repository       = "https://traefik.github.io/charts"
  chart            = "traefik"
  version          = "43.3.1"
  namespace        = "kube-system"
  create_namespace = true

  values = [
    <<EOF
service:
  annotations:
    service.beta.kubernetes.io/aws-load-balancer-security-groups: "${data.aws_security_group.eks_ingress.id}"
    service.beta.kubernetes.io/aws-load-balancer-scheme: "internet-facing"
  spec:
    type: LoadBalancer

ingressRoute:
  dashboard:
    enabled: true

ingressClass:
  enabled: true
  isDefaultClass: true

EOF
  ]
}
