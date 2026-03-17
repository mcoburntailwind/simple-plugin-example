# Plugin Example
This example plugin is best used when following along with the [Build Your First Plugin](https://jackhenry.dev/open-api-docs/plugins/quickstarts/BuildYourFirstPlugin/) quickstart.

## How to Run
1. Install dependencies `npm install`
1. Generate SSL certificates: `./generate-cert.sh` (or run the OpenSSL command manually if on Windows)
1. Rename `config-EXAMPLE.js` to `config.js`
1. Add `client_id`, `client_secret`, and `environment` to the config file
1. Ensure the port set in `config.js` is available on your system (8080 by default)
1. Configure external app in Banno People with correct redirect uri (use https://localhost:8080/auth/callback)
1. Add the plugin to the user dashboard
1. Run the app with `npm run start`
1. When accessing the app in your browser, accept the self-signed certificate warning

## SSL Certificates
This application runs over HTTPS using a self-signed certificate for local development. The `generate-cert.sh` script creates:
- `key.pem`: Private key
- `cert.pem`: Self-signed certificate valid for localhost

These files are ignored by git and should be regenerated locally. Do not use these certificates in production.

If you prefer to generate the certificates manually, run:
```bash
openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -days 365 -nodes -subj "/C=US/ST=State/L=City/O=Organization/CN=localhost"
```
