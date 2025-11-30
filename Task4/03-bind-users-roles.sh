#!/usr/bin/env bash
set -euo pipefail

echo "==> Связываем devops-admin с ClusterRole cluster-config-admin (кластерный администратор)"
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: devops-admin-cluster-config-admin
subjects:
  - kind: ServiceAccount
    name: devops-admin
    namespace: kube-system
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: cluster-config-admin
EOF

echo "==> Связываем security-ops с ClusterRole secrets-privileged-viewer"
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: security-ops-secrets-viewer
subjects:
  - kind: ServiceAccount
    name: security-ops
    namespace: kube-system
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: secrets-privileged-viewer
EOF

echo "==> Связываем cluster-viewer с ClusterRole cluster-readonly (глобальный read-only доступ)"
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: cluster-viewer-readonly
subjects:
  - kind: ServiceAccount
    name: cluster-viewer
    namespace: kube-system
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: cluster-readonly
EOF

echo "==> Связываем sales-dev с ClusterRole namespace-developer в namespace sales"
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: sales-dev-namespace-developer
  namespace: sales
subjects:
  - kind: ServiceAccount
    name: sales-dev
    namespace: sales
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: namespace-developer
EOF

echo "==> Связываем utilities-dev с ClusterRole namespace-developer в namespace utilities"
kubectl apply -f - <<'EOF'
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: utilities-dev-namespace-developer
  namespace: utilities
subjects:
  - kind: ServiceAccount
    name: utilities-dev
    namespace: utilities
roleRef:
  apiGroup: rbac.authorization.k8s.io
  kind: ClusterRole
  name: namespace-developer
EOF

echo "Готово: все привязки пользователей к ролям созданы."