-- Enable pgvector extension for future semantic search
-- This allows storing and querying embedding vectors
-- See README for next steps on implementing semantic search
create extension if not exists vector with schema extensions;
