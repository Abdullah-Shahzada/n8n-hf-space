# 1️⃣ Use the official n8n image
FROM n8nio/n8n:latest

# 2️⃣ Switch to root temporarily to set up permissions
USER root

# 3️⃣ Create the n8n directory and ensure User 1000 (node) owns it
# Hugging Face requires UID 1000, which is the default 'node' user in this image
RUN mkdir -p /home/node/.n8n && \
    chown -R node:node /home/node/.n8n && \
    chmod -R 777 /home/node/.n8n

# 4️⃣ Set environment variables for Hugging Face compatibility
# HF Spaces default to port 7860
ENV N8N_PORT=7860
ENV N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true

# 5️⃣ Switch back to the non-root user (UID 1000)
USER node

# 6️⃣ Expose the port HF expects
EXPOSE 7860

# 7️⃣ Launch n8n
ENTRYPOINT ["n8n"]
CMD ["start"]
