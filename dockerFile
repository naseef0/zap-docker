FROM ghcr.io/zaproxy/zaproxy:stable

# Run ZAP in daemon mode on port 8080
# API key disabled for simplicity (use a key in production!)
CMD ["zap.sh", "-daemon", \
     "-host", "0.0.0.0", \
     "-port", "8080", \
     "-config", "api.disablekey=true", \
     "-config", "api.addrs.addr.name=.*", \
     "-config", "api.addrs.addr.regex=true"]

EXPOSE 8080