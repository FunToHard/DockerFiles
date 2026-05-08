# ===================================================
# Stage 1: Dependencies Cache
# ===================================================
FROM node:22-alpine AS deps
WORKDIR /app

# Install build dependencies if native addons needed
RUN apk add --no-cache libc6-compat

# Copy package manifests for layer caching
COPY package.json package-lock.json* yarn.lock* pnpm-lock.yaml* ./

# Install dependencies based on preferred package manager
RUN \
  if [ -f package-lock.json ]; then npm ci; \
  elif [ -f yarn.lock ]; then yarn --frozen-lockfile; \
  elif [ -f pnpm-lock.yaml ]; then corepack enable pnpm && pnpm i --frozen-lockfile; \
  else npm install; \
  fi

# ===================================================
# Stage 2: Application Builder
# ===================================================
FROM node:22-alpine AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .

# Run build step (e.g. TypeScript, Next.js, Nest.js build)
# Disable telemetry and build for production
ENV NODE_ENV=production
RUN npm run build --if-present

# ===================================================
# Stage 3: Production Runner
# ===================================================
FROM node:22-alpine AS runner
WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

# Install dumb-init for proper PID 1 signal handling
RUN apk add --no-cache dumb-init

# Use pre-existing unprivileged 'node' user from the official image
USER node

# Copy built application & production dependencies
COPY --chown=node:node --from=builder /app/package.json ./
COPY --chown=node:node --from=deps /app/node_modules ./node_modules
COPY --chown=node:node --from=builder /app/dist ./dist

EXPOSE 3000

ENTRYPOINT ["/usr/bin/dumb-init", "--"]
CMD ["node", "dist/index.js"]
