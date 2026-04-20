# Partiamo dalla versione leggera
FROM alpine

# Imposta la cartella di lavoro
WORKDIR /app

# Installa le dipendenze di sistema necessarie per compilare
# Alpine è vuota, quindi aggiunge GCC, librerie C e header Python.
# --no-cache per non appesantire l'immagine finale.
RUN apk add --no-cache gcc musl-dev python3-dev libffi-dev py3-pip

# Copia i file di configurazione
COPY pyproject.toml .

# Installa le dipendenze Python
RUN pip3 install --no-cache-dir --break-system-packages .

# Copia il codice sorgente
COPY src/ ./src/

# Espone la porta
EXPOSE 8000

# Avvia l'app
CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8000"]