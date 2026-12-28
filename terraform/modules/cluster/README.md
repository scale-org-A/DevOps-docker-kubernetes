Módulo scaffold para provisionar um cluster gerenciado (AKS/EKS/GKE).

Instruções:
- Escolha o provedor desejado e implemente os recursos neste diretório.
- Deve exportar um kubeconfig ou configurar um provider "kubernetes" que permita aplicar manifests.

Exemplo:
- modules/cluster/aks/main.tf
- modules/cluster/gke/main.tf
- modules/cluster/eks/main.tf

Este repositório inclui apenas um scaffold; adapte conforme seu provedor e políticas de credenciais.
