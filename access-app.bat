@echo off
echo ========================================
echo Projeto Calculator - Access Setup
echo ========================================
echo.
echo Due to WSL2 networking, we need to forward the ingress to localhost.
echo.
echo Starting port forward from Traefik ingress to localhost:8080...
echo.
echo ========================================
echo Access your application at:
echo http://localhost:8080
echo ========================================
echo.
echo Press Ctrl+C to stop the port forward when done.
echo.

kubectl port-forward -n kube-system svc/traefik 8080:80
