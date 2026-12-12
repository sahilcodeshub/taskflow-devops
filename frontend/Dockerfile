# Stage 1: Build the React application
FROM node:20-alpine AS builder

WORKDIR /app

# Accept backend API URL at build time
ARG VITE_API_URL=http://localhost:5000/api/tasks
ENV VITE_API_URL=$VITE_API_URL

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build

# Stage 2: Serve static files using lightweight Nginx
FROM nginx:alpine

# Copy built static assets from builder stage
COPY --from=builder /app/dist /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]