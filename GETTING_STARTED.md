# Getting Started with Claude + Cursor Workflow

Welcome! This guide will help you get started with the AI-native development workflow using Claude and Cursor.

---

## 📚 Documentation Overview

This repository contains a comprehensive guide for using Claude and Cursor together in a modern development workflow:

| Document | Purpose | When to Use |
|----------|---------|-------------|
| **[README.md](./README.md)** | Executive overview and comparison | Understand the strategic value and differences |
| **[CLAUDE_CURSOR_WORKFLOW_GUIDE.md](./CLAUDE_CURSOR_WORKFLOW_GUIDE.md)** | Detailed step-by-step workflow guide | Daily development work - your main reference |
| **[templates/](./templates/)** | Ready-to-use templates | Starting new features or projects |

---

## 🚀 Quick Start (5 Minutes)

### Step 1: Set Up Cursor

1. **Install Cursor** (if not already): [Download Cursor](https://cursor.sh/)

2. **Create `.cursor/project_rules.md` in your project**:
   ```bash
   mkdir -p .cursor
   cp templates/cursor_project_rules.md .cursor/project_rules.md
   ```

3. **Customize** the project rules file with your:
   - Tech stack
   - Coding standards
   - Architecture patterns
   - Security requirements

### Step 2: Set Up Claude

1. **Sign up for Claude** (if not already): [Claude.ai](https://claude.ai/)

2. **Create a Project** in Claude:
   - Name it: `[Your Company/Project Name] - Engineering`
   - Upload your org context:
     - Architecture diagrams
     - API documentation
     - Database schema
     - Coding standards

3. **Add Custom Instructions** to your Claude Project:
   ```
   You are a senior software architect and engineer working on [Project Name].
   
   Our tech stack: [List your stack]
   Our coding standards: Follow the guidelines in .cursor/project_rules.md
   
   When asked to design features:
   1. Analyze business requirements
   2. Propose architecture with diagrams
   3. Identify risks and tradeoffs
   4. Provide implementation plan
   
   Always consider: scalability, security, performance, and maintainability.
   ```

### Step 3: Try Your First Feature

Follow the [example workflow](#example-workflow-adding-a-new-feature) below!

---

## 📋 Template Files

### 1. Tech Spec Template
**File**: `templates/tech_spec_template.md`

**Use when**: Starting a new feature or major refactor

**How to use**:
```bash
# Copy template
cp templates/tech_spec_template.md docs/specs/my-feature.md

# Edit in your editor
# Then send to Claude with prompt:
# "Fill out this tech spec template for [feature description]"
```

**What it includes**:
- Executive summary
- Architecture design (with Mermaid diagrams)
- API design
- Data schema changes
- Risk assessment
- Success metrics
- Evaluation plan

---

### 2. ADR Template
**File**: `templates/adr_template.md`

**Use when**: Making important architectural decisions

**How to use**:
```bash
# Copy template
mkdir -p docs/adr
cp templates/adr_template.md docs/adr/001-my-decision.md

# Send to Claude with prompt:
# "Help me fill out this ADR for the decision to [decision description]"
```

**What it includes**:
- Context and problem statement
- Decision rationale
- Consequences (pros/cons/risks)
- Alternatives considered
- Comparison matrix
- Implementation plan

---

### 3. Implementation Plan Template
**File**: `templates/implementation_plan_template.md`

**Use when**: Ready to start coding a feature

**How to use**:
```bash
# Copy template
cp templates/implementation_plan_template.md docs/implementation/my-feature-plan.md

# Send to Claude with:
# - Your tech spec
# - Your codebase context
# And prompt: "Create a detailed implementation plan for this feature"
```

**What it includes**:
- Phase-by-phase breakdown
- Files to create/modify
- Specific code changes
- Test plan
- Deployment checklist

---

### 4. Cursor Project Rules
**File**: `templates/cursor_project_rules.md`

**Use when**: Setting up a new project or onboarding

**How to use**:
```bash
# Copy to .cursor directory
mkdir -p .cursor
cp templates/cursor_project_rules.md .cursor/project_rules.md

# Customize for your project:
# - Tech stack
# - Coding standards
# - Architecture patterns
# - Security requirements
```

**What it includes**:
- Project overview
- Coding standards
- Architecture patterns
- Security requirements
- Testing standards
- Performance guidelines

---

## 🔄 Example Workflow: Adding a New Feature

Let's walk through adding a "User Recommendations" feature end-to-end.

### Phase 1: Problem Framing with Claude (30-60 min)

1. **Gather context** and open Claude:
   ```
   I need to design a personalized recommendations feature.
   
   **Context**:
   - Current system: [attach architecture diagram]
   - Goal: Increase conversion rate by 15%
   - Users: 50K daily active
   - Constraint: <200ms latency, HIPAA compliant
   
   **Task**: Create a tech spec using our template
   ```

2. **Claude generates**:
   - Tech spec with architecture
   - Mermaid diagrams
   - Risk assessment
   - API design
   - Database schema

3. **Review and refine**:
   ```
   This looks good, but can you provide 2 alternative approaches?
   Compare them on: cost, complexity, time-to-market.
   ```

4. **Save output**:
   - Save tech spec to `docs/specs/recommendations.md`
   - Save ADR to `docs/adr/005-recommendations-system.md`

---

### Phase 2: Code Planning with Claude (30 min)

1. **Provide codebase context** to Claude:
   ```
   I'm ready to implement the recommendations feature.
   
   **Codebase**:
   [Paste project structure or attach key files]
   
   **Tech Spec**: [attach recommendations.md]
   
   **Task**: Create a detailed implementation plan with:
   - Files to modify/create
   - Specific code changes (pseudocode)
   - Test strategy
   - Migration scripts
   ```

2. **Claude generates**:
   - File-by-file implementation plan
   - Database migration SQL
   - Test outline
   - Dependency graph

3. **Save output**:
   - Save to `docs/implementation/recommendations-plan.md`

---

### Phase 3: Implementation with Cursor (3-5 hours)

1. **Open Cursor** and load the implementation plan

2. **Start Cursor Chat** (Cmd+L):
   ```
   I have an implementation plan for personalized recommendations.
   
   [Paste the implementation plan from Claude]
   
   Let's execute this step-by-step:
   1. Start with Phase 1 (Data Layer)
   2. Show me each file before making changes
   3. Generate tests for each change
   4. Run tests after each phase
   
   Let's begin with the database migration.
   ```

3. **Cursor generates**:
   - Migration file
   - Data models
   - Repository layer
   - Service layer
   - API controllers
   - Tests

4. **Review and test** as you go:
   ```bash
   # Run tests after each phase
   npm test
   
   # Check coverage
   npm run test:coverage
   ```

5. **Use Cursor for debugging**:
   ```
   The test "should generate recommendations" is failing with:
   [paste error]
   
   Debug and fix this issue.
   ```

---

### Phase 4: Review & Documentation with Claude (30 min)

1. **Generate git diff**:
   ```bash
   git diff main...feature/recommendations > changes.diff
   ```

2. **Send to Claude**:
   ```
   I've completed the recommendations feature implementation.
   
   **Context**:
   - Tech Spec: [attach recommendations.md]
   - Code Changes: [attach changes.diff]
   
   **Task**: Generate a comprehensive PR summary
   ```

3. **Claude generates**:
   - PR title and description
   - Summary of changes
   - Testing checklist
   - Deployment notes
   - Rollback plan

4. **Update documentation**:
   ```
   Update our API documentation with the new endpoints.
   
   [Paste controller code]
   
   Generate OpenAPI (Swagger) spec for these endpoints.
   ```

5. **Create PR** with Claude's summary and merge!

---

## 🎯 Best Practices

### For Claude

✅ **DO**:
- Provide comprehensive context (specs, diagrams, constraints)
- Ask for alternatives and comparisons
- Iterate on designs before implementation
- Use for high-level reasoning and documentation
- Request structured outputs (markdown, YAML, Mermaid)

❌ **DON'T**:
- Ask it to execute code (it can't)
- Expect it to know your codebase without context
- Use for simple code completions

---

### For Cursor

✅ **DO**:
- Set up `.cursor/project_rules.md` for context
- Use Agent Mode for multi-file changes
- Run tests frequently
- Review AI-generated code for security
- Provide clear, specific prompts

❌ **DON'T**:
- Expect deep architectural reasoning (use Claude)
- Skip code review
- Deploy AI-generated code without testing

---

## 🛠️ Folder Structure Recommendation

Set up your project with this structure for optimal workflow:

```
your-project/
├── .cursor/
│   └── project_rules.md              # Cursor AI context
│
├── docs/
│   ├── architecture/
│   │   ├── system-overview.md
│   │   ├── data-flow.md
│   │   └── diagrams/
│   │
│   ├── adr/                          # Architecture Decision Records
│   │   ├── 001-monorepo-structure.md
│   │   ├── 002-database-choice.md
│   │   └── template.md
│   │
│   ├── specs/                        # Technical Specifications
│   │   ├── recommendations.md
│   │   └── template.md
│   │
│   ├── implementation/               # Implementation Plans
│   │   ├── recommendations-plan.md
│   │   └── template.md
│   │
│   ├── api/
│   │   └── openapi.yaml             # API Documentation
│   │
│   └── runbooks/
│       ├── deployment.md
│       └── troubleshooting.md
│
├── src/
│   └── [your application code]
│
├── tests/
│   └── [your tests]
│
└── README.md
```

**Set it up**:
```bash
# Create folder structure
mkdir -p .cursor docs/{architecture/diagrams,adr,specs,implementation,api,runbooks}

# Copy templates
cp templates/tech_spec_template.md docs/specs/template.md
cp templates/adr_template.md docs/adr/template.md
cp templates/implementation_plan_template.md docs/implementation/template.md
cp templates/cursor_project_rules.md .cursor/project_rules.md

echo "✅ Folder structure created!"
```

---

## 📊 Tracking Your Progress

### Create a Feature Checklist

For each feature, track progress through the phases:

```markdown
# Feature: Personalized Recommendations

## Phase 1: Problem Framing (Claude)
- [x] Create tech spec
- [x] Design architecture (Mermaid diagram)
- [x] Create ADR
- [x] Risk assessment
- [x] Stakeholder review

## Phase 2: Code Planning (Claude)
- [x] Implementation plan
- [x] File-by-file breakdown
- [x] Database migrations
- [x] Test strategy

## Phase 3: Implementation (Cursor)
- [x] Data layer (models, migrations)
- [x] Service layer (business logic)
- [x] API layer (controllers, routes)
- [x] Tests (unit, integration)
- [x] All tests passing

## Phase 4: Review & Docs (Claude)
- [x] PR summary generated
- [x] API docs updated
- [x] README updated
- [ ] Code review approved
- [ ] Deployed to staging

## Phase 5: Production
- [ ] Deployed to production
- [ ] Monitoring alerts configured
- [ ] Post-launch metrics review
```

---

## 🎓 Learning Path

### Week 1: Foundations
- [ ] Read README.md (understand the why)
- [ ] Read CLAUDE_CURSOR_WORKFLOW_GUIDE.md (understand the how)
- [ ] Set up .cursor/project_rules.md
- [ ] Set up Claude Project
- [ ] Try one small feature end-to-end

### Week 2: Practice
- [ ] Use Claude for tech specs on 2-3 features
- [ ] Use Cursor for implementation
- [ ] Experiment with different prompts
- [ ] Build your own prompt templates

### Week 3: Optimize
- [ ] Refine your .cursor/project_rules.md
- [ ] Add org-specific context to Claude
- [ ] Create custom templates for your domain
- [ ] Measure time savings

### Week 4: Scale
- [ ] Train team members
- [ ] Establish team standards
- [ ] Create shared Claude Project
- [ ] Build evaluation suite

---

## 🤝 Team Adoption

### For Teams

1. **Start with a pilot** (2-3 developers)
2. **Pick one feature** to try the workflow
3. **Gather feedback** and iterate
4. **Create team-specific templates**
5. **Roll out to full team**

### Shared Resources

**Create a shared Claude Project**:
- Upload company architecture docs
- Add coding standards
- Include API contracts
- Share across team

**Shared Cursor Config**:
- Maintain `.cursor/project_rules.md` in repo
- Update as standards evolve
- Document in onboarding

---

## 💡 Tips & Tricks

### Claude Tips

1. **Use Projects**: Store org context once, reuse across conversations
2. **Attach Files**: Upload specs, diagrams, code for better context
3. **Iterative Refinement**: Don't expect perfection on first try
4. **Ask for Alternatives**: "Give me 3 approaches and compare them"

### Cursor Tips

1. **Cmd/Ctrl + K**: Quick inline edit
2. **Cmd/Ctrl + L**: Open chat
3. **Agent Mode**: For complex multi-file tasks
4. **Tab**: Accept AI suggestion
5. **Context**: Reference specific files with @ mention

---

## 🆘 Troubleshooting

### "Claude's output is too generic"
→ Provide more context: specs, diagrams, constraints

### "Cursor is changing the wrong things"
→ Be more specific in prompts; reference exact file paths and line numbers

### "Tests are failing after AI changes"
→ Review the code; AI isn't perfect. Fix and provide feedback for next time

### "Takes too long to provide context"
→ Set up Claude Project and .cursor/project_rules.md once

---

## 📈 Measure Your Impact

Track these metrics to quantify the benefits:

| Metric | Before AI | After AI | Target |
|--------|-----------|----------|--------|
| **Time: Idea → Deployed** | 2 weeks | ? | 1 week |
| **Lines of Code / Day** | 200 | ? | 400+ |
| **Test Coverage** | 65% | ? | 85%+ |
| **Code Review Cycles** | 3 | ? | 2 |
| **Documentation Quality** | Inconsistent | ? | High |
| **Developer Satisfaction** | 3.5/5 | ? | 4.5/5 |

---

## 🎉 You're Ready!

You now have everything you need to start using Claude and Cursor together effectively:

✅ Understanding of when to use each tool  
✅ Templates for all phases of development  
✅ Example workflow to follow  
✅ Best practices and tips  

**Next Step**: Try building your first feature using this workflow!

---

## 📞 Get Help

- **Questions about workflow**: Review [CLAUDE_CURSOR_WORKFLOW_GUIDE.md](./CLAUDE_CURSOR_WORKFLOW_GUIDE.md)
- **Questions about strategy**: Review [README.md](./README.md)
- **Need templates**: Check [templates/](./templates/)

---

*Happy coding with your AI pair programmer and architect! 🚀*

