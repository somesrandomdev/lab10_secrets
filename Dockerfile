# Dockerfile
FROM alpine:3.19
RUN apk add --no-cache socat
# default command: cat the secret if it exists, else “no secret”
CMD [ "sh", "-c", "echo 'The secret is:'; cat /run/secrets/my_secret 2>/dev/null || echo 'no secret found'" ]