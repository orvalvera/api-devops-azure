# API DevOps en Azure

Backend de Express de la materia Infraestructura y Cómputo en la Nube, basado en el repositorio del profesor ([fabriciosuarezd/back](https://github.com/fabriciosuarezd/back)).

El proyecto se empaqueta con Docker y se despliega automáticamente en Azure con GitHub Actions cada vez que se hace push a la rama `main`.

## Flujo

1. Push a `main`.
2. GitHub Actions construye la imagen con el `Dockerfile`.
3. La imagen se sube a Azure Container Registry (`orvaldevops1203`).
4. Se actualiza el contenedor de la Web App `api-devops-orval-1203`.

## Endpoints

- `GET /`
- `GET /api/saludo/:nombre`

URL: https://api-devops-orval-1203.azurewebsites.net/api/saludo/Azure

## Ejecutar con Docker

```bash
docker build -t backend-devops .
docker run -p 3000:3000 backend-devops
```
