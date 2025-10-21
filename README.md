# Kubernetes Mini-Project with Minikube

## Objective

Set up a local Kubernetes cluster using Minikube, deploy an Nginx application with multiple replicas, expose it using a Service, configure Ingress, and verify it via a web browser.

## Prerequisites

Before starting this project, ensure you have the following installed:

1. **Docker Desktop** - Required for Minikube driver
2. **Minikube** - For local Kubernetes cluster
3. **kubectl** - Kubernetes command-line tool
4. **Administrator privileges** - Required for modifying hosts file

## Installation Instructions

### 1. Install Docker Desktop

- Download from: https://www.docker.com/products/docker-desktop
- Install and start Docker Desktop
- Ensure Docker is running before proceeding

### 2. Install Minikube

```powershell
# Using Chocolatey
choco install minikube

# Or download directly from: https://minikube.sigs.k8s.io/docs/start/
```

### 3. Install kubectl

```powershell
# Using Chocolatey
choco install kubernetes-cli

# Or download from: https://kubernetes.io/docs/tasks/tools/install-kubectl-windows/
```

## Project Structure

```
k8-assignment/
├── deployment.yaml       # Nginx deployment with 5 replicas
├── service.yaml         # ClusterIP service to expose pods
├── ingress.yaml         # Ingress resource for external access
├── nodeport-service.yaml # NodePort service for direct access
├── verify.sh           # Verification script
└── README.md           # This documentation
```

## Manual Setup Instructions

### Step 1: Start Minikube

```bash
# Start Minikube with appropriate resources
minikube start --cpus=2 --memory=4g --driver=docker

# Verify cluster is running
minikube status
```

### Step 2: Enable Ingress Addon

```bash
# Enable the ingress addon
minikube addons enable ingress

# Verify ingress controller is running
kubectl get pods -n ingress-nginx
```

### Step 3: Deploy the Application

```bash
# Apply the deployment
kubectl apply -f deployment.yaml

# Apply the service
kubectl apply -f service.yaml

# Apply the ingress
kubectl apply -f ingress.yaml

# Apply NodePort service for browser access
kubectl apply -f nodeport-service.yaml
```

### Step 4: Verify Deployment

```bash
# Check if all 5 pods are running
kubectl get pods -l app=nginx

# Check deployment status
kubectl get deployments

# Check services
kubectl get services

# Check ingress
kubectl get ingress
```

### Step 5: Access the Application in Browser

For WSL users with Minikube Docker driver, use the service tunnel:

#### Method 1: Minikube Service Tunnel (Recommended)

```bash
# Start the service tunnel (keep terminal open)
minikube service nginx-nodeport

# Expected output:
# http://127.0.0.1:43079
# ❗ Because you are using a Docker driver on linux, the terminal needs to be open to run it.

# Copy the URL and open in Windows browser
# Keep the terminal open while browsing
# Press Ctrl+C when done
```

#### Method 2: Port Forward (Alternative)

```bash
# Start port forwarding (keep terminal open)
kubectl port-forward service/nginx-nodeport 8080:80

# Open browser to: http://localhost:8080
# Keep the terminal open while browsing
# Press Ctrl+C when done
```

#### Method 3: Direct Access (Limited)

```bash
# Get Minikube IP
minikube ip

# Try direct access (may not work from Windows browser)
# http://<minikube-ip>:30080
```

### Step 6: Take Screenshots

1. **Minikube Status**: `minikube status`
2. **5 Nginx Pods**: `kubectl get pods -l app=nginx`
3. **Browser**: Use Method 1 or 2 above to access and screenshot the Nginx welcome page

## Quick Setup and Verification

### Run the verification script:

```bash
chmod +x verify.sh
./verify.sh
```

### For browser access:

```bash
# Start service tunnel for browser access
minikube service nginx-nodeport

# Keep terminal open and use the provided URL in browser
```

## File Explanations

### deployment.yaml

