# Cursor AI Project Rules

> Configuration file to provide context and coding standards to Cursor AI  
> Place this file at `.cursor/project_rules.md` in your repository

---

## 📋 Project Overview

### Project Name
[Your Project Name]

### Description
[2-3 sentence description of what this project does]

### Tech Stack
- **Backend**: [e.g., Node.js 18, TypeScript 5.x, Express 4.x]
- **Frontend**: [e.g., React 18, Next.js 14, TailwindCSS]
- **Database**: [e.g., PostgreSQL 15, Prisma ORM]
- **Cache**: [e.g., Redis 7.x]
- **Testing**: [e.g., Jest 29, Supertest, React Testing Library]
- **Infrastructure**: [e.g., GCP, Kubernetes, Docker]
- **CI/CD**: [e.g., GitHub Actions, CircleCI]

### Key Libraries
- [Library 1]: [Version] - [Purpose]
- [Library 2]: [Version] - [Purpose]

---

## 🎯 Business Context

### Domain
[e.g., Healthcare, E-commerce, Fintech, SaaS]

### Key Business Rules
1. **[Rule 1]**: [e.g., All user data must be HIPAA compliant]
2. **[Rule 2]**: [e.g., Prices must always use Decimal type, never floats]
3. **[Rule 3]**: [e.g., All timestamps must be in UTC]

### Critical User Flows
1. [User Flow 1]: [e.g., User Registration → Email Verification → Onboarding]
2. [User Flow 2]: [e.g., Add to Cart → Checkout → Payment → Fulfillment]

### Performance Requirements
- API response time: p95 < [200ms]
- Page load time: < [2 seconds]
- Database query time: p99 < [100ms]
- Uptime SLA: [99.9%]

---

## 🏗️ Architecture Patterns

### Overall Architecture
[e.g., Microservices, Monolith, Serverless, Event-Driven]

### Design Patterns in Use
1. **Repository Pattern**: All database access goes through repository classes
2. **Service Layer**: Business logic lives in service classes (not controllers)
3. **Dependency Injection**: Use constructor injection for all dependencies
4. **Factory Pattern**: Use factories for complex object creation
5. **Middleware Pattern**: Use Express middleware for cross-cutting concerns

### Code Organization
```
src/
├── api/              # HTTP layer (controllers, routes, middleware)
│   ├── controllers/  # HTTP request handling (thin layer)
│   ├── routes/       # Route definitions
│   └── middleware/   # Express middleware
├── services/         # Business logic (thick layer)
├── repositories/     # Data access layer
├── models/           # Data models / entities
├── db/               # Database utilities, migrations
├── utils/            # Shared utilities
├── config/           # Configuration files
├── types/            # TypeScript type definitions
└── tests/            # Test files (mirrors src/ structure)
```

### Component Responsibilities

#### Controllers (`src/api/controllers/`)
- **DO**: Handle HTTP concerns (request parsing, response formatting, status codes)
- **DON'T**: Contain business logic, directly access database

```typescript
// ✅ Good: Thin controller
async createUser(req: Request, res: Response) {
  const input = req.body;
  const user = await this.userService.createUser(input);
  res.status(201).json({ data: user });
}

// ❌ Bad: Business logic in controller
async createUser(req: Request, res: Response) {
  const input = req.body;
  // Validation, database access, business rules - DON'T DO THIS
  const user = await db.users.create(input);
  await sendEmail(user.email);
  res.json(user);
}
```

#### Services (`src/services/`)
- **DO**: Contain all business logic, orchestrate operations, validate business rules
- **DON'T**: Handle HTTP concerns (status codes, request/response)

```typescript
// ✅ Good: Business logic in service
async createUser(input: CreateUserInput): Promise<User> {
  this.validateBusinessRules(input);
  const user = await this.userRepo.create(input);
  await this.emailService.sendWelcome(user);
  await this.analyticsService.track('user_created', user.id);
  return user;
}
```

#### Repositories (`src/repositories/`)
- **DO**: Handle all database operations, query construction
- **DON'T**: Contain business logic

---

## 📏 Coding Standards

### Language: TypeScript

#### Strict Mode
- **Always use TypeScript strict mode** (`"strict": true` in tsconfig.json)
- **No `any` type** - Use `unknown` if type is truly unknown
- **Explicit return types** on all functions (except simple arrow functions)

```typescript
// ✅ Good
function calculateTotal(items: Item[]): number {
  return items.reduce((sum, item) => sum + item.price, 0);
}

// ❌ Bad
function calculateTotal(items: any) {
  return items.reduce((sum, item) => sum + item.price, 0);
}
```

