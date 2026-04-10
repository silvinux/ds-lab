# ds-lab

Data Science development environment based on ODH PyTorch Notebook.
Compatible with Red Hat OpenShift AI 3.x.

## Base image
quay.io/modh/odh-pytorch-notebook:v3-20250808

## Stack
- Python 3.11
- PyTorch 2.x + CUDA 11.8
- JupyterLab + Elyra
- pandas, numpy, scikit-learn, matplotlib, tensorboard

## Volumes
- `ds-lab-home` — Podman named volume for Jupyter HOME (runtime, config)
- `/lab-ai/repos` → `/opt/app-root/src/repos` — git repositories
- `/lab-ai/models` → `/opt/app-root/src/models` — AI models
- `/lab-ai/datasets` → `/opt/app-root/src/datasets` — datasets

## Prerequisites
podman volume create ds-lab-home

## Run locally (podman)
podman run --rm -p 8888:8888 \
  --device nvidia.com/gpu=all \
  --user $UID:0 \
  --security-opt label=disable \
  -v ds-lab-home:/opt/app-root/src \
  -v /lab-ai/repos:/opt/app-root/src/repos \
  -v /lab-ai/models:/opt/app-root/src/models \
  -v /lab-ai/datasets:/opt/app-root/src/datasets \
  -e HOME=/opt/app-root/src \
  -e NOTEBOOK_ROOT_DIR=/opt/app-root/src \
  quay.io/modh/odh-pytorch-notebook:v3-20250808

## Deploy via Quadlet (systemd)
cp quadlets/ds-lab.container ~/.config/containers/systemd/
systemctl --user daemon-reload
systemctl --user start ds-lab
systemctl --user status ds-lab

## Get token
podman logs systemd-ds-lab 2>&1 | grep token

## OCP AI compatibility
- Uses Podman named volume to replicate PVC behavior in OpenShift AI
- User=1000:0 follows OpenShift arbitrary UID + GID 0 pattern
- SecurityLabelDisable replicates SCC anyuid behavior

## Manage service
systemctl --user start ds-lab      # Start
systemctl --user stop ds-lab       # Stop
systemctl --user restart ds-lab    # Restart
systemctl --user status ds-lab     # Status
systemctl --user enable ds-lab     # Enable on login
systemctl --user disable ds-lab    # Disable on login

## Logs
podman logs systemd-ds-lab
podman logs -f systemd-ds-lab      # Follow
