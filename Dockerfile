# Imagen base pequeña
FROM python:3.12-slim
# Carpeta de trabajo dentro del contenedor
WORKDIR /app
# Copiar el código
COPY app/app.py .
# Usuario sin privilegios (buena práctica de seguridad)
RUN useradd --create-home appuser
USER appuser
# Comando que se ejecuta al iniciar el contenedor
CMD ["python", "app.py"]
