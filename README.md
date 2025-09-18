roseglass - postgres schema

This folder contains a minimal PostgreSQL schema and helper files for the `roseglassdb` database.

Files:
- `schema_postgres.sql` - SQL to create the table `anythingllm_vectors` (and an optional CREATE DATABASE block which is commented).
- `init-repo.ps1` - PowerShell helper to initialize a local git repo and optionally create a GitHub repo using the `gh` CLI.
- `.gitignore` - sensible defaults for a small DB schema repo.

Quick steps to initialize locally and push to a new private/nondescript GitHub repo:

1. Inspect `schema_postgres.sql` and modify types if you plan to use `pgvector`.

2. Initialize and commit locally:
   ```powershell
   cd C:\roseglass\postgres
   git init
   git add .
   git commit -m "Initial commit: postgres schema for roseglassdb"
   ```

3. Create a private repo on GitHub and push. Example with GitHub CLI:
   ```powershell
   gh repo create rg-db --private --confirm
   git branch -M main
   git push -u origin main
   ```

Security note: this repo should not contain DB credentials, dumps, or other secrets. Use environment variables or a secrets manager.

pgvector notes:
- To use pgvector, install the extension in your database: `CREATE EXTENSION IF NOT EXISTS vector;`.
- Change the `embedding` column to `vector(dim)` and create an ANN index. See `schema_postgres.sql` for examples.

If you'd like, I can (choose one):
- create the local git commit for you now, or
- run the `gh repo create` command to create the GitHub repository (requires GitHub CLI and your authentication), or
- both.
