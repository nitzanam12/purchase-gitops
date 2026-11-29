# Purchase GitOps

GitOps configuration for deploying and managing the Purchase Application on Amazon EKS using Helm and Argo CD.

## Components

- **Argo CD:** GitOps deployment management.
- **Helm:** Kubernetes application configuration.
- **AWS Load Balancer Controller:** External application access.
- **Strimzi:** Apache Kafka management.
- **HashiCorp Vault:** Secrets management.
- **Prometheus and Grafana:** Monitoring and visualization.
- **Loki and Alloy:** Centralized logging.
- **HPA and KEDA:** Application autoscaling.
- **Network Policies:** Network isolation and access control.

## CI

GitHub Actions performs Helm linting, manifest rendering, Kubernetes schema validation, and shell script validation.

## Related Repositories

- [Application](https://github.com/nitzanam12/purchase-app)
- [Infrastructure](https://github.com/nitzanam12/purchase-infrastructure)