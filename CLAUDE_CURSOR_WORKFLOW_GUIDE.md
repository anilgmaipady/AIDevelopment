# Claude + Cursor Hybrid Workflow Guide

> A practical, step-by-step guide for using Claude and Cursor together in an AI-native development workflow

---

## 🎯 Quick Reference

| Phase | Tool | Purpose | Key Output |
|-------|------|---------|-----------|
| **Problem Framing** | 🧠 Claude | Understand the "What" and "Why" | Tech Spec, Architecture Design |
| **Code Planning** | 🧩 Claude Code | Define the "How" | Implementation Plan, File Diffs |
| **Implementation** | 💻 Cursor | Execute the "Do" | Working Code, Tests |
| **Review & Documentation** | 📝 Claude | Document the "Tell" | PR Summary, ADRs, Docs |

---

## 🔄 Enhanced Workflow Diagram

```mermaid
flowchart TB
    Start([🎯 Business Goal / Feature Request]) --> A
    
    subgraph Phase1["🧠 PHASE 1: Problem Framing (Claude)"]
        A[📄 Gather Context]
        A --> A1[Read: PRD, User Stories, Analytics]
        A1 --> A2[Analyze: Business Goals, Constraints, Risks]
        A2 --> A3[Synthesize: Success Metrics, KPIs]
        A3 --> B[📋 Generate Tech Spec]
        B --> B1[System Architecture]
        B --> B2[API Design]
        B --> B3[Data Schema]
        B --> B4[Risk Assessment]
        B --> B5[Evaluation Plan]
    end
    
    subgraph Phase2["🧩 PHASE 2: Code Planning (Claude Code)"]
        C[🔍 Analyze Codebase]
        B5 --> C
        C --> C1[Map Dependencies]
        C1 --> C2[Identify Affected Files]
        C2 --> D[📝 Create Implementation Plan]
        D --> D1[File-by-File Changes]
        D --> D2[Test Strategy]
        D --> D3[Migration Steps]
        D --> D4[Rollback Plan]
    end
    
    subgraph Phase3["💻 PHASE 3: Implementation (Cursor)"]
        E[⚡ Execute Plan]
        D4 --> E
        E --> E1[Apply Code Changes]
        E1 --> E2[Generate Unit Tests]
        E2 --> E3[Run Test Suite]
        E3 --> E4{Tests Pass?}
        E4 -->|No| E5[Debug & Fix]
        E5 --> E3
        E4 -->|Yes| E6[Run Eval Suite]
        E6 --> F[✅ Commit Branch]
    end
    
    subgraph Phase4["📝 PHASE 4: Review & Documentation (Claude)"]
        G[🔍 PR Review]
        F --> G
        G --> G1[Analyze Changes]
        G1 --> G2[Generate PR Summary]
        G2 --> G3[Update Documentation]
        G3 --> G4[Create/Update ADR]
        G4 --> H{Human Approval?}
        H -->|Changes Needed| E5
        H -->|Approved| I[🚀 Deploy]
    end
    
    subgraph Phase5["📊 PHASE 5: Observe & Learn (Claude)"]
        I --> J[Monitor Metrics]
        J --> J1[Cost Analysis]
        J --> J2[Performance Metrics]
        J --> J3[Error Rates]
        J --> J4[User Feedback]
        J4 --> K[📈 Post-Launch Analysis]
        K --> K1[What Worked?]
        K --> K2[What Failed?]
        K --> K3[Drift Detection]
        K --> L[💡 Next Iteration]
    end
    
    L -.->|Feed insights back| Start
    
    style Phase1 fill:#e3f2fd
    style Phase2 fill:#f3e5f5
    style Phase3 fill:#e8f5e9
    style Phase4 fill:#fff3e0
    style Phase5 fill:#fce4ec
```

---

## 📋 PHASE 1: Problem Framing with Claude

### Objective
Translate business goals into technical requirements and architectural design.

### When to Use Claude
- Starting a new feature or major refactor
- Need to understand business context and constraints
- Defining system architecture
- Analyzing tradeoffs and risks
- Creating technical specifications

---

### Step 1.1: Gather and Upload Context

**What to provide to Claude:**

