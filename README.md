# Backend simple - Práctica Infraestructura y Cómputo en la Nube

Backend mínimo con Express y dos endpoints, pensado para correr dentro de la VM de Multipass en el puerto 3000.

## Instalación

```bash
npm install
```

## Ejecución

```bash
npm start
```

El servidor queda escuchando en `http://0.0.0.0:3000`, accesible desde fuera de la VM usando su IP (ej. `http://IP_DE_TU_VM:3000`).

## Endpoints

### 1. GET `/`
Devuelve un mensaje de bienvenida y la hora del servidor.

**Ejemplo de respuesta:**
```json
{
  "mensaje": "Backend de prueba corriendo correctamente",
  "curso": "Infraestructura y Cómputo en la Nube",
  "hora_servidor": "2026-09-15T18:32:10.123Z"
}
```

### 2. GET `/api/saludo/:nombre`
Recibe un nombre por la URL y devuelve un saludo personalizado.

**Ejemplo:** `GET /api/saludo/Fabricio`

**Ejemplo de respuesta:**
```json
{
  "mensaje": "Hola, Fabricio! Bienvenido a la práctica de Node.js."
}
```

## Nota de firewall

Si vas a probar este backend desde Postman fuera de la VM, recuerda abrir el puerto en el firewall:

```bash
sudo ufw allow 3000
```

## Despliegue en Azure

Esta copia parte del [backend de la práctica](https://github.com/fabriciosuarezd/back).
Conserva ambos endpoints y agrega el encabezado `X-App-Revision` para identificar el
commit que está sirviendo la API.

### Probar con Docker

```sh
docker build -t backend-devops:local .
docker run --rm -p 127.0.0.1:3000:3000 backend-devops:local
```

En Postman, envía `GET http://127.0.0.1:3000/api/saludo/Azure`.

### CI/CD

Cada push a `main` ejecuta `.github/workflows/desplegar.yml`. El workflow
prueba la imagen antes de publicarla, etiqueta la imagen con el SHA del commit,
actualiza el contenedor principal y verifica que el mismo SHA responda por HTTPS.

En GitHub Actions, configura las variables `ACR_NAME`, `ACR_LOGIN_SERVER`,
`AZURE_RESOURCE_GROUP`, `AZURE_WEBAPP_NAME` y `AZURE_API_URL`. Guarda
`AZURE_CLIENT_ID`, `AZURE_TENANT_ID` y `AZURE_SUBSCRIPTION_ID` en GitHub
Secrets. La identidad de despliegue necesita una credencial federada cuyo sujeto coincida exactamente con el que emite GitHub
para la rama `main`. El sujeto puede incluir los identificadores del propietario
y del repositorio. La identidad requiere `AcrPush` en ACR y
`Website Contributor` en la Web App. La identidad administrada del sitio
necesita `AcrPull` en ACR. El contenedor principal escucha en el puerto 3000.