#### Naming Conventions
- **Variables/Functions**: camelCase - `getUserById`, `userProfile`
- **Classes/Interfaces/Types**: PascalCase - `UserService`, `CreateUserInput`
- **Constants**: UPPER_SNAKE_CASE - `MAX_RETRY_ATTEMPTS`, `API_BASE_URL`
- **Private members**: Prefix with underscore - `_internalCache`
- **Files**: kebab-case - `user-service.ts`, `create-user.dto.ts`

#### Function Style
- **Prefer `async/await`** over raw promises
- **Use arrow functions** for callbacks and short functions
- **Use named functions** for exported functions and methods
- **Maximum function length**: 50 lines (refactor if longer)

```typescript
// ✅ Good: async/await
async function fetchUser(id: string): Promise<User> {
  const user = await userRepo.findById(id);
  if (!user) throw new NotFoundError('User not found');
  return user;
}

// ❌ Bad: promise chains
function fetchUser(id: string): Promise<User> {
  return userRepo.findById(id).then(user => {
    if (!user) throw new NotFoundError('User not found');
    return user;
  });
}
```

#### Error Handling
- **Always use custom error classes** (never throw strings)
- **Catch errors at boundaries** (controllers, middleware)
- **Log errors with context** (include request ID, user ID)

```typescript
// ✅ Good: Custom error classes
class BusinessLogicError extends Error {
  constructor(
    public code: string,
    message: string,
    public details?: any
  ) {
    super(message);
    this.name = 'BusinessLogicError';
  }
}

// Usage
throw new BusinessLogicError('INVALID_EMAIL', 'Email format is invalid', { email });
```

---

### Code Style

