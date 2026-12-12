# Data and API readiness

## Current implementation
Workouts contain an ID, title, category, suggested duration, effort, explanation and steps. Activities contain a name, duration in minutes, effort and local timestamp. Preferences contain a weekly goal and a reminder toggle. All current values are fictional and reside in memory. `Activity.toJson()` names duration units and serialises the date explicitly. It does not transmit data.

## Future architecture proposal
A later authenticated application could save non-sensitive preferences in local application storage. Activity records would require a clear retention and deletion policy, encrypted device storage when appropriate, and a server database with per-user access controls. Authentication tokens would belong in platform secure storage, never source control or ordinary preference files. Exact medical data and location are unnecessary for the current user flow and should remain excluded.

Proposed endpoints: GET /v1/workouts; GET /v1/activities; POST /v1/activities; DELETE /v1/activities/{id}; GET/PATCH /v1/preferences. A POST payload would contain name, duration_minutes, effort and occurred_at. In production the timestamp should include an explicit timezone/UTC conversion, and the server should generate the activity identifier and owner from authenticated context rather than trusting a client-supplied user ID.

Use HTTPS, server-side validation (name 2–60 characters, duration 1–300 minutes, known effort values), authorisation per record, rate limits and safe error responses. Consent must state purpose and recipients before any optional sharing. Users need access, correction, export and deletion controls. Cache/offline synchronisation would need retry/idempotency and conflict handling. These controls and endpoints are proposals, not implemented or tested backend functionality.
