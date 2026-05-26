<p align='center'> 
  <img src="https://capsule-render.vercel.app/api?type=waving&height=200&color=80354A&text=Punto%201%20-%20AWS%20Lambda&fontColor=FFFFFF&desc=Sistemas%20Operativos%20(2026-1)&fontAlignY=30&descAlignY=54"/> 
</p>

<p align='center'>
  <img src="https://64.media.tumblr.com/a6b285a68a3ce13b94b191514634ebe2/2d4a69e4bb9eff47-1a/s1280x1920/d6e4ed08a45ceba949a27893fb109d9dbd6ba362.pnj" alt="anime image" />
</p>

<p align='center'>
  <img src="https://capsule-render.vercel.app/api?type=rect&height=5&color=80354A&reversal=false&fontAlignY=40&fontColor=FFFFFF&fontSize=60"/>
</p>

# Punto 1 – Despliegue de FastAPI en AWS Lambda con Docker

Este repositorio corresponde al **Punto 1** del examen final de Sistemas Operativos 2026-1. Aqui se incluye todo lo necesario para el despliegue de una aplicacion FastAPI en AWS Lambda utilizando un contenedor Docker y un repositorio en Amazon ECR.

## Descripcion del punto

A partir del proyecto `lambda_final` basado en FastAPI, se realiza el despliegue en AWS Lambda cumpliendo con los siguientes pasos:

- Creacion de un `Dockerfile` compatible con AWS Lambda.
- Desarrollo de un script en Bash para:
  - Construir la imagen de Docker.
  - Etiquetarla con `latest`.
  - Subirla al container registry de AWS (ECR).
- Creacion de una funcion Lambda a partir de la imagen almacenada en ECR.
- Configuracion de una Lambda Function URL para exponer la aplicacion.
- Pruebas externas del servicio usando `curl` contra los endpoints de la API.

## Contenido del repositorio

Este repositorio incluye:

- `app.py`: Aplicacion FastAPI integrada con Mangum para correr en Lambda.
- `requirements.txt`: Dependencias del proyecto.
- `Dockerfile`: Definicion de la imagen Docker compatible con AWS Lambda.
- `deploy_ecr.sh`: Script en Bash para construir y subir la imagen a Amazon ECR.
- Capturas de pantalla relevantes (si se incluyen en el pdf), tales como:
  - Ejecucion del script Bash y push a ECR.
  - Imagen publicada en el repositorio de ECR.
  - Configuracion de la Lambda Function URL.
  - Pruebas con `curl` a los endpoints de la API.

<p align='center'>
  <img src="https://capsule-render.vercel.app/api?type=rect&height=5&color=80354A&reversal=false&fontAlignY=40&fontColor=FFFFFF&fontSize=60"/>
</p>
