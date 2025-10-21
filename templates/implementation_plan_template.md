# Implementation Plan: [Feature Name]

**Feature**: [Short description]  
**Tech Spec**: [Link to tech spec]  
**Target Completion**: [Date]  
**Owner**: [Name/Team]  
**Status**: `Planning` | `In Progress` | `In Review` | `Complete`

---

## 📋 Executive Summary

### What We're Building
[1-2 sentence description of the feature]

### Success Criteria
- [ ] All tests pass (unit, integration, e2e)
- [ ] Performance targets met (p95 < 200ms)
- [ ] Code review approved
- [ ] Documentation updated
- [ ] Deployed to production

### Timeline
| Phase | Duration | Completion Date |
|-------|----------|----------------|
| Phase 1: Data Layer | 2 days | [YYYY-MM-DD] |
| Phase 2: Service Layer | 3 days | [YYYY-MM-DD] |
| Phase 3: API Layer | 2 days | [YYYY-MM-DD] |
| Phase 4: Testing | 2 days | [YYYY-MM-DD] |
| Phase 5: Deployment | 1 day | [YYYY-MM-DD] |
| **Total** | **10 days** | **[YYYY-MM-DD]** |

---

## 🎯 Implementation Phases

---

## Phase 1: Data Layer

### Objective
Set up database schema, migrations, and data models.

### Files to Create

#### 1. Database Migration
**File**: `src/db/migrations/001_add_feature_name.sql`

**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Changes**:
```sql
-- Add new tables
CREATE TABLE [table_name] (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  [column1] VARCHAR(255) NOT NULL,
  [column2] INTEGER,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add indexes for performance
CREATE INDEX idx_[table]_[column] ON [table]([column]);

-- Add constraints
ALTER TABLE [table] ADD CONSTRAINT [constraint_name] 
  CHECK ([column] >= 0);
```

**Dependencies**: None

**Test Plan**:
- [ ] Migration runs successfully on empty database
- [ ] Migration is idempotent (can run multiple times)
- [ ] Rollback script works correctly
- [ ] All constraints enforce correctly

---

#### 2. Data Models
**File**: `src/models/[feature].model.ts`

**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Changes**:
```typescript
// src/models/[feature].model.ts

import { Entity, PrimaryGeneratedColumn, Column, CreateDateColumn } from 'typeorm';

/**
 * [Feature] entity representing [description]
 */
@Entity('[table_name]')
export class [FeatureName] {
  @PrimaryGeneratedColumn('uuid')
  id: string;

  @Column({ type: 'varchar', length: 255 })
  [field1]: string;

  @Column({ type: 'integer', nullable: true })
  [field2]?: number;

  @CreateDateColumn({ name: 'created_at' })
  createdAt: Date;

  @UpdateDateColumn({ name: 'updated_at' })
  updatedAt: Date;
}

// Export types for use across application
export interface [FeatureName]CreateInput {
  [field1]: string;
  [field2]?: number;
}

export interface [FeatureName]UpdateInput {
  [field1]?: string;
  [field2]?: number;
}
```

**Dependencies**: Migration must run first

**Test Plan**:
- [ ] Model correctly maps to database table
- [ ] TypeScript types are correct
- [ ] Default values work as expected

---

### Phase 1 Checklist
- [ ] Migration script created and tested
- [ ] Rollback script created and tested
- [ ] Data models created
- [ ] Models tested (unit tests)
- [ ] Migration run in dev environment
- [ ] Migration run in staging environment
- [ ] Documentation updated (schema.md)

**Estimated Time**: 2 days  
**Actual Time**: [Fill after completion]

---

## Phase 2: Service Layer

### Objective
Implement business logic for the feature.

### Files to Create/Modify

#### 1. Repository Layer
**File**: `src/repositories/[feature].repository.ts`

**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Changes**:
```typescript
// src/repositories/[feature].repository.ts

import { Repository } from 'typeorm';
import { [FeatureName] } from '../models/[feature].model';

export class [FeatureName]Repository {
  constructor(private repo: Repository<[FeatureName]>) {}

  async findById(id: string): Promise<[FeatureName] | null> {
    return this.repo.findOne({ where: { id } });
  }

  async create(data: [FeatureName]CreateInput): Promise<[FeatureName]> {
    const entity = this.repo.create(data);
    return this.repo.save(entity);
  }

  async update(id: string, data: [FeatureName]UpdateInput): Promise<[FeatureName]> {
    await this.repo.update(id, data);
    return this.findById(id);
  }

  async delete(id: string): Promise<void> {
    await this.repo.delete(id);
  }

  async findByUserId(userId: string): Promise<[FeatureName][]> {
    return this.repo.find({ where: { userId } });
  }
}
```