```
📁 Context Bundle:
├── 📄 Product Requirements Document (PRD)
├── 📊 User Analytics / Metrics
├── 🏗️ Current Architecture Diagram
├── 📋 API Documentation (OpenAPI/Swagger)
├── 🗄️ Database Schema (SQL/Prisma)
├── 🔒 Compliance Requirements (HIPAA/SOC2)
└── 💰 Budget/Performance Constraints
```

**Example Prompt:**

```markdown
I'm attaching the following context for a new feature:

1. **PRD**: [Attach or paste PRD]
2. **Current System**: We use Node.js/TypeScript backend, PostgreSQL database, 
   deployed on GCP with Kubernetes
3. **Goal**: Increase user conversion rate by 15% through personalized recommendations
4. **Constraints**: 
   - Must maintain <200ms p95 latency
   - HIPAA compliant (no PHI exposure)
   - Budget: $5K/month incremental cost max
5. **Current Metrics**:
   - Conversion rate: 12%
   - Daily active users: 50K
   - Current recommendation CTR: 8%

**Task**: 
Analyze this context and identify:
- Key technical challenges
- System components that need changes
- Data flow requirements
- Potential risks
- Success metrics to track
```

---

### Step 1.2: Generate Technical Specification

**Claude Prompt Template:**

```markdown
Based on the context provided, please create a comprehensive Tech Spec that includes:

## 1. Executive Summary
- Problem statement
- Proposed solution (high-level)
- Expected impact

## 2. Architecture Design
- System components (existing + new)
- Service interactions (create Mermaid diagram)
- Data flow

## 3. API Design
- New endpoints needed
- Request/response schemas
- Authentication/authorization

## 4. Data Schema Changes
- New tables/collections
- Schema migrations
- Indexes needed

## 5. Technical Approach
- Algorithm/logic overview
- Third-party services (if needed)
- Caching strategy

## 6. Risk Assessment
- Technical risks
- Compliance risks
- Performance risks
- Mitigation strategies

## 7. Success Metrics
- Key Performance Indicators (KPIs)
- Monitoring/alerting
- A/B testing strategy

## 8. Evaluation Plan
- Unit test coverage targets
- Integration test scenarios
- Load test parameters
- Eval suite design (for AI features)

## 9. Timeline & Phases
- Phase 1: MVP (core functionality)
- Phase 2: Optimization
- Phase 3: Scale

Format output as a complete markdown document ready to share with the team.
```

---

### Step 1.3: Refine Architecture with Follow-ups

**Iterative Refinement Prompts:**

```markdown
# Architecture Validation
"Review the proposed architecture against our existing system [attach current arch].
Identify potential conflicts, breaking changes, or integration challenges."

# Scalability Analysis
"Analyze this design for scalability. Will it handle 10x growth? 
What are the bottlenecks? Suggest optimizations."

# Cost Estimation
"Estimate the infrastructure cost for this implementation.
Include: compute, storage, third-party APIs, data transfer."

# Alternative Approaches
"Provide 2-3 alternative architectural approaches for this problem.
Compare pros/cons, cost, complexity, and time-to-market."

# Compliance Check
"Review this design for HIPAA/SOC2 compliance.
Flag any PHI exposure risks, logging concerns, or security gaps."
```

---

### Expected Output from Phase 1

✅ **Tech Spec Document** (`tech_spec.md`)  
✅ **Architecture Diagram** (Mermaid/PlantUML)  
✅ **Risk Register** (`risks.md`)  
✅ **Success Metrics** (KPIs, SLOs)  
✅ **Architecture Decision Record** (`adr/001-feature-name.md`)

---

## 🧩 PHASE 2: Code Planning with Claude Code

### Objective
Transform the tech spec into a concrete, file-by-file implementation plan.

### When to Use Claude Code
- Ready to translate design into code changes
- Need to understand which files to modify
- Planning database migrations
- Creating test strategy
- Mapping dependencies across codebase

---

### Step 2.1: Codebase Context Preparation

**What to provide to Claude:**

```
📁 Codebase Context:
├── 📂 Project structure (tree output or folder list)
├── 📄 Key files related to feature area
├── 🧪 Existing test files
├── 📋 Package.json / requirements.txt
├── 🗄️ Current schema files
└── 🔧 Configuration files (.env.example, config/)
```

