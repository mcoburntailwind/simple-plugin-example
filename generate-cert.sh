#!/bin/bash

# Script to generate a self-signed SSL certificate for local development
# This creates a certificate valid for localhost

echo "Generating self-signed SSL certificate for localhost..."

# Generate private key and certificate
openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -days 365 -nodes -subj "/C=US/ST=State/L=City/O=Organization/CN=localhost"

if [ $? -eq 0 ]; then
    echo "Certificate generated successfully!"
    echo "Files created:"
    echo "  - key.pem (private key)"
    echo "  - cert.pem (certificate)"
    echo ""
    echo "Note: These files are for local development only and should not be used in production."
else
    echo "Error generating certificate."
    exit 1
fi