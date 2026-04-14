# Use lightweight Node image
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package files first (for caching)
COPY package.json ./

# Install dependencies (none now, but keeps it future-proof)
RUN npm install

# Copy rest of the files
COPY . .