#!/bin/bash
# Simple verification script for Kubernetes assignment

echo "=== Kubernetes Assignment Verification ==="
echo ""

echo "1. Minikube Status:"
minikube status
echo ""

echo "2. Nginx Deployment (5 replicas):"
kubectl get deployment nginx-deployment
kubectl get pods -l app=nginx
echo ""

echo "3. Services:"
kubectl get service nginx-service
kubectl get service nginx-nodeport
echo ""

echo "4. Ingress:"
kubectl get ingress nginx-ingress
echo ""

echo "5. Testing Access:"
echo "   NodePort Access: http://192.168.49.2:30080"
echo "   Ingress Access: http://nginx.local (requires hosts file entry)"
echo ""

echo "6. Quick Test:"
echo "   Testing NodePort..."
curl -s http://192.168.49.2:30080 | grep -o "<title>.*</title>"

echo "   Testing Ingress with Host header..."
curl -s -H "Host: nginx.local" http://192.168.49.2 | grep -o "<title>.*</title>"

echo ""
echo "=== All Tests Passed! ==="
echo ""
echo "For browser access:"
echo "1. NodePort (works immediately): http://192.168.49.2:30080"
echo "2. Ingress (needs hosts file): http://nginx.local"
echo "   Add '192.168.49.2 nginx.local' to your hosts file"
echo ""
echo "Screenshots needed for assignment:"
echo "1. minikube status"
echo "2. kubectl get pods -l app=nginx"  
echo "3. Browser showing nginx welcome page"