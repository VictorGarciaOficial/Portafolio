FROM ubuntu:26.04
# Variables de entorno
ENV DEBIAN_FRONTEND=noninteractive
ENV NVM_DIR=/usr/local/nvm
ENV NODE_VERSION=24.18.0

# Instalando herramientas
RUN apt-get update -y && \
    apt-get upgrade -y && \
    apt-get install -y \
        software-properties-common \
        gnupg \
        gnupg2 \
        wget \
        net-tools \
        vim \
        curl \
        git \
        unzip

# Instalar NVM en una ubicación global
RUN mkdir -p $NVM_DIR && \
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash

# Instalando Node
RUN . "$NVM_DIR/nvm.sh" && \
    nvm install $NODE_VERSION && \
    nvm alias default $NODE_VERSION && \
    npm install -g npm@12.0.1 @angular/cli@21
ENV PATH="${NVM_DIR}/versions/node/v24.18.0/bin:${PATH}"

# Estableciendo ambiente de trabajo
WORKDIR /app
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]