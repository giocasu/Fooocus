#!/bin/zsh

# ============================================
# Installazione Fooocus con venv (senza Conda)
# ============================================

echo "🍎 Installazione Fooocus per Mac M5 (metodo venv)"
echo "=================================================="
echo ""

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

FOOOCUS_DIR="/Users/giocasu/Documents/vario-codice/Fooocus"
cd "$FOOOCUS_DIR"

# Passo 1: Installa Python 3.10 via Homebrew
echo "🐍 Passo 1: Installo Python 3.10..."
if brew list python@3.10 &>/dev/null; then
    echo -e "${GREEN}✓ Python 3.10 già installato${NC}"
else
    brew install python@3.10
    echo -e "${GREEN}✓ Python 3.10 installato${NC}"
fi

# Trova il path di Python 3.10
PYTHON310=$(brew --prefix python@3.10)/bin/python3.10
echo "   Usando: $PYTHON310"
$PYTHON310 --version

echo ""

# Passo 2: Crea virtual environment
echo "📦 Passo 2: Creo virtual environment..."
rm -rf venv 2>/dev/null
$PYTHON310 -m venv venv

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Virtual environment creato${NC}"
else
    echo -e "${RED}✗ Errore nella creazione del venv${NC}"
    exit 1
fi

echo ""

# Passo 3: Attiva venv e installa dipendenze
echo "🔥 Passo 3: Installo PyTorch e dipendenze..."
source venv/bin/activate

pip install --upgrade pip

# Installa PyTorch per Apple Silicon
pip install torch torchvision torchaudio

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ PyTorch installato${NC}"
else
    echo -e "${RED}✗ Errore nell'installazione di PyTorch${NC}"
    exit 1
fi

echo ""

# Passo 4: Installa dipendenze Fooocus
echo "📚 Passo 4: Installo dipendenze Fooocus..."
pip install -r requirements_versions.txt

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Dipendenze installate${NC}"
else
    echo -e "${YELLOW}⚠ Alcune dipendenze potrebbero aver fallito${NC}"
fi

echo ""

# Verifica
echo "🔍 Verifico installazione..."
python -c "import torch; print(f'PyTorch: {torch.__version__}'); print(f'MPS disponibile: {torch.backends.mps.is_available()}')"

echo ""
echo "=================================================="
echo -e "${GREEN}✅ Installazione completata!${NC}"
echo "=================================================="
echo ""
echo "Per avviare Fooocus:"
echo ""
echo "  cd $FOOOCUS_DIR"
echo "  source venv/bin/activate"
echo "  python entry_with_update.py --disable-offload-from-vram"
echo ""
echo "Oppure usa: ./run_venv.sh"
echo ""
