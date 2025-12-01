@echo off
echo Starting Kubernetes Dashboard...
echo.
echo Dashboard will be available at:
echo http://localhost:8001/api/v1/namespaces/kubernetes-dashboard/services/https:kubernetes-dashboard:/proxy/
echo.
echo The access token is in: dashboard-token.txt
echo.
echo Press Ctrl+C to stop the proxy
echo.
kubectl proxy
