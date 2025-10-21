# Claude + Cursor Quick Reference Card

> Print this or keep it handy while working!

---

## 🎯 When to Use What?

| **Question** | **Answer** | **Tool** |
|--------------|------------|----------|
| **What should we build?** | Analyze requirements, frame problem | 🧠 **Claude** |
| **How should we build it?** | Architecture, design patterns, tradeoffs | 🧠 **Claude** |
| **What files need to change?** | Implementation planning | 🧠 **Claude** |
| **Write the code** | Code generation, refactoring | 💻 **Cursor** |
| **Generate tests** | Unit & integration tests | 💻 **Cursor** |
| **Debug failing tests** | Fix code issues | 💻 **Cursor** |
| **Write documentation** | Tech specs, ADRs, API docs | 🧠 **Claude** |
| **Review my PR** | Generate PR summaries | 🧠 **Claude** |
| **Analyze metrics** | Post-launch analysis | 🧠 **Claude** |

---

## 🔄 The 5-Phase Workflow

```
1. 🧠 CLAUDE: Frame         → Tech Spec + Architecture
                 ↓
2. 🧠 CLAUDE: Plan          → Implementation Plan + Diffs
                 ↓
3. 💻 CURSOR: Build         → Code + Tests
                 ↓
4. 🧠 CLAUDE: Document      → PR Summary + Docs + ADR
                 ↓
5. 🧠 CLAUDE: Analyze       → Post-Launch Insights
```

---

## 📝 Essential Prompts

### For Claude

#### 1. Problem Framing
```
I need to design [feature].

Context:
- Current system: [describe or attach diagram]
- Goal: [business goal, metrics]
- Constraints: [performance, compliance, budget]
- Users: [who, how many]

Create a tech spec with:
- Architecture design (Mermaid diagram)
- API design
- Data schema
- Risk assessment
- Success metrics
```

#### 2. Code Planning
```
I'm implementing [feature] from this tech spec: [attach]

Current codebase structure: [paste tree or attach files]

Create a detailed implementation plan:
- Files to create/modify
- Specific code changes (pseudocode)
- Database migrations
- Test strategy
- Deployment steps
```

#### 3. PR Summary
```
I completed [feature]. Generate a PR summary.

Context:
- Tech Spec: [attach]
- Code Changes: [attach git diff]

Include:
- Summary of changes
- Testing completed
- Deployment notes
- Rollback plan
```

#### 4. Documentation
```
Update API documentation for these new endpoints:
[paste controller code]

Generate OpenAPI 3.0 spec with:
- Request/response schemas
- Example requests
- Error codes
```

---

### For Cursor

#### 1. Implement from Plan
```
Execute this implementation plan step-by-step:
[paste Claude's plan]

Instructions:
- Start with Phase 1
- Show files before changing
- Generate tests for each change
- Run tests after each phase
```

#### 2. Generate Tests
```
Generate comprehensive unit tests for:
[file path or function]

Include:
- Happy path
- Edge cases
- Error scenarios
- Coverage >85%
```

#### 3. Debug Issues
```
This test is failing:
[paste error message]

Debug and fix the issue in [file].
```

#### 4. Refactor
```
Refactor this function to:
- Extract helper methods
- Reduce complexity
- Follow our coding standards
[paste function]
```

#### 5. Security Review
```
Review all changes for security issues:
- SQL injection risks
- PHI/PII exposure in logs
- Input validation gaps
- Authentication bypasses
```

---

## ⚡ Keyboard Shortcuts

### Cursor

| Action | Mac | Windows/Linux |
|--------|-----|---------------|
| **Open Chat** | `Cmd + L` | `Ctrl + L` |
| **Inline Edit** | `Cmd + K` | `Ctrl + K` |
| **Accept Suggestion** | `Tab` | `Tab` |
| **Reject Suggestion** | `Esc` | `Esc` |
| **Agent Mode** | `Cmd + Shift + L` | `Ctrl + Shift + L` |
| **Reference File** | Type `@filename` in chat | Type `@filename` in chat |

---

## 📋 Pre-Flight Checklist

### Before Starting a Feature

- [ ] Business requirements clear?
- [ ] Success metrics defined?
- [ ] Constraints understood (performance, compliance)?
- [ ] `.cursor/project_rules.md` up to date?
- [ ] Claude Project has latest org context?

### Before Committing Code

- [ ] All tests passing locally?
- [ ] No linter errors?
- [ ] Code reviewed (by yourself first)?
- [ ] No secrets or PHI in code/logs?
- [ ] Documentation updated?

### Before Creating PR

- [ ] Git diff reviewed?
- [ ] PR summary generated (Claude)?
- [ ] Tests added for new features?
- [ ] Breaking changes documented?
- [ ] Migration scripts included?

---

## 🎨 Prompt Patterns

### Pattern 1: "Context + Task + Format"

```
CONTEXT: [Describe situation, attach files]
TASK: [What you want done]
FORMAT: [How you want the output]

Example:
Context: We use Node.js + TypeScript + Express
Task: Create a user authentication service
Format: Follow repository pattern, include tests
```

