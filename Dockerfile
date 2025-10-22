# Development Dockerfile for Medusa
FROM node:22

WORKDIR /server

# Copy package files and yarn config
COPY package.json yarn.lock .yarnrc.yml ./

# Install dependencies
RUN yarn install

# Copy source code
COPY . .

# Make sure start.sh is executable
RUN chmod +x start.sh

EXPOSE 9000

# Run start script
CMD ["./start.sh"]