**Dependencies**: Data models from Phase 1

**Test Plan**:
- [ ] CRUD operations work correctly
- [ ] Edge cases handled (not found, validation)
- [ ] Database constraints enforced

---

#### 2. Service Layer
**File**: `src/services/[feature].service.ts`

**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Changes**:
```typescript
// src/services/[feature].service.ts

import { [FeatureName]Repository } from '../repositories/[feature].repository';
import { BusinessLogicError } from '../errors';

export class [FeatureName]Service {
  constructor(
    private repo: [FeatureName]Repository,
    // Inject other dependencies
  ) {}

  /**
   * [Description of what this method does]
   * @param input - [Description]
   * @returns Promise<[FeatureName]>
   * @throws BusinessLogicError if [condition]
   */
  async create[FeatureName](input: [FeatureName]CreateInput): Promise<[FeatureName]> {
    // 1. Validate input
    this.validateInput(input);
    
    // 2. Business logic
    const processed = await this.processBusinessLogic(input);
    
    // 3. Save to database
    const result = await this.repo.create(processed);
    
    // 4. Post-processing (e.g., send events, update cache)
    await this.postProcess(result);
    
    return result;
  }

  async get[FeatureName]ById(id: string): Promise<[FeatureName]> {
    const result = await this.repo.findById(id);
    
    if (!result) {
      throw new BusinessLogicError('NOT_FOUND', `[FeatureName] ${id} not found`);
    }
    
    return result;
  }

  // Helper methods
  private validateInput(input: [FeatureName]CreateInput): void {
    if (!input.[field]) {
      throw new BusinessLogicError('INVALID_INPUT', '[Field] is required');
    }
  }

  private async processBusinessLogic(input: [FeatureName]CreateInput): Promise<[FeatureName]CreateInput> {
    // Complex business logic here
    return input;
  }

  private async postProcess(result: [FeatureName]): Promise<void> {
    // Emit events, update cache, etc.
  }
}
```

**Dependencies**: Repository layer

**Test Plan**:
- [ ] Happy path works end-to-end
- [ ] Validation errors thrown correctly
- [ ] Edge cases handled (null, empty, invalid)
- [ ] Business logic correct
- [ ] Error messages are clear

---

### Phase 2 Checklist
- [ ] Repository layer implemented
- [ ] Service layer implemented
- [ ] Business logic validated with product/business
- [ ] Unit tests written (>85% coverage)
- [ ] Integration tests written
- [ ] Error handling comprehensive
- [ ] Logging added (no PHI!)
- [ ] Code review completed

**Estimated Time**: 3 days  
**Actual Time**: [Fill after completion]

---

## Phase 3: API Layer

### Objective
Expose HTTP endpoints for the feature.

### Files to Create/Modify

#### 1. Controller
**File**: `src/api/controllers/[feature].controller.ts`

**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Changes**:
```typescript
// src/api/controllers/[feature].controller.ts

import { Request, Response, NextFunction } from 'express';
import { [FeatureName]Service } from '../../services/[feature].service';
import { validate } from '../../middleware/validation';
import { [FeatureName]CreateSchema } from './[feature].schemas';

export class [FeatureName]Controller {
  constructor(private service: [FeatureName]Service) {}

  /**
   * GET /api/v1/[feature]/:id
   * Get [feature] by ID
   */
  async getById(req: Request, res: Response, next: NextFunction): Promise<void> {
    try {
      const { id } = req.params;
      const result = await this.service.get[FeatureName]ById(id);
      
      res.status(200).json({
        data: result,
        metadata: {
          requestId: req.id,
          timestamp: new Date().toISOString()
        }
      });
    } catch (error) {
      next(error);
    }
  }

  /**
   * POST /api/v1/[feature]
   * Create new [feature]
   */
  async create(req: Request, res: Response, next: NextFunction): Promise<void> {
    try {
      const input = validate([FeatureName]CreateSchema, req.body);
      const result = await this.service.create[FeatureName](input);
      
      res.status(201).json({
        data: result,
        metadata: {
          requestId: req.id,
          timestamp: new Date().toISOString()
        }
      });
    } catch (error) {
      next(error);
    }
  }
}
```

