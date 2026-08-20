# data "aws_eks_cluster" "cluster" {
#   name = module.eks-cluster.cluster_name
#   depends_on = [module.eks-cluster]
# }

data "aws_eks_cluster_auth" "cluster" {
  name = module.eks-cluster.cluster_name
}

# config kubernetes
provider "kubernetes" {
  #alias                  = "eks"
  host                   = module.eks-cluster.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks-cluster.cluster_certificate_auth)
  token                  = data.aws_eks_cluster_auth.cluster.token
}

# provider "kustomization" {
#   kubeconfig_path = "~/.kube/config"
#   }

provider "helm" {
  kubernetes = {
    host                    = module.eks-cluster.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks-cluster.cluster_certificate_auth)
    token                  = data.aws_eks_cluster_auth.cluster.token
  }
}



# Build kubeconfig in memory (note the quoted key "current-context")
locals {
  kubeconfig = {
    apiVersion = "v1"
    kind       = "Config"

    clusters = [{
      name    = module.eks-cluster.cluster_name
      cluster = {
        server                   = module.eks-cluster.cluster_endpoint
        certificate-authority-data = module.eks-cluster.cluster_certificate_auth  # base64 stays here
      }
    }]

    users = [{
      name = module.eks-cluster.cluster_name
      user = {
        token = data.aws_eks_cluster_auth.cluster.token
      }
    }]

    contexts = [{
      name    = module.eks-cluster.cluster_name
      context = {
        cluster = module.eks-cluster.cluster_name
        user    = module.eks-cluster.cluster_name
      }
    }]

    "current-context" = module.eks-cluster.cluster_name
  }
}

# Provider uses inline kubeconfig; no file, no KUBE_CONFIG_PATH needed
provider "kustomization" {
  kubeconfig_raw = yamlencode(local.kubeconfig)
  # context = var.cluster_name   # optional; default uses current-context above
}
 