- Creates a Deployment named `nginx-deployment`
- Specifies 5 replicas of Nginx pods
- Uses the latest Nginx image
- Includes resource limits for better resource management

### service.yaml

- Creates a ClusterIP service named `nginx-service`
- Exposes port 80 to access the Nginx pods
- Uses label selector to target Nginx pods

### nodeport-service.yaml

- Creates a NodePort service named `nginx-nodeport`
- Exposes the service on port 30080 for external access
- Enables browser access via service tunnel

### ingress.yaml

- Creates an Ingress resource named `nginx-ingress`
- Routes traffic from `nginx.local` to the Nginx service
- Enables external access to the application

## Verification Commands

```bash
# Check cluster status
minikube status

# View all resources
kubectl get all

# View pods with labels
kubectl get pods --show-labels

# Describe deployment
kubectl describe deployment nginx-deployment

# View pod logs
kubectl logs -l app=nginx

# Access Minikube dashboard
minikube dashboard

# Run verification script
./verify.sh
```

## Troubleshooting

### Common Issues

1. **Minikube won't start**

   - Ensure Docker Desktop is running
   - Try: `minikube delete` then `minikube start`

2. **Pods stuck in Pending state**

   - Check cluster resources: `kubectl describe nodes`
   - Verify Docker has enough resources allocated

3. **Ingress not working**

   - Ensure ingress addon is enabled: `minikube addons list`
   - Check ingress controller: `kubectl get pods -n ingress-nginx`

4. **Can't access in browser (WSL users)**
   - Use `minikube service nginx-nodeport` and keep terminal open
   - Alternative: `kubectl port-forward service/nginx-nodeport 8080:80`
   - The tunnel must stay active for browser access

### Useful Debug Commands

```bash
# Check events
kubectl get events --sort-by=.metadata.creationTimestamp

# Describe resources
kubectl describe pod <pod-name>
kubectl describe service nginx-service
kubectl describe ingress nginx-ingress

# Service tunnel for browser access
minikube service nginx-nodeport

# Port forward (alternative access method)
kubectl port-forward service/nginx-service 8080:80
# Then access: http://localhost:8080
```

## Cleanup

To clean up the resources:

```bash
# Delete all resources
kubectl delete -f ingress.yaml
kubectl delete -f service.yaml
kubectl delete -f nodeport-service.yaml
kubectl delete -f deployment.yaml

# Stop Minikube
minikube stop

# Delete Minikube cluster (optional)
minikube delete
```

## Screenshots Required for Assignment

1. **Minikube cluster running**

   - Command: `minikube status`
   - Screenshot showing cluster is running

2. **Pods showing 5 replicas**

   - Command: `kubectl get pods -l app=nginx`
   - Screenshot showing 5 nginx pods in Running state

3. **Web browser displaying Nginx welcome page**
   - Use: `minikube service nginx-nodeport` (keep terminal open)
   - Copy the provided URL and open in browser
   - Screenshot of the Nginx welcome page

## Assignment Deliverables Checklist

- ✅ deployment.yaml - Nginx deployment with 5 replicas
- ✅ service.yaml - ClusterIP service to expose the deployment
- ✅ ingress.yaml - Ingress resource for external access
- ✅ nodeport-service.yaml - NodePort service for browser access
- ✅ verify.sh - Verification script
- ✅ Setup documentation and instructions
- 📸 Screenshot: Minikube cluster running (`minikube status`)
- 📸 Screenshot: 5 Nginx pod replicas (`kubectl get pods -l app=nginx`)
- 📸 Screenshot: Nginx welcome page in browser (`minikube service nginx-nodeport`)

## Additional Resources

- [Minikube Documentation](https://minikube.sigs.k8s.io/docs/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [kubectl Cheat Sheet](https://kubernetes.io/docs/reference/kubectl/cheatsheet/)
- [Nginx Docker Image](https://hub.docker.com/_/nginx)

---

**Note**: This project demonstrates basic Kubernetes concepts including Deployments, Services, and Ingress. It's designed for learning purposes and local development.
