# 🍎 Installazione Fooocus su Mac Apple Silicon (M1/M2/M3/M4/M5)

## 🚀 Installazione

```bash
git clone https://github.com/YOUR_USERNAME/Fooocus.git
cd Fooocus
./install_venv.sh
./run_venv.sh
```

La prima esecuzione scaricherà i modelli (~6GB).

---

## ⚡ Avvii successivi

```bash
cd Fooocus
./run_venv.sh
```

L'interfaccia sarà su: **http://127.0.0.1:7865**

---

## 📊 Performance

| Modalità | Tempo |
|----------|-------|
| Quality (30 steps) | ~2-3 min |
| Speed (LCM) | ~30-60 sec |

---

## 🔧 Problemi comuni

| Problema | Soluzione |
|----------|-----------|
| Lento | Già ottimizzato con `--disable-offload-from-vram` |
| Errori memoria | Usa modalità "Speed" o chiudi altre app |
| Xcode mancante | `xcode-select --install` |
| Python 3.10 mancante | `brew install python@3.10` |

---

## 📁 Immagini salvate in

```
Fooocus/outputs/
```

---

## 🛑 Fermare: `Ctrl+C`
