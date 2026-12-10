FROM node:current@sha256:dbb2466ce9312874d6fb2e7424c0b85a11ba3da17d1c322d0760c78c47d031ff

RUN mkdir -p /app
WORKDIR /app

COPY package.json .
RUN npm install -g npm@latest
RUN npm install

COPY . .

EXPOSE 4200
CMD ["npx", "ng", "serve", "--host", "0.0.0.0", "--port", "4200"]