**Example Prompt:**

```markdown
I'm implementing the personalized recommendations feature we spec'd earlier.

**Current Codebase Structure**:
```
src/
├── api/
│   ├── controllers/
│   │   └── recommendations.controller.ts
│   └── routes/
│       └── recommendations.routes.ts
├── services/
│   ├── recommendation.service.ts
│   └── user.service.ts
├── models/
│   ├── user.model.ts
│   └── recommendation.model.ts
├── db/
│   └── schema.sql
└── tests/
    ├── unit/
    └── integration/
```

**Key Files** (attaching):
1. `src/services/recommendation.service.ts` - Current recommendation logic
2. `src/db/schema.sql` - Database schema
3. `src/api/controllers/recommendations.controller.ts` - API endpoint

**Task**:
Create a detailed implementation plan with:
1. List of all files to modify/create
2. Specific changes needed in each file
3. Order of implementation (dependencies)
4. Test files to create/update
5. Database migration script
```

---

### Step 2.2: Generate Implementation Plan

**Claude Code Prompt Template:**

```markdown
Based on the tech spec and codebase analysis, create a comprehensive implementation plan:

## Implementation Plan

### Phase 1: Data Layer
**Files to modify/create:**
- [ ] `src/db/migrations/001_add_recommendations_table.sql`
  - Add `user_recommendations` table
  - Add indexes on `user_id` and `created_at`
  - Add `recommendation_interactions` table for tracking

- [ ] `src/models/recommendation.model.ts`
  - Update interface to include new fields
  - Add `RecommendationInteraction` interface
  - Update TypeORM/Prisma entity

**Pseudocode/Key Logic**:
```sql
CREATE TABLE user_recommendations (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES users(id),
  item_id UUID,
  score FLOAT,
  reason TEXT,
  created_at TIMESTAMP,
  expires_at TIMESTAMP
);
CREATE INDEX idx_user_recommendations_user_id ON user_recommendations(user_id);
```

### Phase 2: Service Layer
**Files to modify/create:**
- [ ] `src/services/recommendation.engine.ts` (NEW)
  - Implement recommendation algorithm
  - Add personalization logic
  - Cache recommendations (Redis)

- [ ] `src/services/recommendation.service.ts` (MODIFY)
  - Integrate new engine
  - Update `getRecommendations()` method
  - Add `trackInteraction()` method

**Pseudocode**:
```typescript
// In recommendation.engine.ts
class RecommendationEngine {
  async generatePersonalizedRecommendations(
    userId: string,
    context: UserContext
  ): Promise<Recommendation[]> {
    // 1. Fetch user profile & history
    // 2. Apply personalization algorithm
    // 3. Score and rank items
    // 4. Cache results
    // 5. Return top N recommendations
  }
}
```

### Phase 3: API Layer
**Files to modify/create:**
- [ ] `src/api/controllers/recommendations.controller.ts` (MODIFY)
  - Update GET `/recommendations` endpoint
  - Add POST `/recommendations/:id/interact` endpoint
  - Add error handling for cache misses

**Expected Endpoint Behavior**:
```typescript
GET /api/v1/recommendations?userId={id}&limit=10
Response: {
  recommendations: Array<{
    id: string,
    itemId: string,
    score: number,
    reason: string
  }>,
  metadata: {
    generatedAt: string,
    expiresAt: string
  }
}
```

### Phase 4: Testing
**Files to create:**
- [ ] `tests/unit/recommendation.engine.test.ts`
  - Test algorithm logic
  - Test edge cases (new user, no history)
  
- [ ] `tests/integration/recommendations.api.test.ts`
  - Test full endpoint flow
  - Test caching behavior
  - Test interaction tracking

**Test Coverage Targets**:
- Unit tests: >85% coverage
- Integration tests: All happy paths + error scenarios

### Phase 5: Deployment & Monitoring
**Files to create/modify:**
- [ ] `migrations/001_recommendations.sql` - Run in staging first
- [ ] `config/feature-flags.ts` - Add `ENABLE_PERSONALIZED_RECS`
- [ ] `monitoring/dashboards/recommendations.json` - Grafana dashboard
- [ ] `docs/api/recommendations.md` - API documentation

**Rollout Plan**:
1. Deploy to staging, run load tests
2. Deploy to prod with feature flag OFF
3. Enable for 10% traffic (A/B test)
4. Monitor metrics for 48hrs
5. Gradual rollout to 100%

### Dependencies & Order
```mermaid
graph TD
    A[DB Migration] --> B[Models Update]
    B --> C[Service Layer]
    C --> D[API Layer]
    D --> E[Tests]
    E --> F[Deploy Staging]
    F --> G[Deploy Prod]
