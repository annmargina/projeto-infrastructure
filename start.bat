@echo off
echo ========================================
echo Starting Kubernetes Deployment
echo ========================================
echo.

echo Checking if kubectl is available...
kubectl version --client >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: kubectl is not installed or not in PATH
    echo Please install kubectl first
    pause
    exit /b 1
)
echo kubectl found!
echo.

echo Checking cluster connection...
kubectl cluster-info >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Cannot connect to Kubernetes cluster
    echo Please ensure Docker Desktop/Minikube is running
    pause
    exit /b 1
)
echo Cluster is running!
echo.

echo Creating namespace...
kubectl apply -f k8s/namespace.yaml
echo.

echo Deploying Redis...
kubectl apply -f k8s/redis.deployment.yaml
echo.

echo Deploying Bootstorage service...
kubectl apply -f k8s/bootstorage.deployment.yaml
echo.

echo Deploying Expressed service...
kubectl apply -f k8s/expressed.deployment.yaml
echo.

echo Deploying Happy service...
kubectl apply -f k8s/happy.deployment.yaml
echo.

echo Deploying VueCalc frontend...
kubectl apply -f k8s/vuecalc.deployment.yaml
echo.

echo Deploying Ingress...
kubectl apply -f k8s/ingress.yaml
echo.

echo ========================================
echo Deployment complete!
echo ========================================
echo.
echo Waiting for pods to be ready...
kubectl wait --for=condition=ready pod -l app=vuecalc -n projeto --timeout=300s 2>nul
echo.

echo Checking deployment status:
kubectl get pods -n projeto
echo.
kubectl get services -n projeto
echo.

echo ========================================
echo Deployment complete!
echo ========================================
echo.
echo IMPORTANT: Due to WSL2 networking, you need to run port forwarding
echo to access the application from your Windows browser.
echo.
echo To access the application:
echo   1. Open a new terminal
echo   2. Run: access-app.bat
echo   3. Open browser to: http://localhost:8080
echo.
echo Alternative: Run this command manually:
echo   kubectl port-forward -n kube-system svc/traefik 8080:80
echo.
echo ========================================
echo Useful commands:
echo ========================================
echo Check status: kubectl get pods -n projeto
echo View logs:    kubectl logs -n projeto -l app=vuecalc
echo Access app:   Run access-app.bat in a new terminal
echo.
pause
