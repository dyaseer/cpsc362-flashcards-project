FROM node:20-alpine

WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Copy the rest of the application source code
COPY . .

# Run both the JSON API and the React frontend server
CMD ["sh", "-c", "npm run dev:api & npm run dev -- --host 0.0.0.0"]