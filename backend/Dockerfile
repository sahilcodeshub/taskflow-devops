# Use official lightweight Node.js Linux image
FROM node:20-alpine

# Set working directory inside the container
WORKDIR /app

# Copy package files first to leverage Docker layer caching
COPY package*.json ./

# Install production dependencies cleanly
RUN npm ci --omit=dev

# Copy the rest of the backend source code
COPY src ./src

# Document the port the app listens on
EXPOSE 5000

# Start the Express server
CMD ["npm", "start"]