# Foundation v0.2 — release candidate
A dependency-free static reconstruction, not an exact export of the newest Vercel preview. The earlier baseline is preserved under migration/. This candidate has a searchable six-lesson catalog, chapter navigation, local notes/bookmarks/completion and print controls. The original full computer-science manuscript is NOT yet imported. Existing Vercel production must not be replaced before comparing its reading room with this candidate and completing browser tests.
## Run locally
Node 22+: npm test. For browser preview, run python -m http.server 8000 from the repository root, then open http://localhost:8000/library.html. Check search, deep links, mobile widths, notes persistence, bookmarks, completion, invalid routes, keyboard navigation and print. No external dependencies.
## Database
The SQL migration is prepared but NOT applied. Connect a development Supabase project, run migration on a fresh database, then validate anon/authenticated access to public and nonpublic editions and denied writes. No accounts or student data are collected in this candidate. Never expose service-role credentials. Database migration and browser integration are separate tasks. Third-party sources are links only; no copied textbooks.
## Deployment gate
Authorize Vercel's GitHub integration for acpyro/Open-lantern. Keep this branch as a preview; verify source parity and automated/manual tests before merge or production promotion. Keep the existing production project intact. No monetization or Lovable dependency.
