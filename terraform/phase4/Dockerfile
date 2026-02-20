FROM node:18-alpine

WORKDIR /app

COPY resources/codebase_partner/package*.json ./

RUN npm install aws aws-sdk

COPY resources/codebase_partner/ .

ENV APP_PORT=80

EXPOSE 80

CMD ["npm", "start"]
