FROM nginx:alpine

# Remove default static assets so only your site files remain
RUN rm -rf /usr/share/nginx/html/*

# Copy website files directly into Nginx's document root
COPY . /usr/share/nginx/html/

# Remove Dockerfile if it was copied in (better: exclude it in .dockerignore)
RUN rm -f /usr/share/nginx/html/Dockerfile

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
