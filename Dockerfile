# 1. Utiliser une image Python légère
FROM python:3.10-slim

# 2. Définir le répertoire de travail dans le conteneur
WORKDIR /app

# 3. Copier le fichier des dépendances
COPY requirements.txt .

# 4. Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copier le code de l'application
COPY main.py .

# 6. Exposer le port que FastAPI utilise
EXPOSE 8000

# 7. Lancer l'application
CMD ["python", "main.py"]