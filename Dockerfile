# Use Node.js 16 as base image
FROM node:16

# Create app directory
WORKDIR /usr/src/app

# Copy dependency definitions
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy application source code
COPY . .

# Expose port your app uses
EXPOSE 8888

# Start the app
CMD ["node", "server.js"]

