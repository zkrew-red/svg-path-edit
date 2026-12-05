FROM node:current@sha256:7cac8c49096be811e6fd4b965ace0998580f863837b09ad882cc236c461ac48a

RUN mkdir -p /app
WORKDIR /app

COPY package.json .
RUN npm install -g npm@latest
RUN npm install

COPY . .

EXPOSE 4200
CMD ["npx", "ng", "serve", "--host", "0.0.0.0", "--port", "4200"]
