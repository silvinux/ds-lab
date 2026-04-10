#!/usr/bin/env bash
set -e

# Crea directorios necesarios en HOME si no existen
mkdir -p ${HOME}/.local/share/jupyter/runtime
mkdir -p ${HOME}/.local/share/jupyter/data
mkdir -p ${HOME}/.jupyter

# Lanza el notebook original
exec /opt/app-root/bin/start-notebook.sh "$@"
