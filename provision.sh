#!/usr/bin/env bash
set -eEuo pipefail

# --------------------
# Required env vars
# --------------------
: "${DROPLET_IMAGE:?DROPLET_IMAGE is required}"
: "${DROPLET_REGION:?DROPLET_REGION is required}"
: "${DROPLET_SIZE:?DROPLET_SIZE is required}"
: "${DROPLET_NAME:?DROPLET_NAME is required}"

# --------------------
# Paths
# --------------------
DROPLET_DIR="./${DROPLET_NAME}"
TEMPLATE_DIR="./Template"

# --------------------
# Create droplet dir
# --------------------
if [[ ! -d "${DROPLET_DIR}" ]]; then
  echo "==> Creating directory: ${DROPLET_DIR}"
  mkdir -p "${DROPLET_DIR}"
else
  echo "==> Directory already exists: ${DROPLET_DIR}"
fi

# --------------------
# Copy template files
# --------------------
for file in main.tf variables.tf; do
  src="${TEMPLATE_DIR}/${file}"
  dest="${DROPLET_DIR}/${file}"

  if [[ ! -f "${src}" ]]; then
    echo "❌ Missing template file: ${src}"
    exit 1
  fi

  if [[ -f "${dest}" ]]; then
    echo "==> Skipping ${file} (already exists)"
  else
    echo "==> Copying ${file} → ${DROPLET_DIR}"
    cp "${src}" "${dest}"
  fi
done

# --------------------
# Terraform vars
# --------------------
TF_VARS=(
  -var="droplet_image=${DROPLET_IMAGE}"
  -var="droplet_region=${DROPLET_REGION}"
  -var="droplet_size=${DROPLET_SIZE}"
  -var="droplet_name=${DROPLET_NAME}"
)

STEP="starting"

on_error() {
  local exit_code=$?
  echo
  echo "❌ Terraform runner failed"
  echo "   Step: ${STEP}"
  echo "   Exit: ${exit_code}"
  echo "   Cmd : ${BASH_COMMAND}"
  echo
  exit "${exit_code}"
}
trap on_error ERR

run_step() {
  STEP="$1"
  shift
  echo "==> ${STEP}"
  "$@"
}

# --------------------
# Terraform execution
# --------------------
run_step "terraform init" \
  docker compose run --rm terraform \
    -chdir="${DROPLET_DIR}" init

run_step "terraform plan" \
  docker compose run --rm terraform \
    -chdir="${DROPLET_DIR}" plan \
    "${TF_VARS[@]}"

run_step "terraform apply" \
  docker compose run --rm terraform \
    -chdir="${DROPLET_DIR}" apply -auto-approve \
    "${TF_VARS[@]}"

echo "✅ Provisioning complete"