### STAGE 1: Build the Angular application
# Use the official Node.js image to build the app
FROM node:18-alpine AS builder

# Set the working directory inside the container
WORKDIR /app

# Copy package.json and install dependencies
COPY package.json package-lock.json ./
RUN npm install

# Copy all the application files
COPY . .

# Build the Angular application for production
RUN npm run build

### STAGE 2: Serve the application with Nginx
# Use a lightweight Nginx image
FROM nginx:alpine

# Copy the build output from the builder stage into Nginx's web root
COPY --from=builder /app/dist/angular-docker /usr/share/nginx/html

# Expose port 80, which Nginx will be listening on
EXPOSE 80

# Command to start Nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
