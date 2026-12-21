#!/bin/sh

# 1. Verifica se os 2 argumentos foram informados
if [ $# -lt 2 ]; then
  echo "Erro: informe o caminho do arquivo e o texto a ser gravado."
  echo "Uso: $0 <writefile> <writestr>"
  exit 1
fi

writefile=$1
writestr=$2

# 2. Extrai o caminho da pasta pai e cria os diretorios se nao existirem
dirpath=$(dirname "$writefile")
mkdir -p "$dirpath" && echo "$writestr" >"$writefile"

# 3. Verifica se houve erro ao criar a pasta ou gravar o arquivo
if [ $? -ne 0 ]; then
  echo "Erro: nao foi possivel criar ou escrever no arquivo $writefile."
  exit 1
fi
