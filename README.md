# Loja Veloz - Plataforma Pedidos. (MVP)

> 🎬 **Vídeo de apresentação:** [https://youtu.be/5Owqzi9lA3s](https://youtu.be/5Owqzi9lA3s)

Este repositório contém um MVP para a Loja Veloz que cobre:
- Ambiente local com Docker Compose
- Conteinerização (Java Spring Boot, multi-stage, Alpine runtime)
- Manifests Kubernetes para produção mínima (Deployments, Services, ConfigMap, Secret, PVC, HPA)
- Observabilidade básica (Prometheus, Grafana, OpenTelemetry Collector)
- CI/CD (GitHub Actions) para build, testes, scan e push para GHCR
- Esqueleto Terraform para provisionar EKS (AWS)

Requisitos
- Docker & Docker Compose
- kubectl
- Terraform (para EKS)
- AWS CLI / credenciais para aplicar Terraform no AWS

Execução local (desenvolvimento)
1. Build das imagens e subir serviços com Docker Compose:

```bash
# opcional: export .env com credenciais
docker compose up --build
```

2. Acessar endpoints de saúde
- API Gateway: http://localhost:8080/gateway/ping
- Pedidos: http://localhost:8081/pedidos/ping
- Pagamentos: http://localhost:8082/pagamentos/ping
- Estoque: http://localhost:8083/estoque/ping

Kubernetes (deploy em cluster configurado)

> ⚠️ **Pré-requisito:** as imagens Docker precisam estar buildadas localmente antes de aplicar os manifests.
> Os manifests usam `imagePullPolicy: Never` apontando para imagens locais.
> Rode o comando abaixo **antes** de qualquer `kubectl apply`:
>
> ```bash
> docker compose build
> ```

1. Criar o namespace:

```bash
kubectl apply -f k8s/kustomize/base/namespace.yaml
```

2. Aplicar manifests (MySQL + serviços + observabilidade):

```bash
kubectl apply -f k8s/mysql-pvc.yaml -n loja-veloz
kubectl apply -f k8s/mysql-config-secret.yaml -n loja-veloz
kubectl apply -f k8s/mysql-deployment.yaml -n loja-veloz
kubectl apply -f k8s/mysql-service.yaml -n loja-veloz
kubectl apply -f k8s/api-gateway-deployment.yaml -n loja-veloz
kubectl apply -f k8s/api-gateway-service.yaml -n loja-veloz
kubectl apply -f k8s/pedidos-v1.yaml -n loja-veloz
kubectl apply -f k8s/pedidos-service.yaml -n loja-veloz
kubectl apply -f k8s/pedidos-hpa.yaml -n loja-veloz
kubectl apply -f k8s/pagamentos-deployment.yaml -n loja-veloz
kubectl apply -f k8s/pagamentos-service.yaml -n loja-veloz
kubectl apply -f k8s/estoque-deployment.yaml -n loja-veloz
kubectl apply -f k8s/estoque-service.yaml -n loja-veloz
```

3. Verificar se tudo está rodando:

```bash
kubectl get all -n loja-veloz
```

Observabilidade
- Prometheus UI: `kubectl port-forward svc/prometheus-service 9090:9090`
- Grafana UI: `kubectl port-forward svc/grafana-service 3000:3000` (user: admin / password: admin123)
- OTel Collector: `kubectl port-forward svc/otel-collector 4317:4317`

CI/CD (GitHub Actions)
- Workflow: `.github/workflows/ci-cd.yml`
- Para publicar imagens no GHCR configure o secret `GHCR_TOKEN` com um Personal Access Token com `write:packages` e `read:packages`.

Terraform (EKS)
- Scaffold em `terraform/modules/cluster/eks` usando `terraform-aws-modules/eks/aws`.
- Antes de rodar, configure `AWS_ACCESS_KEY_ID` e `AWS_SECRET_ACCESS_KEY` no ambiente ou use AWS CLI auth.


