FROM nginx:alpine
WORKDIR /app
COPY . /usr/share/nginx/html/
CMD ["nginx", "-g", "daemon off;"]
EXPOSE 80