**Dependencies**: Service layer

**Test Plan**:
- [ ] All endpoints respond correctly
- [ ] Input validation works
- [ ] Error responses formatted correctly
- [ ] Status codes correct (200, 201, 400, 404, 500)
- [ ] Response format consistent with API standards

---

#### 2. Routes
**File**: `src/api/routes/[feature].routes.ts`

**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Changes**:
```typescript
// src/api/routes/[feature].routes.ts

import { Router } from 'express';
import { [FeatureName]Controller } from '../controllers/[feature].controller';
import { authenticate } from '../../middleware/auth';
import { rateLimit } from '../../middleware/rateLimit';

export function create[FeatureName]Routes(controller: [FeatureName]Controller): Router {
  const router = Router();

  // Apply middleware
  router.use(authenticate);
  router.use(rateLimit({ max: 100, windowMs: 60000 })); // 100 req/min

  // Define routes
  router.get('/:id', controller.getById.bind(controller));
  router.post('/', controller.create.bind(controller));
  router.patch('/:id', controller.update.bind(controller));
  router.delete('/:id', controller.delete.bind(controller));

  return router;
}
```

**Dependencies**: Controller

**Test Plan**:
- [ ] Routes registered correctly
- [ ] Middleware applied in correct order
- [ ] Authentication required
- [ ] Rate limiting works

---

#### 3. Validation Schemas
**File**: `src/api/controllers/[feature].schemas.ts`

**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Changes**:
```typescript
// src/api/controllers/[feature].schemas.ts

import { z } from 'zod';

export const [FeatureName]CreateSchema = z.object({
  [field1]: z.string().min(1).max(255),
  [field2]: z.number().int().positive().optional(),
  [field3]: z.enum(['option1', 'option2', 'option3'])
});

export const [FeatureName]UpdateSchema = [FeatureName]CreateSchema.partial();

export const [FeatureName]QuerySchema = z.object({
  limit: z.number().int().min(1).max(100).default(10),
  offset: z.number().int().min(0).default(0),
  sortBy: z.enum(['createdAt', 'updatedAt', 'name']).default('createdAt')
});
```

**Dependencies**: None

**Test Plan**:
- [ ] Valid inputs pass validation
- [ ] Invalid inputs rejected with clear error messages
- [ ] Edge cases covered (empty, null, wrong type)

---

### Phase 3 Checklist
- [ ] Controller implemented
- [ ] Routes configured
- [ ] Validation schemas created
- [ ] Middleware applied correctly
- [ ] API tests written (e.g., Supertest)
- [ ] API documentation updated (OpenAPI/Swagger)
- [ ] Postman collection updated
- [ ] Code review completed

**Estimated Time**: 2 days  
**Actual Time**: [Fill after completion]

---

## Phase 4: Testing

### Objective
Comprehensive test coverage and quality assurance.

### Test Files to Create

#### 1. Unit Tests
**Files**:
- `tests/unit/services/[feature].service.test.ts`
- `tests/unit/repositories/[feature].repository.test.ts`

**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Test Cases**:
```typescript
// tests/unit/services/[feature].service.test.ts

describe('[FeatureName]Service', () => {
  let service: [FeatureName]Service;
  let mockRepo: jest.Mocked<[FeatureName]Repository>;

  beforeEach(() => {
    mockRepo = {
      create: jest.fn(),
      findById: jest.fn(),
      update: jest.fn(),
      delete: jest.fn()
    } as any;
    
    service = new [FeatureName]Service(mockRepo);
  });

  describe('create[FeatureName]', () => {
    it('should create [feature] successfully', async () => {
      const input = { [field]: 'value' };
      const expected = { id: '123', ...input };
      
      mockRepo.create.mockResolvedValue(expected);
      
      const result = await service.create[FeatureName](input);
      
      expect(result).toEqual(expected);
      expect(mockRepo.create).toHaveBeenCalledWith(input);
    });

    it('should throw error for invalid input', async () => {
      const input = { [field]: '' }; // Invalid
      
      await expect(service.create[FeatureName](input))
        .rejects
        .toThrow('INVALID_INPUT');
    });

    it('should handle repository errors', async () => {
      mockRepo.create.mockRejectedValue(new Error('DB error'));
      
      await expect(service.create[FeatureName](validInput))
        .rejects
        .toThrow('DB error');
    });
  });

  // More test suites...
});
```

