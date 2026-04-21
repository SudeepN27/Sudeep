FROM ubuntu
COPY app.sh /app.sh
RUN chmod +x /app.sh
CMD ["/app.sh"]FROM ubuntu
CMD ["echo", "Hello from devops"]
