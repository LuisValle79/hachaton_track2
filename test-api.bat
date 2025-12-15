@echo off
echo Testing Student API...

echo.
echo 1. Testing GET /v1/api/student (should return empty list initially)
powershell -Command "Invoke-WebRequest -Uri 'http://localhost:8090/v1/api/student' -Method GET -UseBasicParsing | Select-Object StatusCode, Content"

echo.
echo.
echo 2. Testing POST /v1/api/student (creating a new student)
powershell -Command "Invoke-WebRequest -Uri 'http://localhost:8090/v1/api/student' -Method POST -ContentType 'application/json' -Body '{\"dni\":\"12345678\",\"firstName\":\"Luis\",\"lastName\":\"Valle\",\"promotion\":\"2024-I\",\"date\":\"2024-01-15\"}' -UseBasicParsing | Select-Object StatusCode, Content"

echo.
echo.
echo 3. Testing GET /v1/api/student (should return the created student)
powershell -Command "Invoke-WebRequest -Uri 'http://localhost:8090/v1/api/student' -Method GET -UseBasicParsing | Select-Object StatusCode, Content"

echo.
echo.
echo 4. Testing POST with duplicate DNI (should return error)
powershell -Command "try { Invoke-WebRequest -Uri 'http://localhost:8090/v1/api/student' -Method POST -ContentType 'application/json' -Body '{\"dni\":\"12345678\",\"firstName\":\"Ana\",\"lastName\":\"Garcia\",\"promotion\":\"2024-II\",\"date\":\"2024-02-15\"}' -UseBasicParsing | Select-Object StatusCode, Content } catch { Write-Host 'Error:' $_.Exception.Message }"

echo.
echo.
echo API testing completed!
pause