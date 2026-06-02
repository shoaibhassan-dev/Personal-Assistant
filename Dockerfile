FROM openclaw/openclaw:latest

# Switch to root to ensure permissions are handled correctly
USER root

# Set the working directory
WORKDIR /app

# Copy the initialization script into the container
COPY railway-entrypoint.sh /app/railway-entrypoint.sh

# Make the script executable
RUN chmod +x /app/railway-entrypoint.sh

# Set the environment variable for data persistence
ENV OPENCLAW_DIR=/data

# Expose the Railway network port
EXPOSE 8080

# Run our custom entrypoint script on boot
ENTRYPOINT ["/app/railway-entrypoint.sh"]