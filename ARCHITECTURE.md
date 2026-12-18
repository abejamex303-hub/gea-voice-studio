# Architecture

## Request flow
1. A web or Android client uploads audio or submits text over HTTPS.
2. The API authenticates the user, validates consent and enforces quotas.
3. Long-running inference is submitted as a job.
4. A worker calls the selected engine adapter.
5. Source and generated assets are stored in private object storage.
6. Job status and authorized download URLs are returned to the client.

## Service boundaries
- API: auth, validation, permissions, quotas, job lifecycle and metadata.
- Voice engine: voice embedding extraction, TTS and conversion adapter.
- Transcription: ASR adapter with timestamps where supported.
- Worker: retries, timeouts, concurrency and GPU scheduling.
- Clients: presentation and capture only; no model secrets or privileged credentials.

## Initial deployment
Use separate CPU services for API/worker orchestration and a separately scalable GPU inference service. Do not bundle model checkpoints into the application image.