```

### Rollback Strategy
If issues detected:
1. Disable feature flag
2. Revert API changes (if needed)
3. Service layer falls back to old recommendation logic
4. Database changes are additive (no data loss)
```

---

### Step 2.3: Generate File-Level Diffs

**Prompt for Specific File Changes:**

```markdown
For the file `src/services/recommendation.service.ts`, provide:

1. **Current Code Analysis**: What does this file currently do?
2. **Proposed Changes**: Specific code blocks to add/modify/remove
3. **Diff Format**: Show before/after for each change
4. **Dependency Changes**: New imports or dependencies needed
5. **Breaking Changes**: Any changes to public API/interface

Format as:
## File: src/services/recommendation.service.ts

### Current Functionality
[Analysis]

### Change 1: Add personalization method
**Location**: After line 45
**Add**:
```typescript
async getPersonalizedRecommendations(
  userId: string,
  options: RecommendationOptions
): Promise<Recommendation[]> {
  // Implementation
}
```

### Change 2: Update existing method
**Location**: Lines 20-35
**Before**:
```typescript
// old code
```
**After**:
```typescript
// new code
```
```

---

### Expected Output from Phase 2

✅ **Implementation Plan** (`implementation_plan.md`)  
✅ **File-by-File Diff Plan** (for each file to change)  
✅ **Database Migration Scripts**  
✅ **Test Plan** (`test_plan.md`)  
✅ **Dependency Graph** (Mermaid diagram)  
✅ **Rollback Strategy**

---

## 💻 PHASE 3: Implementation with Cursor

### Objective
Execute the implementation plan efficiently using Cursor's AI-native IDE capabilities.

### When to Use Cursor
- Writing/editing code
- Generating tests
- Refactoring
- Debugging
- Running local tests
- Any file-based code operations

---

### Step 3.1: Set Up Cursor Context

**Project Rules Configuration**

Create `.cursor/project_rules.md` in your repo:

```markdown
# Project Context for AI

## Tech Stack
- Backend: Node.js 18, TypeScript 5.x, Express
- Database: PostgreSQL 15, Prisma ORM
- Testing: Jest, Supertest
- Deployment: GCP (Kubernetes)

## Coding Standards
- Use TypeScript strict mode
- Follow Airbnb style guide
- Prefer async/await over promises
- Use dependency injection
- Maximum function length: 50 lines
- Test coverage minimum: 80%

## Architecture Patterns
- Use service layer for business logic
- Controllers only handle HTTP concerns
- Models are thin (just schema definitions)
- Use repository pattern for data access

## Security Requirements
- Never log PHI (Protected Health Information)
- Always validate input with Zod
- Use parameterized queries (prevent SQL injection)
- Rate limit all public endpoints

## File Organization
src/
├── api/        # HTTP layer (controllers, routes, middleware)
├── services/   # Business logic
├── models/     # Data models
├── db/         # Database utilities
├── utils/      # Shared utilities
└── tests/      # Test files mirror src/ structure

## Testing Requirements
- Unit tests: test individual functions
- Integration tests: test API endpoints
- Use factories for test data
- Clean up test data in afterEach()

## Git Commit Convention
- feat: New feature
- fix: Bug fix
- refactor: Code restructuring
- test: Test updates
- docs: Documentation
```

---

### Step 3.2: Implement Using Cursor Agent Mode

**Approach A: Feed Claude's Implementation Plan to Cursor**

1. **Copy the implementation plan from Claude**
2. **Open Cursor Chat** (Cmd+L or Ctrl+L)
3. **Paste the plan with this prompt:**

