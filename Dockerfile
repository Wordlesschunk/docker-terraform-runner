# Dockerfile
FROM hashicorp/terraform:1.8.5

# Common utilities Terraform commonly needs (git modules, ssh provisioners, curl, etc.)
RUN apk add --no-cache \
    bash \
    git \
    openssh-client \
    curl \
    ca-certificates \
    jq

WORKDIR /workspace

# Make the container behave like a terraform runner:
#   docker compose run tf plan
ENTRYPOINT ["terraform"]