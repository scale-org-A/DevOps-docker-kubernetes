# k8s-diagnostics.ps1 — cole a saída aqui para eu analisar
# Uso: pwsh .\scripts\k8s-diagnostics.ps1

function tryRun {
  param($label, $cmd)
  Write-Output "--- $label ---"
  try {
    & $cmd 2>&1 | ForEach-Object { $_ }
  } catch {
    Write-Output "(command failed or not found)"
    Write-Output $_
  }
  Write-Output ""
}

tryRun 'PowerShell version' { $PSVersionTable }
tryRun 'kubectl version (client)' { kubectl version --client --short }
tryRun 'kubectl current-context' { kubectl config current-context }
tryRun 'kubectl config view --minify' { kubectl config view --minify }
tryRun 'kubectl cluster-info' { kubectl cluster-info }
tryRun 'kubectl get nodes' { kubectl get nodes -o wide }
tryRun 'kubectl get namespaces' { kubectl get ns }
tryRun 'kubectl get svc --all-namespaces (filter pedidos-service)' { kubectl get svc --all-namespaces -o wide | Select-String pedidos-service }
tryRun 'kubectl get pods --all-namespaces (filter pedidos app label)' { kubectl get pods --all-namespaces -o wide | Select-String pedidos }
tryRun 'minikube status (if installed)' { minikube status }
tryRun 'kind get clusters (if installed)' { kind get clusters }
tryRun 'docker info (check Docker Desktop)' { docker info }
tryRun 'aws eks list-clusters (if aws cli configured)' { aws eks list-clusters }

Write-Output '--- End diagnostics ---'
