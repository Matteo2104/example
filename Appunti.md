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


