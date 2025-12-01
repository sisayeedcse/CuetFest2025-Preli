# Production image for Gateway service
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

# Copy application source code
COPY src ./src

# Set file ownership to non-root user
RUN chown -R nodejs:nodejs /app

# Run as non-root user
USER nodejs

# Container listens on port 5921 (exposed to host)
EXPOSE 5921

# Check if service is healthy every 30 seconds
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
    CMD node -e "require('http').get('http://localhost:5921/health', (r) => {process.exit(r.statusCode === 200 ? 0 : 1)})"

# Start the gateway server
CMD ["node", "src/gateway.js"]