# Security Policy

## Supported Versions

| Version | Supported |
|---------|-----------|
| 0.1.x   | ✅        |

## Reporting a Vulnerability

If you discovered a security vulnerability in ZENTRAQ, please do NOT
open a public GitHub issue.

**Contact:** security@zentraq.de

### What to include in your report

- Description of the vulnerability
- Steps to reproduce
- Potential impact
- Suggested fix (optional)

### What to expect

- Acknowledgement within 48 hours
- Status update within 7 days
- Fix timeline discussion within 14 days

## Scope

### In scope

- API endpoints
- Authentication and authorization
- Data encryption
- Telegram Mini App
- Admin panel

### Out of scope

- Telegram platform itself
- Third party services (Anthropic, AWS)
- Social engineering attacks

## Security Architecture

- HMAC validation of Telegram initData on every request
- Short-lived JWT with rotating refresh tokens
- Row Level Security in PostgreSQL
- Envelope encryption for documents
- Tamper-evident audit log with Merkle anchor
- Prompt injection protection
- GDPR-by-design data lifecycle

## Disclosure Policy

We follow responsible disclosure. We ask that you:

- Give us reasonable time to fix before public disclosure
- Do not access or modify other users data
- Do not perform denial of service attacks
- Act in good faith