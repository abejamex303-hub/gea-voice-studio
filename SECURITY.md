# Security and privacy baseline

- Require explicit, recorded consent before creating or using a cloned voice profile.
- Store consent timestamp, scope, speaker attestation and revocation state.
- Restrict voice profiles and audio assets to their owner and authorized operators.
- Use short-lived signed URLs for private audio downloads.
- Encrypt transport and storage; keep secrets in server-side secret management.
- Provide profile/audio deletion and define retention periods.
- Rate-limit uploads and inference; validate file type, duration and size.
- Add provenance metadata or disclosure to generated audio where technically feasible.
- Keep audit events for profile creation, generation, sharing and deletion.
- Do not use voice samples to train models unless separately and explicitly authorized.
