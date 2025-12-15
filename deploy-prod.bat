@echo off
echo Starting RevTicket Production Deployment...

REM Pull latest images from Docker Hub
echo Pulling latest images...
docker-compose -f docker-compose.prod.yml pull

REM Start services
echo Starting services...
docker-compose -f docker-compose.prod.yml up -d

REM Wait for services to start
echo Waiting for services to start...
timeout /t 30

REM Check service health
echo Checking service health...
for /l %%i in (8080,1,8091) do (
    echo Checking port %%i...
    curl -s http://localhost:%%i/actuator/health > nul 2>&1
    if errorlevel 1 (
        echo Port %%i: Not Ready
    ) else (
        echo Port %%i: Ready
    )
)

echo.
echo Deployment complete!
echo Frontend: http://localhost:4200
echo API Gateway: http://localhost:8080
echo Consul: http://localhost:8500