```markdown
I have an implementation plan from our technical design phase. 
Please execute it step-by-step:

[PASTE CLAUDE'S IMPLEMENTATION PLAN HERE]

**Instructions**:
1. Start with Phase 1 (Data Layer)
2. Show me each file before making changes
3. Generate corresponding tests for each change
4. Run tests after each phase
5. Alert me if you encounter any issues or ambiguities

Let's begin with Phase 1. Show me the migration file first.
```

**Approach B: Interactive Implementation**

```markdown
# Step-by-step prompts in Cursor:

## Step 1: Database Migration
"Create a new migration file at src/db/migrations/001_add_recommendations.sql
that adds the user_recommendations table according to this schema: [paste schema]"

## Step 2: Update Models
"Update src/models/recommendation.model.ts to add these new fields: [list fields].
Ensure TypeScript types match the database schema."

## Step 3: Create Service
"Create a new file src/services/recommendation.engine.ts that implements 
a personalization algorithm. Use this pseudocode: [paste pseudocode]"

## Step 4: Update Controller
"Update src/api/controllers/recommendations.controller.ts to add a new endpoint 
GET /recommendations with these parameters: [list params]. 
Use the new recommendation.engine.ts service."

## Step 5: Generate Tests
"Generate comprehensive unit tests for recommendation.engine.ts.
Test cases should cover: new users, users with history, edge cases, error handling."
```

---

### Step 3.3: Cursor Agent Mode (Autonomous Execution)

**For complex multi-file changes:**

1. **Enable Agent Mode** in Cursor (Cmd+Shift+L)
2. **Provide high-level goal:**

```markdown
Implement the personalized recommendations feature:

**Goal**: Add personalized recommendation system based on user behavior

**Requirements**:
1. Add database table for storing recommendations
2. Create recommendation engine service that scores items
3. Expose new API endpoint GET /recommendations
4. Add interaction tracking POST /recommendations/:id/interact
5. Write tests with >80% coverage
6. Update API documentation

**Context**:
- Implementation plan: [attach implementation_plan.md]
- Current codebase: src/ directory
- Follow project coding standards in .cursor/project_rules.md

**Constraints**:
- Maintain backward compatibility
- No breaking changes to existing API
- All changes must have tests

Please execute this implementation. Ask for confirmation before:
- Making database schema changes
- Modifying public APIs
- Deleting existing code
```

**Cursor Agent will:**
- Read relevant files
- Make changes across multiple files
- Generate tests
- Run tests
- Show you a summary of changes

---

### Step 3.4: Test Execution

**Run tests incrementally:**

```bash
# In Cursor terminal:

# Unit tests only
npm test -- recommendation.engine.test.ts

# Integration tests
npm test -- recommendations.api.test.ts

# All tests
npm test

# Coverage report
npm test -- --coverage
```

**If tests fail, prompt Cursor:**

```markdown
The test `should generate personalized recommendations for new user` is failing 
with error: [paste error].

Debug this test and fix the issue in recommendation.engine.ts.
```

---

### Step 3.5: Code Review Before Commit

**Self-review prompts in Cursor:**

```markdown
# Security Review
"Review all changes for security vulnerabilities:
- SQL injection risks
- PHI exposure in logs
- Input validation gaps
- Authentication/authorization"

# Performance Review
"Analyze the recommendation.engine.ts for performance issues:
- N+1 query problems
- Missing indexes
- Inefficient algorithms
- Memory leaks"

# Code Quality Review
"Review all changes for code quality:
- Are functions too long?
- Is there duplicated code?
- Are names descriptive?
- Is error handling complete?"
```

---

### Expected Output from Phase 3

✅ **Working Code** (all files modified/created)  
✅ **Passing Tests** (unit + integration)  
✅ **Test Coverage Report** (>80%)  
✅ **Clean Git Branch** (ready for PR)  
✅ **No Linter Errors**

---

## 📝 PHASE 4: Review & Documentation with Claude

### Objective
Generate PR summaries, update documentation, and create architectural decision records.

### When to Use Claude
- Summarizing PR changes
- Writing documentation
- Creating ADRs (Architecture Decision Records)
- Generating changelogs
- Updating API docs
- Writing postmortems

---

### Step 4.1: Generate PR Summary

**Export git diff and send to Claude:**

```bash
# In terminal:
git diff main...feature/personalized-recommendations > changes.diff
```

**Claude Prompt:**

