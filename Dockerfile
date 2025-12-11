# Use a lightweight Node.js image
FROM node:22-alpine

# Set working directory
WORKDIR /app

# Copy all files
COPY . .

# Install dependencies
RUN npm install 

# Build frontend
RUN npm run build

# Expose port (optional, for reference)
EXPOSE 5000

# Start the backend (your backend should serve API and frontend if needed)
CMD ["npm", "start"]