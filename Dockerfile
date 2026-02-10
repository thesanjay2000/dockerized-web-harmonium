# ---- Build Stage ----
FROM node:18-alpine AS builder

# Set working directory
WORKDIR /app

# Copy package manifests
COPY package.json package-lock.json* yarn.lock* ./

# Install dependencies
RUN npm install

# Copy all files
COPY . .

# Build the Next.js app
RUN npm run build

# ---- Production Stage ----
FROM node:18-alpine

WORKDIR /app

# Copy only necessary files from builder
COPY package.json package-lock.json* yarn.lock* ./
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/public ./public
COPY --from=builder /app/node_modules ./node_modules

# Expose port used by Next.js
EXPOSE 3000

# Start the app
CMD ["npm", "start"]
