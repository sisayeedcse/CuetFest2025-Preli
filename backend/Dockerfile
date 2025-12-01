# STAGE 1: Build the application
FROM node:20-alpine AS builder

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install all dependencies (needed for building TypeScript)
RUN npm ci

# Copy source code
COPY . .

# Compile TypeScript to JavaScript
RUN npm run build

# STAGE 2: Create production image (smaller, more secure)
FROM node:20-alpine AS production

# Create a non-root user for security
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install only production dependencies (no dev tools)
RUN npm ci --omit=dev && \
    npm cache clean --force

# Copy compiled code from builder stage
COPY --from=builder /app/dist ./dist

# Set file ownership to non-root user
RUN chown -R nodejs:nodejs /app

# Run as non-root user
USER nodejs

# Container listens on port 3847 (not exposed to host)
EXPOSE 3847

# Check if service is healthy every 30 seconds
HEALTHCHECK --interval=30s --timeout=3s --start-period=40s --retries=3 \
    CMD node -e "require('http').get('http://localhost:3847/api/health', (r) => {process.exit(r.statusCode === 200 ? 0 : 1)})"

# Start the application
CMD ["node", "dist/index.js"]