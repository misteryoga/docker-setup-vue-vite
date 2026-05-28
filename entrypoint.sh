#!/bin/sh

cd /app

if [ ! -d "node_modules" ] || [ -z "$(ls -A node_modules)" ]; then
  echo "Node modules missing. Installing packaging dependencies..."
  npm install -g create-vite

  create-vite temp-vue --template vue-ts --no-git

  cp -r temp-vue/* .
  cp -r temp-vue/.[^.]* .

  rm -rf temp-vue

fi

npm install

npm run dev -- --host 
