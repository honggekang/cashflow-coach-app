# --- Build stage: bundle the Vite app into static files ---
FROM node:20-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# --- Run stage: serve the built /dist as a static SPA ---
FROM node:20-alpine
WORKDIR /app
# Only what we need to serve the built files
COPY --from=build /app/dist ./dist
COPY --from=build /app/package.json ./package.json
RUN npm install --omit=dev serve@14.2.4
# Cloud Run injects the port via $PORT (defaults to 8080). "-s" gives SPA fallback.
ENV PORT=8080
EXPOSE 8080
CMD ["sh", "-c", "npx serve -s dist -l ${PORT:-8080}"]
