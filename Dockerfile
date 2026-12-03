FROM node:20-alpine
RUN apk add --no-cache unzip
WORKDIR /app
COPY JARVIS_PWA_Project.zip /tmp/JARVIS_PWA_Project.zip
RUN unzip -q /tmp/JARVIS_PWA_Project.zip -d /tmp/jarvis \
    && cp -a /tmp/jarvis/JarvisAndroid/. /app/ \
    && test -f /app/backend/package.json \
    && test -f /app/public/index.html
WORKDIR /app/backend
RUN npm install --omit=dev
ENV NODE_ENV=production
EXPOSE 3000
CMD ["npm", "start"]