```markdown
I've implemented a new feature and need a comprehensive PR summary.

**Context**:
- Feature: Personalized recommendations system
- Tech Spec: [attach tech_spec.md]
- Implementation Plan: [attach implementation_plan.md]
- Code Changes: [attach changes.diff]

**Task**: Generate a PR summary that includes:

## PR Title
[Semantic, descriptive title]

## Summary
[High-level description of what changed and why]

## Changes
### Added
- [List new files/features]

### Modified
- [List changed files and what changed]

### Database Changes
- [Migrations, schema updates]

## Technical Details
### Architecture Impact
- [How this affects system architecture]

### Performance Implications
- [Expected performance impact]

### Security Considerations
- [Any security-relevant changes]

## Testing
- [ ] Unit tests added/updated
- [ ] Integration tests added/updated
- [ ] Manual testing completed
- [ ] Load testing (if applicable)

## Deployment Notes
- [ ] Database migrations needed
- [ ] Feature flags required
- [ ] Config changes needed
- [ ] Third-party dependencies added

## Rollback Plan
[How to quickly rollback if issues arise]

## Screenshots/Demos
[If applicable]

## Related Issues
Closes #[issue_number]

## Checklist
- [ ] Code follows project style guide
- [ ] Tests pass locally
- [ ] Coverage meets threshold (>80%)
- [ ] Documentation updated
- [ ] No sensitive data in code/logs
- [ ] Backward compatible (or breaking changes documented)
```

---

### Step 4.2: Update API Documentation

**Claude Prompt:**

```markdown
Update our API documentation based on the new endpoints added.

**Current API Docs**: [paste existing docs section]
**New Code**: [paste new controller file]

**Task**: Generate updated API documentation in OpenAPI 3.0 format:

```yaml
paths:
  /api/v1/recommendations:
    get:
      summary: Get personalized recommendations for user
      description: |
        Returns personalized item recommendations based on user behavior,
        preferences, and historical interactions.
      parameters:
        - name: userId
          in: query
          required: true
          schema:
            type: string
            format: uuid
        - name: limit
          in: query
          required: false
          schema:
            type: integer
            default: 10
            maximum: 50
      responses:
        200:
          description: Successful response
          content:
            application/json:
              schema:
                type: object
                properties:
                  recommendations:
                    type: array
                    items:
                      $ref: '#/components/schemas/Recommendation'
        # ... more responses
```

Also include:
- Example requests (curl)
- Example responses (JSON)
- Error codes and meanings
- Rate limiting info
```

---

### Step 4.3: Create Architecture Decision Record (ADR)

**Claude Prompt:**

```markdown
Create an ADR (Architecture Decision Record) for this implementation.

**Context**:
- Tech Spec: [attach]
- Implementation: [summary]
- Alternatives Considered: [if any]

**Template**:

# ADR-XXX: [Decision Title]

## Status
[Proposed | Accepted | Deprecated | Superseded]

## Context
[What problem are we solving? What constraints exist?]

## Decision
[What did we decide to do?]

## Consequences

### Positive
- [Benefits of this decision]

### Negative
- [Drawbacks or tradeoffs]

### Risks
- [What could go wrong?]

## Alternatives Considered

### Alternative 1: [Name]
**Pros**: [List]
**Cons**: [List]
**Why rejected**: [Reason]

### Alternative 2: [Name]
**Pros**: [List]
**Cons**: [List]
**Why rejected**: [Reason]

## Implementation Notes
- [Key technical details]
- [Dependencies]
- [Migration path]

## References
- [Link to tech spec]
- [Link to PR]
- [Related ADRs]

## Metadata
- **Author**: [Name]
- **Date**: [YYYY-MM-DD]
- **Reviewers**: [Names]
- **Related Issues**: #[issue numbers]
```

---

### Step 4.4: Generate Changelog Entry

**Claude Prompt:**

