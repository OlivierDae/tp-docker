FROM wordpress
HEALTHCHECK CMD curl -f http://localhost/ || exit 1