**Coverage Target**: >85%

---

#### 2. Integration Tests
**File**: `tests/integration/[feature].api.test.ts`

**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Test Cases**:
```typescript
// tests/integration/[feature].api.test.ts

import request from 'supertest';
import { app } from '../../src/app';
import { setupTestDatabase, cleanupTestDatabase } from '../helpers/database';

describe('[Feature] API Integration Tests', () => {
  beforeAll(async () => {
    await setupTestDatabase();
  });

  afterAll(async () => {
    await cleanupTestDatabase();
  });

  describe('POST /api/v1/[feature]', () => {
    it('should create [feature] successfully', async () => {
      const response = await request(app)
        .post('/api/v1/[feature]')
        .set('Authorization', `Bearer ${validToken}`)
        .send({ [field]: 'value' })
        .expect(201);
      
      expect(response.body.data).toHaveProperty('id');
      expect(response.body.data.[field]).toBe('value');
    });

    it('should return 400 for invalid input', async () => {
      const response = await request(app)
        .post('/api/v1/[feature]')
        .set('Authorization', `Bearer ${validToken}`)
        .send({ [field]: '' }) // Invalid
        .expect(400);
      
      expect(response.body.error).toHaveProperty('code', 'INVALID_INPUT');
    });

    it('should return 401 without authentication', async () => {
      await request(app)
        .post('/api/v1/[feature]')
        .send({ [field]: 'value' })
        .expect(401);
    });
  });

  // More test suites...
});
```

---

#### 3. Load Tests
**File**: `tests/load/[feature].loadtest.js` (using k6)

**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Test Scenario**:
```javascript
// tests/load/[feature].loadtest.js

import http from 'k6/http';
import { check, sleep } from 'k6';

export let options = {
  stages: [
    { duration: '2m', target: 100 },  // Ramp up to 100 users
    { duration: '5m', target: 100 },  // Stay at 100 users
    { duration: '2m', target: 0 },    // Ramp down
  ],
  thresholds: {
    http_req_duration: ['p(95)<200'], // 95% of requests must complete below 200ms
    http_req_failed: ['rate<0.01'],   // Error rate must be below 1%
  },
};

export default function () {
  const url = 'http://localhost:3000/api/v1/[feature]';
  const payload = JSON.stringify({
    [field]: 'test value'
  });

  const params = {
    headers: {
      'Content-Type': 'application/json',
      'Authorization': `Bearer ${__ENV.AUTH_TOKEN}`
    },
  };

  const response = http.post(url, payload, params);

  check(response, {
    'status is 201': (r) => r.status === 201,
    'response time < 200ms': (r) => r.timings.duration < 200,
  });

  sleep(1);
}
```

**Success Criteria**:
- [ ] p95 latency < 200ms
- [ ] Error rate < 1%
- [ ] Handles 100 concurrent users

---

### Phase 4 Checklist
- [ ] Unit tests written (>85% coverage)
- [ ] Integration tests written
- [ ] Load tests written and passing
- [ ] Test data factories created
- [ ] Test database setup/teardown working
- [ ] All tests passing in CI/CD
- [ ] Code coverage report generated
- [ ] Performance benchmarks documented

**Estimated Time**: 2 days  
**Actual Time**: [Fill after completion]

---

## Phase 5: Deployment & Documentation

### Objective
Deploy to production and finalize documentation.

### Deployment Tasks

#### 1. Environment Configuration
**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

- [ ] Add environment variables to `.env.example`
- [ ] Update staging environment config
- [ ] Update production environment config
- [ ] Document all new env vars in README

**Environment Variables**:
```bash
# .env.example
FEATURE_[NAME]_ENABLED=true
FEATURE_[NAME]_CACHE_TTL=3600
FEATURE_[NAME]_MAX_ITEMS=100
```

---

#### 2. Database Migration (Production)
**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Steps**:
1. [ ] Backup production database
2. [ ] Run migration in staging (validate)
3. [ ] Schedule maintenance window (if needed)
4. [ ] Run migration in production
5. [ ] Verify migration success
6. [ ] Monitor for errors

