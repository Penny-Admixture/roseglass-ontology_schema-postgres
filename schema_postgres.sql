-- PostgreSQL schema for roseglassdb
-- Generated 2025-09-18

-- NOTE: This file contains two things: an optional CREATE DATABASE block (useful when run as a superuser)
-- and a set of DDL statements to create the `anythingllm_vectors` table.
-- If you run these statements from inside an existing database (psql -d roseglassdb -f schema_postgres.sql),
-- skip or remove the CREATE DATABASE block.

-- Optional: create database (run as a superuser or an account that can create DBs)
-- Uncomment the block below if you need the database created by this script.
--
-- CREATE DATABASE roseglassdb
--     WITH
--     OWNER = postgres
--     ENCODING = 'UTF8'
--     LC_COLLATE = 'en-US'
--     LC_CTYPE = 'en-US'
--     LOCALE_PROVIDER = 'libc'
--     TABLESPACE = pg_default
--     CONNECTION LIMIT = -1
--     IS_TEMPLATE = False;

-- Main table: adapted from your SQLite schema.
-- Columns and rationale:
-- - id: text primary key. Use UUIDs if you prefer guaranteed uniqueness.
-- - content: free text blob
-- - metadata: JSONB for flexible metadata storage and indexing
-- - embedding: by default stored as FLOAT8[]; if you install pgvector, switch to `vector` type for fast nearest-neighbor searches.

CREATE TABLE IF NOT EXISTS anythingllm_vectors (
    id TEXT PRIMARY KEY,
    content TEXT,
    metadata JSONB,
    embedding FLOAT8[]
);

-- Optional: pgvector instructions
-- If you plan to perform vector similarity search, consider installing the pgvector extension.
-- Example (run as a superuser in the cluster or database):
--   CREATE EXTENSION IF NOT EXISTS vector;
-- Then alter the table to use the vector type (example for 1536-dim embeddings):
--   ALTER TABLE anythingllm_vectors
--     ALTER COLUMN embedding TYPE vector(1536)
--     USING embedding::vector;
-- And create an index for fast ANN queries (using ivfflat):
--   CREATE INDEX ON anythingllm_vectors USING ivfflat (embedding) WITH (lists = 100);

-- Example helper SQL for inserting a row (adjust for your client):
-- INSERT INTO anythingllm_vectors (id, content, metadata, embedding)
-- VALUES ('id-1', 'some text', '{"source":"import"}', ARRAY[0.001, 0.23, 0.5]);

-- If you use pgvector, a sample similarity query would look like:
-- SELECT id, content, metadata
-- FROM anythingllm_vectors
-- ORDER BY embedding <-> ARRAY[0.001,0.23,0.5]::vector
-- LIMIT 10;

-- End of schema file.
