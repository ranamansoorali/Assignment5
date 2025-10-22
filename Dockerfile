# Multi-stage Dockerfile for React Application
# Stage 1: Build stage using Node.js
FROM node:18-alpine AS build

# Set working directory
WORKDIR /app

# Copy package files
COPY react-app/package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy source code
COPY react-app/ .

# Build the React application
RUN npm run build

# Stage 2: Production stage using Nginx
FROM nginx:alpine

# Copy built application from build stage
COPY --from=build /app/build /usr/share/nginx/html

# Copy custom nginx configuration
COPY nginx.conf /etc/nginx/nginx.conf

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
