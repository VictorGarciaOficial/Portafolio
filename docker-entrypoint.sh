#!/bin/bash

set -e

export NG_CLI_ANALYTICS=false
export NVM_DIR="/usr/local/nvm"

source "$NVM_DIR/nvm.sh"

nvm use default

cd /app

if [ ! -d node_modules ]; then
    echo "Instalando dependencias..."
    npm install
fi

echo "Node: $(node -v)"
echo "NPM : $(npm -v)"
echo "NG  : $(which ng)"

exec ng serve \
    --host 0.0.0.0 \
    --port 4200 \
    --poll 1000