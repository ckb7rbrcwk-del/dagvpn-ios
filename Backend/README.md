
# DAGVPN Backend

Backend service for DAGVPN.

## Responsibilities

- User registration and authentication
- VPN server list
- Server availability
- User subscriptions
- Connection configuration delivery
- Account management

## Planned API endpoints

- GET /api/servers
- GET /api/servers/{id}
- POST /api/auth/register
- POST /api/auth/login
- GET /api/user/subscription
- GET /api/user/config

## Security

- HTTPS required
- Secure authentication
- Private WireGuard keys must never be exposed publicly
- Server credentials must be stored securely
