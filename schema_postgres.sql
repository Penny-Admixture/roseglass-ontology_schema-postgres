



CREATE TABLE IF NOT EXISTS anythingllm_vectors (
    id TEXT PRIMARY KEY,
    content TEXT,
    metadata JSONB,
    -- Default (no extension): store embedding as a double precision array
    embedding FLOAT8[]
);


-- Optional pgvector example
-- If you want efficient vector similarity search, install the pgvector extension and use the `vector` column type.
-- Example (uncomment and adjust dimension):
-- CREATE EXTENSION IF NOT EXISTS vector;
-- CREATE TABLE IF NOT EXISTS anythingllm_vectors_vector (
--     id TEXT PRIMARY KEY,
--     content TEXT,
--     metadata JSONB,
--     embedding vector(1536)
-- );

-- Indexing example for pgvector (IVFFlat):
-- CREATE INDEX ON anythingllm_vectors_vector USING ivfflat (embedding vector_l2_ops) WITH (lists = 100);

-- Notes on migration: if you later switch to pgvector, export/transform embeddings into the new `vector` column.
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