```markdown
Generate a changelog entry for this release.

**Changes**: [paste PR summary]
**Version**: v2.5.0
**Release Date**: 2025-10-25

**Format** (Keep-a-Changelog style):

## [2.5.0] - 2025-10-25

### Added
- Personalized recommendations system based on user behavior
- New API endpoint `GET /api/v1/recommendations` for fetching recommendations
- Interaction tracking endpoint `POST /api/v1/recommendations/:id/interact`
- Database table `user_recommendations` for storing recommendation cache

### Changed
- Recommendation service now uses collaborative filtering algorithm
- Improved recommendation response time from ~500ms to ~150ms
- Updated API documentation with new endpoints

### Fixed
- [Any bugs fixed in this release]

### Deprecated
- [Any deprecated features]

### Security
- Added rate limiting to recommendations endpoint
- Enhanced input validation for user IDs

### Migration Notes
- Run database migration: `npm run migrate up`
- Add environment variable: `RECOMMENDATIONS_CACHE_TTL=3600`
- Enable feature flag: `ENABLE_PERSONALIZED_RECS=true`
```

---

### Step 4.5: Post-Implementation Documentation

**Update README/Wiki:**

**Claude Prompt:**

```markdown
Update the project README to include information about the new recommendations feature.

**Current README**: [paste relevant section]
**New Feature**: Personalized Recommendations

**Add Section**:

## Recommendations System

### Overview
The personalized recommendations system provides users with tailored item suggestions 
based on their behavior, preferences, and historical interactions.

### Architecture
[Add Mermaid diagram showing recommendation flow]

### Usage

#### API Endpoint
```bash
curl -X GET "https://api.example.com/v1/recommendations?userId=123&limit=10" \
  -H "Authorization: Bearer <token>"
```

#### Response Format
```json
{
  "recommendations": [
    {
      "id": "rec_123",
      "itemId": "item_456",
      "score": 0.92,
      "reason": "Based on your recent activity"
    }
  ],
  "metadata": {
    "generatedAt": "2025-10-21T10:30:00Z",
    "expiresAt": "2025-10-21T11:30:00Z"
  }
}
```

### Configuration
| Environment Variable | Description | Default |
|---------------------|-------------|---------|
| `RECOMMENDATIONS_CACHE_TTL` | Cache duration in seconds | 3600 |
| `RECOMMENDATIONS_MAX_ITEMS` | Max recommendations returned | 50 |

### Monitoring
- **Dashboard**: [Link to Grafana dashboard]
- **Key Metrics**:
  - Recommendation generation time (p95)
  - Cache hit rate
  - API error rate

### Troubleshooting
[Common issues and solutions]
```

---

### Expected Output from Phase 4

✅ **PR Summary** (comprehensive, ready to post)  
✅ **Updated API Documentation** (OpenAPI spec)  
✅ **Architecture Decision Record** (ADR)  
✅ **Changelog Entry** (semantic versioning)  
✅ **Updated README/Wiki** (user-facing docs)  
✅ **Runbook** (operations guide)

---

## 📊 PHASE 5: Post-Launch Analysis (Bonus)

### After Feature Deploys

**Claude can help with:**

### 5.1: Analyze Metrics

**Claude Prompt:**

```markdown
Analyze the post-launch metrics for the recommendations feature.

**Metrics Data** (past 7 days):
- API latency (p50): 120ms, (p95): 180ms, (p99): 350ms
- Cache hit rate: 87%
- Error rate: 0.3%
- Recommendations served: 1.2M
- User engagement (click-through): 14% (baseline was 8%)
- Conversion rate: 15.5% (goal was 15%, baseline was 12%)
- Infrastructure cost: $4,200/month (budget was $5K)

**Task**: Provide analysis:
1. Did we meet our success criteria?
2. What's performing well?
3. What needs optimization?
4. Recommended next steps
```

---

### 5.2: Detect Issues/Drift

**Claude Prompt:**

```markdown
Review error logs and identify patterns.

**Error Logs** (past 24 hours): [paste logs]

**Task**:
1. Categorize errors by type
2. Identify root causes
3. Prioritize by impact (volume × severity)
4. Suggest fixes for top 3 issues
```

---

### 5.3: Plan Next Iteration

**Claude Prompt:**

```markdown
Based on the launch results and feedback, plan the next iteration.

**Launch Results**: [paste metrics analysis]
**User Feedback**: [paste feedback summary]
**Technical Debt**: [any shortcuts taken during implementation]

**Task**: Create a plan for v2 including:
1. Quick wins (low effort, high impact)
2. Performance optimizations
3. New features to add
4. Technical debt to address
5. Prioritization recommendation
```

