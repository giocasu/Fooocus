#!/bin/zsh

# ============================================
# Avvio Fooocus con venv
# ============================================

FOOOCUS_DIR="/Users/giocasu/Documents/vario-codice/Fooocus"
cd "$FOOOCUS_DIR"

# Disabilita warning tokenizers
export TOKENIZERS_PARALLELISM=false
export MallocStackLogging=0

echo "🎨 Avvio Fooocus (venv)"
echo "======================="

# Attiva venv
source venv/bin/activate

if [ $? -ne 0 ]; then
    echo "❌ Errore: venv non trovato. Esegui prima: ./install_venv.sh"
    exit 1
fi

echo "✓ Python: $(python --version)"
echo "✓ URL: http://127.0.0.1:7865"
echo ""

python entry_with_update.py --disable-offload-from-vram "$@"
