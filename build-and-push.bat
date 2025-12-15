@echo off
echo Building Maven project...
call mvnw.cmd clean package -DskipTests

echo Building Docker image...
docker build -t luisvalle/ht-15-luis-valle:latest .

echo Tagging for Docker Hub...
docker tag luisvalle/ht-15-luis-valle:latest luisvalle/ht-15-luis-valle:v1.0

echo Pushing to Docker Hub...
docker push luisvalle/ht-15-luis-valle:latest
docker push luisvalle/ht-15-luis-valle:v1.0

echo Build and push completed!
pause