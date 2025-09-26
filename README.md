
# Introduction

Use this project if you want to quickly set up the
[convertedbook](https://github.com/williamhuey/convertedbook)
npm cli project on your machine without worrying about configuration
complexity.

# Prerequisites

If you wish not to directly install Nodejs and other related dependencies
for the convertedbook project, you will still need to install
[Docker](https://docs.docker.com/engine/install/).

# Docker

The docker image for this repo is located [here](https://hub.docker.com/r/williamhuey/convertedbook).

## Build Docker Image

Within this repository's main directory, run this docker build command to
create the container from the Dockerfile.

### Build the convertedbook-docker image
``` bash
sudo docker build --rm -t convertedbook:v1 .
```

## Run convertedbook

### Generate Project

Navigate to a directory on your host machine that you would
want to use to store your project folder.

``` bash
sudo docker run --rm -it --entrypoint /bin/bash \
-v "$(pwd)":/app -w /app convertedbook:v1 \
-c 'convertedbook generate my-project'
```

### Build Project

Change into the directory of the project, then you can build
the ```index.tex``` file to an output you would need.

``` bash
cd my-project
sudo docker run --rm -it --entrypoint /bin/bash \
-v "$(pwd)":/app -w /app convertedbook:v1 \
-c 'convertedbook build pdf'
```

### Run Server for Project

Note that we are mapping localhost port 8000 from the container to localhost
port 8400 on the host, but the console log statement from the container will
still show localhost:8000, but you need to use localhost:8400 on your host.

``` bash
sudo docker run --rm -it -p 8400:8000 --entrypoint /bin/bash \
-v "$(pwd)":/app -w /app convertedbook:v1 \
-c 'convertedbook serve'
```

Additional details for options and arguments can be found in the
[convertedbook](https://github.com/williamhuey/convertedbook) repository.