# Workstream Hiring Clone

This is a Workstream-inspired hiring platform demo focused on high-volume hourly hiring workflows. It includes multi-location support, hiring flows, applicants, and match scoring based on screening Q&A.

Live demo: https://workstream-hiring.onrender.com/

## System Design

### Tenant Model
- Tenant scoping is enforced with `organization_id` on tenant-scoped tables (Jobs, HiringFlows, HiringStages, JobApplications, JobApplicationEvents) for fast filtering and analytics.
- Candidates are global (no `organization_id`) to support a Talent Network that can be reused across roles and locations.

**Tradeoffs and alternatives**
- **Normalized only (no org_id beyond Location):** cleaner schema but requires frequent joins and more complex authorization checks.
- **Org_id everywhere (chosen):** easier scoping and analytics; requires model-level consistency checks to avoid mismatches.

### Pipeline Model
- Organizations define HiringFlows (e.g., Hourly Staff, Management).
- Each HiringFlow has HiringStages; Jobs reference a HiringFlow and use its stages.

**Tradeoffs and alternatives**
- **Per-job stages only:** max flexibility, but high duplication and harder standardization.
- **Template copy per job:** good compromise but still duplicates data.
- **Shared flow (chosen):** consistent pipelines with minimal duplication; changes affect all jobs using the flow.
- **Versioned flows (future):** preserves historical pipelines with controlled updates; adds complexity.

### Match Scoring
- Match scores are computed from screening Q&A on each job application.
- `Job#screening_questions` (JSONB) + `JobApplication#screening_answers` (JSONB).

**Tradeoffs and alternatives**
- **Q&A only (chosen):** fast and deterministic; doesn’t use resume text.
- **Keyword matching on experience summary:** better coverage but requires extra fields or parsing.
- **Resume parsing:** best signal but adds file uploads and complexity.

## Key APIs / Routes

### Jobs
- `GET /jobs` — Jobs index
- `GET /jobs/:id` — Job detail (includes screening questions)
- `GET /jobs/new` / `POST /jobs` — Create job
- `GET /jobs/:id/edit` / `PATCH /jobs/:id` — Edit job

### Hiring Flows
- `GET /hiring_flows` — Flow index
- `GET /hiring_flows/:id` — Flow detail (stages list)
- `GET /hiring_flows/new` / `POST /hiring_flows` — Create flow with stages

### Applicants
- `GET /job_applications` — Applications table (filters by job/stage, top matches)
- `GET /job_applications/:id` — Application detail (stage move, notes, events)
- `PATCH /job_applications/:id` — Update stage + notes

## AI Tool Usage

### ChatGPT (OpenCode)
- **Model & system design:** iterated on tenant scoping and pipeline architecture tradeoffs.
- **Match scoring:** drafted Q&A scoring logic and badge thresholds.
- **Seed data:** produced realistic seed structures for orgs, locations, jobs, and applicants.
- **UI scaffolding:** mapped Workstream-like layout and table views.

**Time saved:** ~3–4 hours across design, data scaffolding, and UI layout.

## Future Enhancements
- HiringFlow versioning to preserve historical pipelines.
- Experience summary + keyword matching for richer scoring.
- Kanban applicants view with drag-and-drop.
- Analytics dashboard for time-to-hire and stage conversion.
- Role-based access (owners, managers, staff).