---

## 🎯 Best Practices Summary

### For Claude

✅ **Do:**
- Provide comprehensive context (PRD, architecture, constraints)
- Ask for multiple alternatives when making design decisions
- Request structured outputs (markdown, YAML, Mermaid)
- Iterate: refine specs based on feedback
- Use for high-level reasoning and documentation

❌ **Don't:**
- Ask Claude to execute code (it can't run code)
- Expect it to know your codebase without context
- Use for simple code completions (Cursor is faster)

---

### For Cursor

✅ **Do:**
- Set up `.cursor/project_rules.md` for consistent context
- Use Agent Mode for multi-file changes
- Run tests frequently
- Review AI-generated code for security/performance
- Use for implementation, refactoring, and testing

❌ **Don't:**
- Expect deep architectural reasoning (use Claude)
- Skip code review of AI-generated code
- Use without providing clear implementation plan

---

### Workflow Tips

1. **Context is King**: The better context you provide, the better the output
2. **Iterate Rapidly**: Don't aim for perfection in first pass
3. **Human in the Loop**: Always review AI outputs critically
4. **Save Artifacts**: Keep tech specs, ADRs, and plans in version control
5. **Measure Impact**: Track before/after metrics to validate decisions

---

## 📁 Recommended Repository Structure

```
your-project/
├── .cursor/
│   └── project_rules.md           # Cursor context configuration
├── docs/
│   ├── architecture/
│   │   ├── system-overview.md
│   │   └── adr/                   # Architecture Decision Records
│   │       ├── 001-recommendation-system.md
│   │       └── template.md
│   ├── api/
│   │   └── openapi.yaml           # API documentation
│   ├── runbooks/
│   │   └── recommendations.md     # Operations guide
│   └── specs/
│       └── personalized-recs.md   # Tech specs
├── src/
│   └── [your code]
├── tests/
│   └── [your tests]
└── .github/
    └── pull_request_template.md   # PR template (use Claude's format)
```

---

## 🚀 Quick Start Checklist

### Initial Setup (One-time)

- [ ] Create `.cursor/project_rules.md` with your coding standards
- [ ] Set up Claude Project with your org context
- [ ] Create tech spec template
- [ ] Create ADR template
- [ ] Set up docs/ folder structure
- [ ] Configure CI/CD for running evals

### For Each New Feature

- [ ] **Phase 1 (Claude)**: Create tech spec from business requirements
- [ ] **Phase 2 (Claude)**: Generate implementation plan
- [ ] **Phase 3 (Cursor)**: Execute implementation + tests
- [ ] **Phase 4 (Claude)**: Generate PR summary, docs, ADR
- [ ] **Phase 5 (Human + Claude)**: Deploy, monitor, analyze

---

## 📚 Additional Resources

### Claude Prompt Library
- [Tech Spec Template](./templates/tech_spec_template.md)
- [ADR Template](./templates/adr_template.md)
- [Implementation Plan Template](./templates/implementation_plan_template.md)

### Cursor Configuration
- [Project Rules Examples](./templates/cursor_project_rules.md)
- [Agent Mode Guide](./guides/cursor_agent_mode.md)

### Evaluation & Quality
- [Eval Suite Setup](./guides/eval_suite_setup.md)
- [TDD + EDD Guide](./guides/tdd_edd_guide.md)

---

## 💡 Pro Tips

### 1. Create Reusable Prompt Templates
Save your best prompts as templates for consistency across features.

### 2. Use Claude Projects Feature
Store org-specific context (architecture, standards) in Claude Projects so you don't have to re-upload every time.

### 3. Cursor + Claude API Integration
Build a simple script that:
- Runs in Cursor terminal
- Sends code/questions to Claude API
- Brings results back into Cursor

### 4. Automate PR Summaries
Create a git hook that:
- Generates diff on commit
- Sends to Claude API
- Outputs PR template

### 5. Measure Your Velocity
Track metrics:
- Time from idea → deployed feature
- Lines of code written (human vs AI)
- Bug rate (before/after AI adoption)
- Developer satisfaction

---

*This workflow guide is a living document. As you use Claude + Cursor, refine it based on what works for your team.*

**Questions or improvements?** Open an issue or contribute to this guide!

