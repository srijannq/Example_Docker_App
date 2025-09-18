# Use the long-term support version of Node.js with Alpine Linux for a smaller image
FROM node:lts-alpine

# Set the working directory inside the container
WORKDIR /app

# Copy package.json and package-lock.json (if available) to the working directory
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the application code to the working directory
COPY . .

# Set environment variable for the port
ENV port=3000

# Expose port 3000 to allow external access
EXPOSE 3000

# Define the command to run the application
CMD ["node","server.js"]