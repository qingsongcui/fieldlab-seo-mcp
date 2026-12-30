FROM node:20-alpine
WORKDIR /app
COPY package.json LICENSE THIRD_PARTY_LICENSES.txt ./
COPY dist/ ./dist/
USER node
ENTRYPOINT ["node", "dist/mcp-server.mjs"]