**Rollback Plan**:
```sql
-- rollback.sql
DROP TABLE IF EXISTS [table_name];
-- Restore from backup if needed
```

---

#### 3. Feature Flag Setup
**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Flag Configuration**:
```yaml
# feature-flags.yaml
feature_[name]:
  enabled: false
  rollout_percentage: 0
  allowed_users: []
  description: "[Feature description]"
```

**Rollout Plan**:
- Day 1: Enable for internal users (10 users)
- Day 3: Enable for 1% of users
- Day 5: Enable for 10% of users
- Day 7: Enable for 50% of users
- Day 10: Enable for 100% of users

---

#### 4. Documentation Updates
**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

- [ ] Update README.md with feature overview
- [ ] Update API documentation (OpenAPI spec)
- [ ] Create runbook for operations team
- [ ] Update architecture diagrams
- [ ] Add troubleshooting guide
- [ ] Create changelog entry

---

#### 5. Monitoring & Alerts
**Status**: ⏳ Not Started | 🟡 In Progress | ✅ Complete

**Metrics to Monitor**:
- API latency (p50, p95, p99)
- Error rate
- Request volume
- Cache hit rate
- Database query time

**Alerts to Create**:
```yaml
# alerts.yaml
- alert: [Feature]HighLatency
  condition: p95_latency > 300ms for 5 minutes
  severity: warning
  
- alert: [Feature]HighErrorRate
  condition: error_rate > 1% for 5 minutes
  severity: critical
  
- alert: [Feature]LowCacheHitRate
  condition: cache_hit_rate < 70% for 10 minutes
  severity: info
```

---

### Phase 5 Checklist
- [ ] Environment variables configured
- [ ] Database migration completed
- [ ] Feature flag configured
- [ ] Deployment to staging successful
- [ ] Deployment to production successful
- [ ] Monitoring dashboard created
- [ ] Alerts configured
- [ ] Documentation updated
- [ ] Runbook created
- [ ] Team trained on new feature
- [ ] Stakeholders notified

**Estimated Time**: 1 day  
**Actual Time**: [Fill after completion]

---

## 🛡️ Risk Management

### Identified Risks

| Risk | Likelihood | Impact | Mitigation | Owner |
|------|------------|--------|------------|-------|
| Database migration fails | Low | Critical | Test in staging first; have rollback script | [Name] |
| Performance degradation | Medium | High | Load test before launch; monitor closely | [Name] |
| Feature breaks existing functionality | Low | Critical | Comprehensive integration tests; staged rollout | [Name] |
| High error rate post-launch | Medium | High | Feature flag for quick disable; monitoring alerts | [Name] |

---

## 📊 Success Metrics

### Technical Metrics
| Metric | Target | How to Measure |
|--------|--------|----------------|
| Code Coverage | >85% | Jest coverage report |
| API Latency (p95) | <200ms | APM dashboard |
| Error Rate | <0.5% | Error tracking |
| Uptime | >99.9% | Uptime monitoring |

### Business Metrics
| Metric | Baseline | Target | Measurement |
|--------|----------|--------|-------------|
| [Business Metric 1] | [Value] | [Value] | [How] |
| [Business Metric 2] | [Value] | [Value] | [How] |

---

## 🔄 Dependencies & Blockers

### Dependencies
| Dependency | Type | Status | Notes |
|------------|------|--------|-------|
| [Dependency 1] | Technical | ✅ Resolved | [Details] |
| [Dependency 2] | Business | 🟡 In Progress | [Details] |
| [Dependency 3] | External | ⏳ Blocked | [Details] |

### Blockers
| Blocker | Impact | Status | Resolution Plan |
|---------|--------|--------|----------------|
| [Blocker 1] | High | 🔴 Unresolved | [Plan] |

---

## 📝 Notes & Decisions

### Key Decisions Made
1. **[Decision 1]**: [Description] - Rationale: [Why]
2. **[Decision 2]**: [Description] - Rationale: [Why]

### Open Questions
- [ ] [Question 1]
- [ ] [Question 2]

### Lessons Learned (Post-Implementation)
- [Lesson 1]
- [Lesson 2]

---

## 📚 References

- **Tech Spec**: [Link]
- **ADR**: [Link]
- **Design Doc**: [Link]
- **API Docs**: [Link]
- **JIRA Epic**: [Link]

---

*This implementation plan is a living document. Update it as work progresses.*

