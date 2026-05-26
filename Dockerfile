# Imagen base oficial de AWS Lambda para Python 3.11
FROM public.ecr.aws/lambda/python:3.11

# Directorio de trabajo donde Lambda busca el codigo
WORKDIR ${LAMBDA_TASK_ROOT}

# Copiar los requisitos e instalar dependencias en LAMBDA_TASK_ROOT
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt --target "${LAMBDA_TASK_ROOT}"

# Copiar el codigo de la aplicacion
COPY app.py .

# Handler que Lambda debe invocar
# Formato: "archivo.nombre_variable_handler"
CMD ["app.mangum_handler"]
