@echo off
echo ========================================
echo Stopping Kubernetes Deployment
echo ========================================
echo.

echo Checking if kubectl is available...
kubectl version --client >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: kubectl is not installed or not in PATH
    pause
    exit /b 1
)
echo.

echo Checking cluster connection...
kubectl cluster-info >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Cannot connect to Kubernetes cluster
    pause
    exit /b 1
)
echo.

echo Deleting Ingress...
kubectl delete -f k8s/ingress.yaml --ignore-not-found=true
echo.

echo Deleting VueCalc frontend...
kubectl delete -f k8s/vuecalc.deployment.yaml --ignore-not-found=true
echo.

echo Deleting Happy service...
kubectl delete -f k8s/happy.deployment.yaml --ignore-not-found=true
echo.

echo Deleting Expressed service...
kubectl delete -f k8s/expressed.deployment.yaml --ignore-not-found=true
echo.

echo Deleting Bootstorage service...
kubectl delete -f k8s/bootstorage.deployment.yaml --ignore-not-found=true
echo.

echo Deleting Redis...
kubectl delete -f k8s/redis.deployment.yaml --ignore-not-found=true
echo.

echo Deleting namespace (this will cleanup any remaining resources)...
kubectl delete -f k8s/namespace.yaml --ignore-not-found=true
echo.

echo ========================================
echo Cleanup complete!
echo ========================================
echo.
echo Verifying cleanup:
kubectl get pods -n projeto 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Some resources may still be terminating...
) else (
    echo Namespace and all resources have been removed.
)
echo.
pause
