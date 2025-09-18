# roseglass-ontology_schema-postgres

This folder contains a minimal PostgreSQL schema and helper files for the `roseglassdb` database.

## Files

- `schema_postgres.sql` - PostgreSQL schema definition
- `init-repo.ps1` - PowerShell script for repository initialization

## Quick Setup

1. Inspect `schema_postgres.sql` and modify types if you plan to use `pgvector`.

2. Initialize and commit locally:
   ```powershell
   cd C:\roseglass\postgres
   git init
   git add .
   git commit -m "Initial commit: postgres schema for roseglassdb"
   ```

3. Push to GitHub:
   ```powershell
   git branch -M main
   git push -u origin main
   ```

## Security Notes

This repo should not contain DB credentials, dumps, or other secrets. Use environment variables or a secrets manager.

## pgvector Support

If you plan to store and search embeddings efficiently, consider installing the `pgvector` extension:

1. In Postgres (as a superuser):
   ```sql
   CREATE EXTENSION IF NOT EXISTS vector;
   ```

2. Create a table using `vector(n)` where `n` is the embedding dimension (for example, 1536).

3. Create an index using ivfflat or other supported indexes for fast approximate nearest neighbor search.

See `schema_postgres.sql` for examples.
