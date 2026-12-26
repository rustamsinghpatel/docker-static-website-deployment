FROM nginx

COPY *.html /usr/share/nginx/html/
COPY images/ /usr/share/nginx/html/images/
COPY styles/ /usr/share/nginx/html/styles/
COPY scripts/ /usr/share/nginx/html/scripts/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
