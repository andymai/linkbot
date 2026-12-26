FROM node:26-slim

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
COPY package*.json ./

RUN npm install --omit=dev

# Bundle app source
COPY . .

# Create database
RUN node data/databaseGenerator.js

CMD [ "npm", "start" ]
