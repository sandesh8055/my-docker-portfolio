# Use a lightweight web server image
FROM nginx:alpine

# Remove default nginx static files
RUN rm -rf /usr/share/nginx/html/*

# Copy your site files into nginx's default directory
COPY . /usr/share/nginx/html

# Expose port 80 for the web server
EXPOSE 80

# Start nginx when the container starts
CMD ["nginx", "-g", "daemon off;"]
