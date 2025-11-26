# 🍎 Guida Installazione Fooocus su Mac M5

## 📋 Specifiche del tuo sistema
- **Chip**: Apple M5
- **RAM**: 24 GB
- **Python attuale**: 3.12.7 (richiesto: 3.10)

---

## 🚀 Installazione Passo-Passo

### Passo 1: Installare Miniforge (Conda per Apple Silicon)

Miniforge è la versione di Conda ottimizzata per Apple Silicon.

```bash
# Scarica Miniforge
curl -L -O "https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-MacOSX-arm64.sh"

# Installa Miniforge
bash Miniforge3-MacOSX-arm64.sh -b

# Inizializza conda per zsh
~/miniforge3/bin/conda init zsh

# Riavvia il terminale o esegui:
source ~/.zshrc
```

### Passo 2: Creare l'ambiente Conda con Python 3.10

```bash
# Vai nella cartella Fooocus
cd /Users/giocasu/Documents/vario-codice/Fooocus

# Crea l'ambiente usando il file environment.yaml
conda env create -f environment.yaml

# Attiva l'ambiente
conda activate fooocus
```

### Passo 3: Installare PyTorch con supporto MPS (Metal)

```bash
# Assicurati che l'ambiente sia attivo
conda activate fooocus

# Installa PyTorch ottimizzato per Apple Silicon
pip install torch torchvision torchaudio
```

### Passo 4: Installare le dipendenze di Fooocus

```bash
# Installa tutte le dipendenze
pip install -r requirements_versions.txt
```

### Passo 5: Avviare Fooocus

```bash
# Avvio base
python entry_with_update.py

# Avvio CONSIGLIATO per Mac (migliori performance)
python entry_with_update.py --disable-offload-from-vram

# Per la modalità anime
python entry_with_update.py --disable-offload-from-vram --preset anime

# Per la modalità realistica
python entry_with_update.py --disable-offload-from-vram --preset realistic
```

---

## ⚡ Script di Avvio Rapido

Dopo l'installazione, usa questi comandi per avviare:

```bash
# Avvio rapido (copia e incolla tutto insieme)
cd /Users/giocasu/Documents/vario-codice/Fooocus && \
conda activate fooocus && \
python entry_with_update.py --disable-offload-from-vram
```

---

## 🔧 Risoluzione Problemi

### Problema: "Conda command not found"
```bash
source ~/.zshrc
# oppure riavvia il terminale
```

### Problema: Velocità lenta
```bash
# Usa questo flag per migliorare le performance
python entry_with_update.py --disable-offload-from-vram
```

### Problema: Errori di memoria
Con 24GB di RAM dovresti essere a posto, ma se hai problemi:
```bash
# Chiudi altre applicazioni e usa
python entry_with_update.py --always-low-vram
```

### Problema: Errori durante l'installazione pip
```bash
# Aggiorna pip
pip install --upgrade pip

# Prova a reinstallare le dipendenze
pip install -r requirements_versions.txt --force-reinstall
```

---

## 📊 Performance Attese

| Operazione | Tempo stimato M5 |
|------------|------------------|
| Caricamento modello | 30-60 secondi |
| Generazione immagine (1024x1024) | 60-120 secondi |
| Prima esecuzione | Più lenta (download modelli ~6GB) |

**Nota**: La prima esecuzione scaricherà automaticamente i modelli (~6GB).

---

## 🎨 Utilizzo

Una volta avviato, Fooocus aprirà automaticamente il browser su:
```
http://127.0.0.1:7865
```

Se non si apre automaticamente, copia questo URL nel browser.

---

## 📁 Dove sono salvate le immagini?

Le immagini generate vengono salvate in:
```
/Users/giocasu/Documents/vario-codice/Fooocus/outputs/
```

---

## 🛑 Come fermare Fooocus

Premi `Ctrl+C` nel terminale dove è in esecuzione.

---

## 🔄 Aggiornamenti futuri

```bash
cd /Users/giocasu/Documents/vario-codice/Fooocus
git pull
conda activate fooocus
pip install -r requirements_versions.txt
```
