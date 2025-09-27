FROM nginx:alpine

# Copy custom nginx configuration
COPY ./server/nginx-example.conf /etc/nginx/nginx.conf

# Copy static files
COPY . /usr/share/nginx/html

# Expose port 8081
EXPOSE 8081

CMD ["nginx", "-g", "daemon off;"]
