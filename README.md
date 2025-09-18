roseglass - postgres schema

This folder contains a minimal PostgreSQL schema and helper files for the `roseglassdb` database.

Files:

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

If you plan to use pgvector or other extensions, install and enable them in your Postgres instance before creating the table.

pgvector notes
----------------
If you plan to store and search embeddings efficiently, consider installing the `pgvector` extension and using the `vector` type. See `schema_postgres.sql` for an example. Typical steps:

1. In Postgres (as a superuser):
    CREATE EXTENSION IF NOT EXISTS vector;

2. Create a table using `vector(n)` where `n` is the embedding dimension (for example, 1536).

3. Create an index using ivfflat or other supported indexes for fast approximate nearest neighbor search.

Security: Do not store credentials or dumps in this repo.

pgvector notes:
- To use pgvector, install the extension in your database: `CREATE EXTENSION IF NOT EXISTS vector;`.
- Change the `embedding` column to `vector(dim)` and create an ANN index. See `schema_postgres.sql` for examples.

If you'd like, I can (choose one):
- create the local git commit for you now, or
- run the `gh repo create` command to create the GitHub repository (requires GitHub CLI and your authentication), or
- both.
