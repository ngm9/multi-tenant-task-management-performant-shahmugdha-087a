FROM node:20-alpine
WORKDIR /usr/src/app
COPY package.json ./
RUN npm install --legacy-peer-deps
COPY . .
EXPOSE 3000
ENV WDS_SOCKET_PORT=0
CMD ["npm", "start"]
