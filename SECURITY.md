# Security policy

## Reporting a vulnerability

Please **do not open a public issue**. On this repository's page, choose **Security → Report a vulnerability**. It reaches us privately.
Tell us what you found, how to reproduce it, and which version you ran. We will acknowledge it within a few days.

## What is covered

The Sherflow container image, its installers, and the hosted portal. Please do not test against other people's sites or the portal's customers.

## Good practice for your own install

- The web page (`8840`) is bound to `127.0.0.1` by default. If you open it to your network, sign in as admin with the password in `.env` first and consider HTTPS.
- The installers generate `SHERFLOW_PASSWORD` on first install and restrict `.env` to its owner. For manual Compose installs, set a strong password in `.env` and restrict access to that file. Keep it private: it holds your login password and site key.
- Update regularly: `docker compose pull && docker compose up -d`.
