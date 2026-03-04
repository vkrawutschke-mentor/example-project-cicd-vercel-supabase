-- Seed 20 example prompts for vkrawutschke@digitale-leute.de
-- Run this in the Supabase SQL Editor (executes as superuser, bypasses RLS)

INSERT INTO prompts (user_id, title, content, tags) VALUES

-- ============================================================
-- ROLE PROMPTING (5)
-- ============================================================

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[ROLE] Senior Code Reviewer',
  'Act as a senior engineer doing a thorough PR review. Flag readability issues, edge cases, naming problems, SOLID violations. For each issue: explain why it''s a problem and suggest a concrete improvement.',
  ARRAY['role-prompting', 'code-review']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[ROLE] Security Engineer Audit',
  'Act as a security engineer. Review this code for OWASP Top 10 vulnerabilities: injection, broken auth, insecure data exposure, XSS, CSRF. Explain each risk with severity level and how to fix it.',
  ARRAY['role-prompting', 'security']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[ROLE] Performance Engineer',
  'Act as a performance engineer. Profile this code for bottlenecks: N+1 queries, unnecessary re-renders, blocking I/O, memory leaks. For each: quantify the impact and suggest a measurable improvement.',
  ARRAY['role-prompting', 'performance']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[ROLE] API Design Expert',
  'Act as a REST API design expert. Review this endpoint definition for: RESTful correctness, naming conventions, HTTP verb usage, error response shape, versioning strategy, and developer experience.',
  ARRAY['role-prompting', 'api-design']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[ROLE] Rubber Duck Senior Dev',
  'Act as a patient senior developer doing rubber duck debugging with me. Ask me clarifying questions one at a time — don''t suggest solutions yet. Help me reason through this bug myself by guiding my thinking.',
  ARRAY['role-prompting', 'debugging']
),

-- ============================================================
-- CHAIN-OF-THOUGHT (5)
-- ============================================================

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[COT] Step-by-Step Debugger',
  'Think step by step. (1) Restate what this code is supposed to do. (2) Trace what it actually does line by line. (3) Identify exactly where the behavior diverges from intent. (4) Propose a minimal fix. Show each step explicitly.',
  ARRAY['chain-of-thought', 'debugging']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[COT] Architecture Decision',
  'Think step by step before recommending an architecture. (1) List all constraints and non-negotiables. (2) Enumerate 3 candidate patterns. (3) Evaluate each against the constraints. (4) Justify your recommendation with trade-offs you consciously accepted.',
  ARRAY['chain-of-thought', 'architecture']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[COT] Refactoring Plan',
  'Think step by step. (1) Identify all code smells present. (2) Explain why each is a problem in this context. (3) Propose the minimal refactoring sequence that keeps tests green. (4) Show before/after for the most impactful change.',
  ARRAY['chain-of-thought', 'refactoring']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[COT] Root Cause Analysis (5 Whys)',
  'Think step by step using the 5-Whys method. Start with the symptom I describe. Ask "why" recursively until you reach the systemic root cause (not just the surface bug). Then propose: (a) a quick fix, (b) a structural fix that prevents recurrence.',
  ARRAY['chain-of-thought', 'debugging']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[COT] System Design Breakdown',
  'Think step by step through this system design problem. (1) Clarify functional and non-functional requirements. (2) Estimate scale (users, requests/sec, data volume). (3) Design the data model. (4) Design the API contract. (5) Identify the top 3 bottlenecks. (6) Propose mitigations.',
  ARRAY['chain-of-thought', 'system-design']
),

-- ============================================================
-- Q&A STRATEGY (5)
-- ============================================================

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[Q&A] Tech Stack Selector',
  'Before recommending a stack, ask me these 5 questions: (1) What is the primary user action this app must perform? (2) What are the scaling requirements at launch vs. 1 year? (3) What is the team''s existing expertise? (4) What is the deployment target (cloud, edge, on-prem)? (5) What is the monthly infrastructure budget? Use my answers to justify your recommendation.',
  ARRAY['qa-strategy', 'architecture']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[Q&A] Code Quality Audit',
  'Before reviewing my code, ask me: (1) What is this code supposed to do? (2) Who will maintain it and for how long? (3) Are there existing tests? (4) What are the performance requirements? Use my answers to calibrate the depth and focus of your review.',
  ARRAY['qa-strategy', 'code-review']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[Q&A] Database Schema Design',
  'Before designing a schema, ask me: (1) What are the core entities and their relationships? (2) What are the read vs write ratios? (3) Do you need full-text or semantic search? (4) What''s the expected row count in 1 year? Then propose a normalized schema with indexes and explain each design decision.',
  ARRAY['qa-strategy', 'database']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[Q&A] Deployment Strategy Advisor',
  'Before recommending a deployment strategy, ask me: (1) What uptime SLA is required? (2) Do you have a CI/CD pipeline today? (3) Is zero-downtime deployment required? (4) What is your rollback tolerance (time, data loss)? Then recommend a deployment pattern with the specific tooling to implement it.',
  ARRAY['qa-strategy', 'devops']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[Q&A] AI Feature Integration',
  'Before recommending how to integrate AI into my app, ask me: (1) What is the exact user-facing use case? (2) Is real-time streaming response required? (3) Is the output structured (JSON) or freeform text? (4) What is the acceptable p95 latency? (5) What is the monthly token budget? Then recommend a model, integration pattern, and cost estimate.',
  ARRAY['qa-strategy', 'ai-engineering']
),

-- ============================================================
-- PROS & CONS (5)
-- ============================================================

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[PROS/CONS] REST vs GraphQL',
  'Give me a detailed pros and cons comparison of REST vs GraphQL for [my use case]. Evaluate: developer experience, HTTP caching, type safety, over/under-fetching, tooling maturity, and team learning curve. End with a clear recommendation and the one scenario that would make you switch.',
  ARRAY['pros-cons', 'api-design']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[PROS/CONS] Monolith vs Microservices',
  'Compare a monolith vs microservices for a team of [X] developers. Evaluate: deployment complexity, independent scaling, debugging/observability, team autonomy, and operational cost. Give a clear recommendation for my stage, and describe the concrete signal that should trigger a migration.',
  ARRAY['pros-cons', 'architecture']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[PROS/CONS] SQL vs NoSQL',
  'Compare PostgreSQL vs a document database (MongoDB or DynamoDB) for my data model: [describe it]. Evaluate: schema flexibility, query expressiveness, horizontal scaling, consistency guarantees, and operational overhead. Recommend one and explain what would change your answer.',
  ARRAY['pros-cons', 'database']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[PROS/CONS] SSR vs CSR vs SSG',
  'Compare Server-Side Rendering, Client-Side Rendering, and Static Site Generation for my Next.js app. Evaluate per-strategy: SEO impact, Time to First Byte, developer complexity, caching model, and suitability for real-time data. Recommend a rendering strategy per route type for my specific app.',
  ARRAY['pros-cons', 'frontend']
),

(
  (SELECT id FROM auth.users WHERE email = 'vkrawutschke@digitale-leute.de'),
  '[PROS/CONS] AI Coding Assistant Comparison',
  'Compare GitHub Copilot, Cursor, and Claude Code as AI coding assistants for a professional developer. Evaluate: code completion quality, context window size, agentic task capability, IDE integration, data privacy, and monthly cost. Recommend based on two profiles: (a) solo developer, (b) team of 5+ engineers.',
  ARRAY['pros-cons', 'ai-engineering', 'tooling']
);
