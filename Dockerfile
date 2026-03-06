# Build stage
FROM node:20-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

# Build the React app
RUN npm run build

# Production stage
FROM node:20-alpine

WORKDIR /app

# Install a simple HTTP server to serve the static files
RUN npm install -g serve

COPY --from=builder /app/dist ./dist

EXPOSE 3001

# Serve the app on port 3001
CMD ["serve", "-s", "dist", "-l", "3001"]
