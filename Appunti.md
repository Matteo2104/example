# Appunti

### Template

### Virtual Environment
Prima di iniziare a sviluppare occorre isolare il progetto affinchè tutti i pacchetti che vengono scaricati durante lo sviluppo afferiscano unicamente al progetto stesso e non siano accessibili da fuori. Questo tipicamente viene gestito con i seguenti tre comandi:

```
python3 -m venv .virtualenv
source .virtualenv/bin/activate
deactivate
```

### Dependencies
Per installare nuove dipendenze, è sufficiente inserire nel file pyproject.toml le nuove librerie e poi lanciare:

```
pip install .
```

### API Rest

Un'architettura a microservizi è strutturata in modo tale che l'applicazione non sia monolitica ma scomposta in piccole unità auto consistenti che vengono interrogate mediante richieste HTTP. In particolare, il codice mette a disposizione queste funzioni, o appunto API, accessibili mediante le 4 possibili seguenti chiamate:
- GET
- POST
- PUT
- DELETE
Queste 4 chiamate permettono di interrogare l'applicazione su ciascuna singola unità in modo indipendente.

### Docker

Per containerizzare l'applicazione è possibile creare un'immagine nel quale confinare l'intero software. Il comando docker

```
docker pull 'nome-immagine'
```

permette di scaricare l'immagine che rappresenta un file di lettura che contiene le istruzioni per poter implementare un container. Un container è l'implementazione fisica di un'immagine. Tutto questo può essere fatto più comodamente con Dockerfile, dove vengono definite uan serie di regole per personalizzare una immagine pre-esistente.

Per costruire l'immagine si lancia il comando:

```
docker build -t 'nome-immagine' .
```

e per avviare il container il comando:

```
docker run -p 8000:8000 'nome-immagine'  
```

### 