#### Follow Airbnb Style Guide
We follow the [Airbnb JavaScript Style Guide](https://github.com/airbnb/javascript) with TypeScript extensions.

#### ESLint & Prettier
- **ESLint**: Enforce code quality rules
- **Prettier**: Enforce code formatting
- **Run before commit**: Pre-commit hooks run linting/formatting

```bash
# Format code
npm run format

# Lint code
npm run lint

# Fix auto-fixable issues
npm run lint:fix
```

#### Imports
- **Order**: External libraries → Internal modules → Relative imports
- **Group by type**: Types separate from values
- **Use absolute imports** for src/ (configured in tsconfig)

```typescript
// ✅ Good
import { Request, Response } from 'express';
import { UserService } from '@/services/user.service';
import { CreateUserInput } from '@/types/user.types';
import { logger } from '../utils/logger';

// ❌ Bad: Mixed, unordered
import { logger } from '../utils/logger';
import { Request, Response } from 'express';
import { CreateUserInput } from '@/types/user.types';
```

---

## 🔒 Security Requirements

### Critical Rules

1. **NEVER log sensitive data**
   - ❌ Don't log: passwords, tokens, API keys, PHI, PII, credit cards
   - ✅ Log: request IDs, user IDs (hashed if sensitive), event types

```typescript
// ✅ Good
logger.info('User login attempt', { userId: hashUserId(user.id), ip: req.ip });

// ❌ Bad
logger.info('User login', { email: user.email, password: user.password });
```

2. **Always validate and sanitize inputs**
   - Use Zod or Joi for schema validation
   - Validate at API boundary (controller or middleware)
   - Never trust client input

```typescript
// ✅ Good
const CreateUserSchema = z.object({
  email: z.string().email().max(255),
  age: z.number().int().min(18).max(120)
});

const validated = CreateUserSchema.parse(req.body);
```

3. **Use parameterized queries** (prevent SQL injection)
   - Always use ORM/query builder parameter binding
   - Never concatenate user input into SQL

```typescript
// ✅ Good
await db.query('SELECT * FROM users WHERE email = $1', [email]);

// ❌ Bad: SQL injection risk
await db.query(`SELECT * FROM users WHERE email = '${email}'`);
```

4. **Implement authentication & authorization**
   - Every endpoint requires authentication (unless explicitly public)
   - Check permissions before operations

```typescript
// ✅ Good
router.get('/admin/users', authenticate, requireRole('admin'), controller.listUsers);

// ❌ Bad: No auth
router.get('/admin/users', controller.listUsers);
```

5. **Rate limiting**
   - Apply rate limits to all public endpoints
   - Stricter limits on sensitive operations (login, password reset)

---

## 🗄️ Database Guidelines

### ORM: Prisma

#### Schema Design
- Use UUID for primary keys (not auto-increment integers)
- Always include `createdAt` and `updatedAt` timestamps
- Use `@db.Text` for long text fields
- Use `Decimal` type for money (never Float)

```prisma
model User {
  id        String   @id @default(uuid())
  email     String   @unique
  name      String
  balance   Decimal  @db.Decimal(10, 2)
  createdAt DateTime @default(now())
  updatedAt DateTime @updatedAt
}
```

#### Queries
- **Always paginate** list queries (default limit: 20, max: 100)
- **Use indexes** for frequently queried fields
- **Avoid N+1 queries** - use `include` or `select` with relations

```typescript
// ✅ Good: Efficient query with pagination
const users = await prisma.user.findMany({
  where: { isActive: true },
  include: { posts: true },  // Avoid N+1
  skip: offset,
  take: limit
});

// ❌ Bad: No pagination, N+1 problem
const users = await prisma.user.findMany();
for (const user of users) {
  const posts = await prisma.post.findMany({ where: { userId: user.id } });
}
```

#### Migrations
- Never modify existing migrations (create new ones)
- Always test migrations on staging before production
- Include both up and down migrations
- Add descriptive migration names

---

## 🧪 Testing Standards

### Test Coverage Requirements
- **Overall coverage**: >80%
- **Critical paths**: 100% (auth, payments, core business logic)
- **Services**: >85%
- **Controllers**: >75%
- **Utils**: >90%

### Test Structure

#### Unit Tests
- Test individual functions/methods in isolation
- Mock all external dependencies
- Fast execution (<1ms per test)

```typescript
describe('UserService', () => {
  describe('createUser', () => {
    it('should create user successfully', async () => {
      // Arrange
      const input = { email: 'test@example.com', name: 'Test' };
      mockRepo.create.mockResolvedValue({ id: '123', ...input });
      
      // Act
      const result = await service.createUser(input);
      
      // Assert
      expect(result).toEqual({ id: '123', ...input });
      expect(mockRepo.create).toHaveBeenCalledWith(input);
    });
  });
});
```

#### Integration Tests
- Test full request/response cycle
- Use test database (isolated, cleaned between tests)
- Test actual database queries (no mocks)

```typescript
describe('POST /api/v1/users', () => {
  it('should create user', async () => {
    const response = await request(app)
      .post('/api/v1/users')
      .send({ email: 'test@example.com', name: 'Test' })
      .expect(201);
    
    expect(response.body.data).toHaveProperty('id');
    
    // Verify in database
    const user = await prisma.user.findUnique({ 
      where: { email: 'test@example.com' } 
    });
    expect(user).toBeDefined();
  });
});
```

### Test Data
- **Use factories** for test data (don't hardcode)
- **Clean up after each test** (database, cache, mocks)
- **Avoid sharing state** between tests

```typescript
// tests/factories/user.factory.ts
export function createUserFactory(overrides = {}) {
  return {
    email: `test-${Date.now()}@example.com`,
    name: 'Test User',
    age: 25,
    ...overrides
  };
}
```

---

## 📝 Documentation Requirements

### Code Comments
- **Use JSDoc** for all exported functions, classes, interfaces
- **Comment "why"** not "what" (code should be self-explanatory)
- **Update comments** when code changes

```typescript
/**
 * Creates a new user account and sends welcome email
 * 
 * @param input - User creation data
 * @returns Promise<User> - Created user object
 * @throws {BusinessLogicError} If email already exists
 * @throws {ValidationError} If input is invalid
 * 
 * @example
 * ```typescript
 * const user = await createUser({
 *   email: 'john@example.com',
 *   name: 'John Doe'
 * });
 * ```
 */
async createUser(input: CreateUserInput): Promise<User> {
  // Implementation
}
```

### README Updates
- Update README when adding new features
- Include setup instructions for new dependencies
- Document environment variables

### API Documentation
- Use OpenAPI (Swagger) for API docs
- Keep docs in sync with code (use code-gen if possible)
- Include examples for all endpoints

---

## 🚫 What NOT to Do

### Absolute Don'ts
- ❌ **Never commit secrets** (API keys, passwords, tokens)
- ❌ **Never use `var`** (use `const` or `let`)
- ❌ **Never use `==`** (use `===`)
- ❌ **Never mutate function parameters**
- ❌ **Never catch errors without logging** them
- ❌ **Never skip tests** to make deadlines
- ❌ **Never deploy without code review**
- ❌ **Never log PHI/PII** in production

### Code Smells to Avoid
- ⚠️ Functions longer than 50 lines → refactor
- ⚠️ Classes longer than 300 lines → split
- ⚠️ Deeply nested code (>3 levels) → refactor
- ⚠️ Duplicate code → extract to function
- ⚠️ Magic numbers → use named constants
- ⚠️ Complex boolean conditions → extract to function

```typescript
// ❌ Bad: Magic number, complex condition
if (user.age >= 18 && user.country === 'US' && user.verified) {
  // ...
}

// ✅ Good: Named constant, extracted function
const MINIMUM_AGE = 18;

function isEligibleUser(user: User): boolean {
  return user.age >= MINIMUM_AGE 
    && user.country === 'US' 
    && user.verified;
}

if (isEligibleUser(user)) {
  // ...
}
```

---

## 🔧 Development Workflow

### Git Workflow
- **Branch naming**: `feature/[ticket]-description`, `fix/[ticket]-description`
- **Commit messages**: Follow [Conventional Commits](https://www.conventionalcommits.org/)
  - `feat:` - New feature
  - `fix:` - Bug fix
  - `refactor:` - Code refactoring
  - `test:` - Test updates
  - `docs:` - Documentation
  - `chore:` - Maintenance

```bash
# ✅ Good commit messages
git commit -m "feat: add user recommendation endpoint"
git commit -m "fix: resolve race condition in payment processing"
git commit -m "refactor: extract validation logic to middleware"

# ❌ Bad commit messages
git commit -m "update stuff"
git commit -m "fix bug"
```

### Pull Request Process
1. Create feature branch from `main`
2. Implement feature + tests
3. Run linter and tests locally
4. Push and create PR with description
5. Request review from at least 2 team members
6. Address review comments
7. Squash and merge after approval

### PR Description Template
```markdown
## What
[What does this PR do?]

## Why
[Why is this change needed?]

## How
[How did you implement it?]

## Testing
- [ ] Unit tests added/updated
- [ ] Integration tests added/updated
- [ ] Manual testing completed

## Checklist
- [ ] Code follows style guide
- [ ] Tests pass locally
- [ ] No linter errors
- [ ] Documentation updated
- [ ] No secrets in code
```

---

## 🎯 Performance Guidelines

### API Performance
- Target: p95 < 200ms for API endpoints
- Use caching for expensive operations (Redis)
- Implement database connection pooling
- Use CDN for static assets

### Database Performance
- Add indexes for frequently queried fields
- Avoid `SELECT *` - specify needed columns
- Use database explain to optimize slow queries
- Implement query result caching where appropriate

### Caching Strategy
```typescript
// Cache expensive operations
async function getRecommendations(userId: string): Promise<Recommendation[]> {
  const cacheKey = `recommendations:${userId}`;
  
  // Check cache first
  const cached = await cache.get(cacheKey);
  if (cached) return JSON.parse(cached);
  
  // Generate if not cached
  const recommendations = await generateRecommendations(userId);
  
  // Cache for 1 hour
  await cache.set(cacheKey, JSON.stringify(recommendations), 3600);
  
  return recommendations;
}
```

---

## 🔄 CI/CD Guidelines

### Pre-Merge Checks (CI)
- [ ] All tests pass
- [ ] Linter passes
- [ ] Code coverage meets threshold (>80%)
- [ ] Build succeeds
- [ ] Security scan passes (Snyk, Dependabot)

### Deployment
- **Staging**: Auto-deploy on merge to `main`
- **Production**: Manual approval required
- **Feature flags**: Use for gradual rollouts
- **Rollback**: One-click rollback available

---

## 🛠️ Tools & Commands

### Common Commands
```bash
# Development
npm run dev                 # Start dev server
npm run build              # Build for production
npm run start              # Start production server

# Testing
npm test                   # Run all tests
npm run test:watch         # Run tests in watch mode
npm run test:coverage      # Generate coverage report
npm run test:integration   # Run integration tests only

# Code Quality
npm run lint               # Run ESLint
npm run lint:fix           # Auto-fix linting issues
npm run format             # Run Prettier
npm run type-check         # TypeScript type checking

# Database
npm run db:migrate         # Run database migrations
npm run db:seed            # Seed database
npm run db:reset           # Reset database
npm run db:studio          # Open Prisma Studio
```

---

## 📚 Resources

### Documentation
- [Project Wiki](link)
- [API Documentation](link)
- [Architecture Diagrams](link)
- [Onboarding Guide](link)

### External Resources
- [TypeScript Docs](https://www.typescriptlang.org/docs/)
- [Prisma Docs](https://www.prisma.io/docs/)
- [Express Best Practices](https://expressjs.com/en/advanced/best-practice-performance.html)

---

## 🤝 When Using Cursor AI

### Prompt Best Practices
- **Be specific**: "Add authentication middleware to user routes" vs "Add auth"
- **Provide context**: "Using JWT strategy defined in auth.middleware.ts"
- **Reference standards**: "Following our repository pattern in src/repositories/"

### Review AI-Generated Code
Always review AI-generated code for:
- [ ] Follows project coding standards
- [ ] No security vulnerabilities
- [ ] No hardcoded secrets
- [ ] Includes tests
- [ ] Has proper error handling
- [ ] Follows architecture patterns
- [ ] No PHI/PII logging

---

*This is a living document. Update as the project evolves and new standards are adopted.*

