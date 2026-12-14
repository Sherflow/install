# Security policy

## Reporting a vulnerability

Please **do not open a public issue**. On this repository's page, choose **Security → Report a vulnerability**. It reaches us privately.
Tell us what you found, how to reproduce it, and which version you ran. We will acknowledge it within a few days.

## What is covered

The Sherflow container image, its installers, and the hosted portal. Please do not test against other people's sites or the portal's customers.

## Good practice for your own install

- The web page (`8840`) is bound to the machine itself by default. If you open it to your network, choose the password first and consider HTTPS.
- Choose a strong password when asked, and keep your `.env` private. It holds your site key.
- Update regularly: `docker compose pull && docker compose up -d`.
