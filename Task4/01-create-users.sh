#!/usr/bin/env bash
set -euo pipefail

echo "==> Создаём namespaces по доменам бизнеса"
kubectl create namespace sales --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace utilities --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace finance --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace data --dry-run=client -o yaml | kubectl apply -f -

echo "==> Создаём service accounts для имитации пользователей"

# Платформенная команда / DevOps (кластерные администраторы)
kubectl create serviceaccount devops-admin -n kube-system --dry-run=client -o yaml | kubectl apply -f -

# Специалист по ИБ / команда безопасности
kubectl create serviceaccount security-ops -n kube-system --dry-run=client -o yaml | kubectl apply -f -

# Глобальный read-only пользователь (например, аудиторы/аналитики)
kubectl create serviceaccount cluster-viewer -n kube-system --dry-run=client -o yaml | kubectl apply -f -

# Разработчики домена продаж
kubectl create serviceaccount sales-dev -n sales --dry-run=client -o yaml | kubectl apply -f -

# Разработчики домена ЖКУ
kubectl create serviceaccount utilities-dev -n utilities --dry-run=client -o yaml | kubectl apply -f -

echo "Готово: namespaces и service accounts созданы."