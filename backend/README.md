# Backend foundation

The server is intentionally not exposed yet. Future API work belongs here, never in the Android client: authentication, request validation, per-user usage limits, provider selection, timeouts, and safe error mapping must be in place before adding AI endpoints.

Provider secrets are loaded from the server environment and are never returned to the client. See the root `.env.example`; it contains empty placeholders only.
