# Base mínima con Python
FROM python:3.12-slim


# Evita bytecode y logs bufferizados
ENV PYTHONDONTWRITEBYTECODE=1 \
PYTHONUNBUFFERED=1


# Crea usuario no-root
RUN useradd -m appuser
WORKDIR /app


# Instala dependencias del sistema si se requieren (comentado por ahora)
# RUN apt-get update && apt-get install -y --no-install-recommends \
# build-essential && rm -rf /var/lib/apt/lists/*


# Instala dependencias de Python
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt


# Copia el código
COPY app ./app


# Expone puerto de Uvicorn
EXPOSE 8000


# Cambia a usuario sin privilegios
USER appuser


# Comando
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]