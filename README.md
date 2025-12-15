# Student API - Hackathon Track 2

API REST para gestión de estudiantes con Spring Boot, PostgreSQL, Docker y Kubernetes.

## Características

- **API REST**: Endpoints GET y POST en `/v1/api/student`
- **Base de datos**: PostgreSQL en Neon
- **Puerto**: 8090 (configurable)
- **Containerización**: Docker
- **Orquestación**: Kubernetes con 3 réplicas

## Estructura de datos Student

```json
{
  "id": 1,
  "dni": "12345678",
  "firstName": "Luis",
  "lastName": "Valle",
  "promotion": "2024-I",
  "date": "2024-01-15"
}
```

## Ejecución Local

### Prerrequisitos
- Java 17
- Maven
- Docker (opcional)

### Ejecutar con Maven
```bash
./mvnw spring-boot:run
```

### Ejecutar con Docker
```bash
# Construir imagen
./mvnw clean package -DskipTests
docker build -t student-api .

# Ejecutar contenedor
docker run -p 8090:8090 student-api
```

## Endpoints

### GET /v1/api/student
Obtiene todos los estudiantes.

```bash
curl http://localhost:8090/v1/api/student
```

### POST /v1/api/student
Crea un nuevo estudiante.

```bash
curl -X POST http://localhost:8090/v1/api/student \
  -H "Content-Type: application/json" \
  -d '{
    "dni": "12345678",
    "firstName": "Luis",
    "lastName": "Valle", 
    "promotion": "2024-I",
    "date": "2024-01-15"
  }'
```

## Docker Hub

La imagen está disponible en: `luisvalle/ht-15-luis-valle`

### Construir y subir a Docker Hub
```bash
chmod +x build-and-push.sh
./build-and-push.sh
```

## Despliegue en Kubernetes

### Recursos creados:
- **Namespace**: `luisvalle-15-namespace`
- **Secret**: `luisvalle-15-secret` (puerto flexible)
- **Deployment**: `luisvalle-15-deployment` (3 réplicas)
- **Service**: `luisvalle-15-service`

### Desplegar
```bash
chmod +x deploy-k8s.sh
./deploy-k8s.sh
```

### Comandos manuales
```bash
# Crear namespace
kubectl apply -f k8s/namespace.yaml

# Crear secret
kubectl apply -f k8s/secret.yaml

# Crear deployment
kubectl apply -f k8s/deployment.yaml

# Crear service
kubectl apply -f k8s/service.yaml
```

### Verificar despliegue
```bash
kubectl get pods -n luisvalle-15-namespace
kubectl get services -n luisvalle-15-namespace
kubectl logs -f deployment/luisvalle-15-deployment -n luisvalle-15-namespace
```

## Configuración de Base de Datos

La aplicación se conecta automáticamente a la base de datos PostgreSQL en Neon:
- **Host**: ep-lucky-field-adk3hjqq-pooler.c-2.us-east-1.aws.neon.tech
- **Database**: neondb
- **SSL**: Requerido

## Variables de Entorno

- `PORT`: Puerto de la aplicación (default: 8090)

## Validaciones

- DNI único y requerido
- Todos los campos son obligatorios
- Formato de fecha válido
- Manejo de errores con mensajes descriptivos