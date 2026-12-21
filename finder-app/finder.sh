#!/bin/sh

# 1. Verifica se foram passados pelo menos 2 argumentos
if [ $# -lt 2 ]; then
  echo "Erro: informe o diretorio e a string de busca."
  exit 1
fi

filesdir=$1
searchstr=$2

# 2. Verifica se o primeiro argumento realmente e um diretorio
if [ ! -d "$filesdir" ]; then
  echo "Erro: $filesdir nao e um diretorio valido."
  exit 1
fi

# 3. Calcula o numero de arquivos (X) e o numero de linhas encontradas (Y)
X=$(find "$filesdir" -type f | wc -l)
Y=$(grep -r "$searchstr" "$filesdir" | wc -l)

# 4. Exibe a mensagem exata em ingles que o teste automatizado espera
echo "The number of files are ${X} and the number of matching lines are ${Y}"
