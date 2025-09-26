# Build on top of pandoc LaTeX image since
# LaTeX dependency is difficult to configure properly

# Could have used alpine and added LaTeX and pandoc,
# but will lose out on the optimization the pandoc/LaTeX
# image provides.

# The pandoc images also use alpine by default, but more
# challenging to add new versions of nodejs into the alpine image.
# Resort to using ubuntu image instead
FROM pandoc/latex:3.7.0-ubuntu

ENV NODEJS_MAJOR=24

# Install dependencies needed for downloading nodejs
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl && rm -rf /var/lib/apt/lists/*

# Install Nodejs
RUN curl -fsSL https://deb.nodesource.com/setup_$NODEJS_MAJOR.x | bash - \
    && apt-get install -y nodejs

# Install convertedbook globally
RUN npm install -g convertedbook
