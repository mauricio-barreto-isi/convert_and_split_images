
#!/usr/bin/env bash

###############################################################################
# Configuração inicial
###############################################################################
# Opcional: define um log simples
LOG_FILE="/home/dm/projetos/images_rect/log/split360.log" #"/home/dm/projetos/images_after_360/log/split360.log"

# Caminhos (ajuste conforme necessário)
ALICEVISION_ROOT="/home/dm/projetos/meshroom/Meshroom-2025.1.0/aliceVision"
ALICEVISION_SENSOR_DB="$ALICEVISION_ROOT/share/aliceVision/cameraSensors.db"
LD_LIBRARY_PATH="$ALICEVISION_ROOT/lib:$LD_LIBRARY_PATH"

INPUT_DIR="/home/dm/projetos/temp" #"/home/dm/projetos/remove_object/scripts/temp"
OUTPUT_DIR="/home/dm/projetos/images_rect" #"/home/dm/projetos/images_after_360"
OUT_SFM_DATA="$OUTPUT_DIR/sfmdata/rig.sfm"

###############################################################################
# Export das variáveis de ambiente
###############################################################################
export ALICEVISION_ROOT
export ALICEVISION_SENSOR_DB
export LD_LIBRARY_PATH

# Inclui binários no PATH
export PATH="$ALICEVISION_ROOT/bin:$PATH"

# Cria pastas de saída se não existirem
#mkdir -p "$OUTPUT_DIR" "$(dirname "$OUT_SFM_DATA")"

# Função auxiliar para logar mensagens com timestamp
log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"
}

###############################################################################
# Execução do comando
###############################################################################
log "Iniciando Split360Images..."
log "Input: $INPUT_DIR"
log "Output: $OUTPUT_DIR"
log "SfMData: $OUT_SFM_DATA"

/home/dm/projetos/meshroom/Meshroom-2025.1.0/aliceVision/bin/aliceVision_split360Images \
  --input "$INPUT_DIR" \
  --splitMode "equirectangular" \
  --equirectangularNbSplits 8 \
  --equirectangularSplitResolution 1200 \
  --fov 90.0 \
  --extension "" \
  --verboseLevel "info" \
  --output "$OUTPUT_DIR" \
  --outSfMData "$OUT_SFM_DATA"

# Captura o código de saída do último comando
STATUS=$?

if [ $STATUS -eq 0 ]; then
  log "Split360Images finalizado com sucesso (status=$STATUS)."
  echo "Processo de conversão de equirectangular para planar ok"
  exit 0
else
  log "ERRO: Split360Images retornou status=$STATUS. Abortando."
  echo "ERRO: Split360Images retornou status=$STATUS. Abortando."
  exit 0