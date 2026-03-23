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

EXPOSE 8080

# Serve the app on Cloud Run using the PORT env variable (fallback to 8080)
CMD ["sh", "-c", "serve -s dist -l ${PORT:-8080}"]
