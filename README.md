# Docker Terraform Runner

A lightweight Terraform runner that can be used to run Terraform commands in a Docker container. This is useful for running Terraform commands in a consistent environment without having to install Terraform on the host machine.

Initial Setup:
```aiignore
docker compose build
```

Usage:
```aiignore
DROPLET_IMAGE=docker-20-04 \
DROPLET_REGION=lon1 \
DROPLET_SIZE=s-2vcpu-4gb \
DROPLET_NAME=coolest-droplet \
provision.sh
```

```aiignore
DROPLET_IMAGE=docker-20-04 \
DROPLET_REGION=lon1 \
DROPLET_SIZE=s-2vcpu-4gb \
DROPLET_NAME=coolest-droplet \
destroy.sh
```

Basic Docker Usage:

```
docker compose run --rm terraform -chdir={dir_name} init
docker compose run --rm terraform -chdir={dir_name} plan
docker compose run --rm terraform -chdir={dir_name} apply
```

