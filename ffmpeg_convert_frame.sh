#!/usr/bin/env bash

echo
echo "Start...."

###############################################################################
# FFMPEG EXECUTATION
###############################################################################
#Verificação do FFmpeg
if ! which ffmpeg >/dev/null 2>&1; then
    echo "FFmpeg não encontrado!"
    echo "Faça a instalação primeiro"
    # ações caso NÃO encontre
    exit 1
else
    echo "FFmpeg encontrado: $(which ffmpeg)"
    # ações caso encontre
fi

#Definição dos PATHs 
# 1º argumento como dataset dos vídeos 
VIDEO_DIR=$1
# Verificar se diretório existe
if [ ! -d "$VIDEO_DIR" ]; then
    echo "Diretório '$VIDEO_DIR' não encontrado."
    exit 1
fi

# Procurar arquivos MP4 dentro do diretório
shopt -s nullglob
mp4_files=("$VIDEO_DIR"/*.mp4)
shopt -u nullglob

if [ ${#mp4_files[@]} -eq 0 ]; then
    echo "Nenhum arquivo .mp4 encontrado no diretório '$VIDEO_DIR'."
    exit 1
fi

echo
echo "Foram encontrados ${#mp4_files[@]} vídeos."
echo



#Criação da pasta temporária
DIR_RECT_DATASET=temp
mkdir $DIR_RECT_DATASET

# Processar vídeos
for video in "${mp4_files[@]}"; do
    echo "Processando vídeo: $video"

    filename=$(basename "$video")     # → ex:VID_20250909_100625_00_062.mp4
    # Remover a extensão ".mp4"
    base="${filename%.mp4}"           # → VID_20250909_100625_00_062
    # Extrair as partes: prefixo e último campo
    prefix="${base:0:3}"              # → "VID"
    last_field="${base##*_}"          # → "062"
    # Nome base do frame:
    frame_prefix="frame_${prefix}_${last_field}_"

    echo "Gerando frames para $filename com prefixo $frame_prefix"

    ffmpeg -i "$video" -vf "fps=30" -q:v 1 "$DIR_RECT_DATASET/${frame_prefix}%04d.jpg"
done

echo "Processo finalizado."






