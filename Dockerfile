FROM nginx:alpine

# Self-contained image: the site content ships inside the image, so a deploy
# can never serve an empty document root because of a stale host mount.
COPY nginx.conf /etc/nginx/nginx.conf
COPY html/ /usr/share/nginx/html/

EXPOSE 80