### Pattern 2: "Current → Desired"

```
CURRENT: [What exists now]
DESIRED: [What you want]
CONSTRAINTS: [Limitations]

Example:
Current: Authentication uses sessions
Desired: Switch to JWT tokens
Constraints: Maintain backward compatibility
```

### Pattern 3: "Iterate and Refine"

```
First: "Design a recommendation system"
Then: "Show 3 alternative approaches"
Then: "Compare them on cost, complexity, time"
Finally: "Create implementation plan for option 2"
```

---

## 🚨 Red Flags to Watch

When reviewing AI-generated code:

⚠️ **Security**
- [ ] Secrets hardcoded?
- [ ] SQL injection possible?
- [ ] PHI/PII logged?
- [ ] Input validation missing?

⚠️ **Performance**
- [ ] N+1 query problems?
- [ ] Missing indexes?
- [ ] No caching on expensive ops?
- [ ] Inefficient algorithms?

⚠️ **Quality**
- [ ] Functions too long (>50 lines)?
- [ ] Complex logic not tested?
- [ ] Error handling missing?
- [ ] Code duplicated?

---

## 💡 Pro Tips

### 1. Build Your Prompt Library
Save your best prompts as templates:
```bash
~/prompts/
├── claude-tech-spec.md
├── claude-implementation-plan.md
├── cursor-implement-feature.md
└── cursor-generate-tests.md
```

### 2. Use Projects in Claude
Store context once, reuse forever:
- Architecture docs
- Coding standards
- API contracts
- Team conventions

### 3. Chain Tools Effectively
```
Claude → Implementation Plan
   ↓
Copy to Cursor → Generate Code
   ↓
Copy git diff to Claude → PR Summary
```

### 4. Iterate Rapidly
Don't expect perfection on first try:
- Start broad
- Refine with follow-ups
- Provide feedback

### 5. Review Everything
AI is a tool, not a replacement:
- Read generated code
- Run tests
- Check security
- Verify logic

---

## 📊 Quick Metrics

Track these to measure AI impact:

| Metric | Target |
|--------|--------|
| ⏱️ **Time to First PR** | -50% |
| 📝 **Documentation Quality** | High & Consistent |
| 🧪 **Test Coverage** | >85% |
| 🐛 **Bug Rate** | -30% |
| 😊 **Developer Satisfaction** | 4.5+/5 |

---

## 🆘 Common Issues & Fixes

| Problem | Solution |
|---------|----------|
| **Claude's output too generic** | Provide more context (files, diagrams) |
| **Cursor changing wrong things** | Be more specific; reference exact files |
| **AI-generated tests failing** | Review & fix; AI isn't perfect |
| **Need to re-explain context** | Set up Claude Project + .cursor rules |
| **Code doesn't match standards** | Update `.cursor/project_rules.md` |

---

## 🎓 Learning Curve

### Week 1: Basics
- Set up tools
- Try one feature end-to-end
- Learn essential prompts

### Week 2: Proficiency
- Use on real features
- Build prompt templates
- Refine workflow

### Week 3: Mastery
- Teach teammates
- Optimize for your domain
- Measure impact

---

## 📁 File Structure

```
your-project/
├── .cursor/
│   └── project_rules.md       ← Cursor context
├── docs/
│   ├── adr/                   ← Architecture decisions
│   ├── specs/                 ← Tech specs
│   └── implementation/        ← Implementation plans
├── src/                       ← Your code
└── tests/                     ← Your tests
```

---

## 🔗 Quick Links

| Resource | Link |
|----------|------|
| **Full Workflow Guide** | [CLAUDE_CURSOR_WORKFLOW_GUIDE.md](./CLAUDE_CURSOR_WORKFLOW_GUIDE.md) |
| **Getting Started** | [GETTING_STARTED.md](./GETTING_STARTED.md) |
| **Templates** | [templates/](./templates/) |
| **Claude** | [claude.ai](https://claude.ai) |
| **Cursor** | [cursor.sh](https://cursor.sh) |

---

## 🎯 The Golden Rule

> **Claude thinks, Cursor does**

Use Claude for:
- 🧠 What & Why (problem framing)
- 🧠 How (architecture, planning)
- 📝 Tell (documentation)

Use Cursor for:
- 💻 Do (writing code)
- 🧪 Test (generating tests)
- 🐛 Debug (fixing issues)

---

## ✅ Daily Workflow Cheat Sheet

```
Morning:
□ Review feature requirements
□ Use Claude: Create tech spec (15 min)
□ Use Claude: Generate implementation plan (15 min)

Development:
□ Use Cursor: Implement Phase 1 (data layer)
□ Run tests
□ Use Cursor: Implement Phase 2 (service layer)
□ Run tests
□ Use Cursor: Implement Phase 3 (API layer)
□ Run tests

Wrap-up:
□ Generate git diff
□ Use Claude: Create PR summary (5 min)
□ Self-review code
□ Create PR

Total Time: ~4-6 hours (vs 2-3 days without AI)
```

---

**Print this and keep it visible while working! 🚀**

---

*Version 1.0 - Last updated: 2025-10-21*

