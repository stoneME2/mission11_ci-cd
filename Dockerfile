FROM node:20

WORKDIR /app

COPY package*.json ./
COPY prisma ./prisma

RUN npm install
RUN npm rebuild bcrypt --build-from-source

COPY . .

VOLUME /app/uploads

EXPOSE 3000

CMD ["npm", "run", "start"]
