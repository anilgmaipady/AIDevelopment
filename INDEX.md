# Claude + Cursor Documentation Index

> Complete documentation suite for AI-native software development

---

## 📚 Documentation Suite

This repository contains a comprehensive guide for implementing an AI-native development workflow using Claude (for architecture and planning) and Cursor (for implementation).

---

## 🗂️ Main Documents

### 1. [README.md](./README.md)
**Purpose**: Executive overview and strategic comparison  
**Audience**: VPs of Engineering, CTOs, Technical Leaders  
**Reading Time**: 30 minutes  

**Contents**:
- TL;DR comparison table
- Deep comparison of Claude vs Cursor
- Practical hybrid workflow
- Artifacts to prepare
- Implementation plan (phased rollout)
- Compliance & safety guidelines
- Why Claude excels at problem framing
- AI-Native SDLC workflow
- Phase-by-phase ownership
- Benefits for leadership

**When to Read**: When evaluating tools or presenting to leadership

---

### 2. [CLAUDE_CURSOR_WORKFLOW_GUIDE.md](./CLAUDE_CURSOR_WORKFLOW_GUIDE.md)
**Purpose**: Detailed step-by-step workflow guide  
**Audience**: Engineers, Tech Leads, Developers  
**Reading Time**: 45 minutes  

**Contents**:
- Enhanced workflow diagram (with 5 phases)
- **Phase 1**: Problem Framing with Claude (with example prompts)
- **Phase 2**: Code Planning with Claude Code (with templates)
- **Phase 3**: Implementation with Cursor (with strategies)
- **Phase 4**: Review & Documentation with Claude
- **Phase 5**: Post-Launch Analysis (bonus)
- Best practices for each tool
- Real-world examples and prompts

**When to Read**: Daily reference while developing features

---

### 3. [GETTING_STARTED.md](./GETTING_STARTED.md)
**Purpose**: Quick start guide and onboarding  
**Audience**: New users, Teams adopting the workflow  
**Reading Time**: 20 minutes  

**Contents**:
- 5-minute quick start
- Template file explanations
- Complete example workflow (step-by-step)
- Best practices summary
- Recommended folder structure
- Team adoption guide
- Learning path (4-week ramp-up)
- Troubleshooting tips
- Impact metrics to track

**When to Read**: First time setup or onboarding new team members

---

### 4. [QUICK_REFERENCE.md](./QUICK_REFERENCE.md)
**Purpose**: One-page cheat sheet  
**Audience**: All developers (keep visible while working)  
**Reading Time**: 5 minutes  

**Contents**:
- When to use what (decision table)
- 5-phase workflow (visual)
- Essential prompts (copy-paste ready)
- Keyboard shortcuts
- Pre-flight checklists
- Common issues & fixes
- Daily workflow cheat sheet
- The Golden Rule

**When to Read**: Daily reference, print and keep handy

---

## 📄 Templates

All templates are located in the `templates/` directory.

### 1. [templates/tech_spec_template.md](./templates/tech_spec_template.md)
**Use When**: Starting a new feature or major refactor  
**Used With**: Claude  

**Sections**:
- Executive Summary
- Background & Context
- Goals & Non-Goals
- Architecture Design (with Mermaid diagrams)
- API Design (request/response schemas)
- Data Schema Changes (SQL)
- Technical Approach (algorithms, pseudocode)
- Risk Assessment
- Success Metrics (KPIs, monitoring)
- Evaluation Plan (testing strategy)
- Timeline & Phases
- Dependencies & Rollout Plan

**How to Use**:
```bash
cp templates/tech_spec_template.md docs/specs/my-feature.md
# Send to Claude with your requirements
```

---

### 2. [templates/adr_template.md](./templates/adr_template.md)
**Use When**: Making important architectural decisions  
**Used With**: Claude  

**Sections**:
- Context & Problem Statement
- Decision & Rationale
- Consequences (Pros/Cons/Risks)
- Alternatives Considered (with comparison matrix)
- Implementation Plan
- Success Criteria
- Dependencies
- Communication Plan
- Long-term Implications
- Approval & Revision History
- Retrospective (post-implementation)

**How to Use**:
```bash
cp templates/adr_template.md docs/adr/001-my-decision.md
# Send to Claude with decision context
```

---

### 3. [templates/implementation_plan_template.md](./templates/implementation_plan_template.md)
**Use When**: Ready to start coding a feature  
**Used With**: Claude (to create), Cursor (to execute)  

**Sections**:
- Executive Summary & Timeline
- **Phase 1**: Data Layer (migrations, models)
- **Phase 2**: Service Layer (business logic)
- **Phase 3**: API Layer (controllers, routes, validation)
- **Phase 4**: Testing (unit, integration, load tests)
- **Phase 5**: Deployment & Documentation
- Risk Management
- Success Metrics
- Dependencies & Blockers

**How to Use**:
```bash
cp templates/implementation_plan_template.md docs/implementation/my-feature-plan.md
# Send tech spec to Claude to generate plan
# Copy plan to Cursor to execute
```

---

### 4. [templates/cursor_project_rules.md](./templates/cursor_project_rules.md)
**Use When**: Setting up a new project or updating standards  
**Used With**: Cursor (as configuration)  

**Sections**:
- Project Overview & Tech Stack
- Business Context & Domain
- Architecture Patterns
- Coding Standards (TypeScript, naming, style)
- Security Requirements
- Database Guidelines
- Testing Standards
- Documentation Requirements
- What NOT to Do (anti-patterns)
- Development Workflow (Git, PR process)
- Performance Guidelines
- CI/CD Guidelines

**How to Use**:
```bash
mkdir -p .cursor
cp templates/cursor_project_rules.md .cursor/project_rules.md
# Customize for your project
# Cursor will automatically use this context
```

---

## 🎯 Usage Roadmap

### For First-Time Users

```
1. Read: GETTING_STARTED.md (20 min)
   ↓
2. Setup: Copy cursor_project_rules.md to .cursor/ (10 min)
   ↓
3. Try: Follow example in GETTING_STARTED.md (2-4 hours)
   ↓
4. Reference: Keep QUICK_REFERENCE.md visible
   ↓
5. Deep Dive: Read CLAUDE_CURSOR_WORKFLOW_GUIDE.md as needed
```

---

### For Team Rollout

```
Week 1: Leadership Buy-In
├─ Present: README.md to leadership
├─ Discuss: Benefits, costs, timeline
└─ Decide: Go/No-Go

Week 2: Pilot Setup
├─ Select: 2-3 pilot developers
├─ Setup: Claude Project + Cursor
├─ Train: GETTING_STARTED.md
└─ Try: One feature end-to-end

Week 3: Refine
├─ Gather: Pilot feedback
├─ Customize: Templates for your domain
├─ Document: Team-specific best practices
└─ Measure: Impact metrics

Week 4: Scale
├─ Train: Full team (use GETTING_STARTED.md)
├─ Deploy: Shared Claude Project + .cursor config
├─ Monitor: Adoption and impact
└─ Iterate: Continuous improvement
```

---

## 📊 Document Comparison Matrix

| Aspect | README | Workflow Guide | Getting Started | Quick Ref |
|--------|--------|----------------|-----------------|-----------|
| **Depth** | High | Very High | Medium | Low |
| **Length** | Long | Very Long | Medium | Short |
| **Technical Detail** | Medium | High | Medium | Low |
| **Examples** | Some | Many | Step-by-step | Minimal |
| **Use Frequency** | Once | Weekly | Once/Onboarding | Daily |
| **Audience** | Leaders | Engineers | New Users | All |
| **Format** | Prose | Tutorial | Guide | Reference |

---

## 🗺️ Navigation Guide

### I want to...

**Understand the strategy**  
→ Read [README.md](./README.md)

**Learn how to use the tools**  
→ Read [CLAUDE_CURSOR_WORKFLOW_GUIDE.md](./CLAUDE_CURSOR_WORKFLOW_GUIDE.md)

**Get started quickly**  
→ Read [GETTING_STARTED.md](./GETTING_STARTED.md)

**Have a quick reference**  
→ Print [QUICK_REFERENCE.md](./QUICK_REFERENCE.md)

**Create a tech spec**  
→ Use [templates/tech_spec_template.md](./templates/tech_spec_template.md)

**Document a decision**  
→ Use [templates/adr_template.md](./templates/adr_template.md)

**Plan implementation**  
→ Use [templates/implementation_plan_template.md](./templates/implementation_plan_template.md)

**Configure Cursor**  
→ Use [templates/cursor_project_rules.md](./templates/cursor_project_rules.md)

---

## 📈 Recommended Reading Order

### For Individual Developers

1. **GETTING_STARTED.md** (20 min) - Understand the basics
2. **QUICK_REFERENCE.md** (5 min) - Print and keep handy
3. **CLAUDE_CURSOR_WORKFLOW_GUIDE.md** (45 min) - Deep dive when needed
4. **Templates** - Use as you work

### For Engineering Leaders

1. **README.md** (30 min) - Understand strategy and value
2. **GETTING_STARTED.md** (20 min) - Understand implementation
3. **CLAUDE_CURSOR_WORKFLOW_GUIDE.md** (skim) - Understand technical details
4. **Plan team rollout**

### For Team Leads / Staff Engineers

1. **README.md** (30 min) - Understand strategy
2. **CLAUDE_CURSOR_WORKFLOW_GUIDE.md** (45 min) - Master the workflow
3. **GETTING_STARTED.md** (20 min) - Plan team onboarding
4. **Customize templates** for your team

---

## 💾 Download & Setup

### Quick Setup Script

```bash
#!/bin/bash

# Create directory structure
mkdir -p .cursor docs/{architecture,adr,specs,implementation,api,runbooks}

# Copy templates
cp templates/tech_spec_template.md docs/specs/template.md
cp templates/adr_template.md docs/adr/template.md
cp templates/implementation_plan_template.md docs/implementation/template.md
cp templates/cursor_project_rules.md .cursor/project_rules.md

# Create placeholder READMEs
echo "# Architecture Documentation" > docs/architecture/README.md
echo "# Architecture Decision Records" > docs/adr/README.md
echo "# Technical Specifications" > docs/specs/README.md
echo "# Implementation Plans" > docs/implementation/README.md

echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Customize .cursor/project_rules.md"
echo "2. Set up Claude Project"
echo "3. Read GETTING_STARTED.md"
```

Save as `setup.sh` and run:
```bash
chmod +x setup.sh
./setup.sh
```

---

## 📝 Maintenance

### Keeping Documentation Updated

**Monthly**:
- Review and update `.cursor/project_rules.md` with new standards
- Add new prompt templates based on what works
- Update success metrics

**Quarterly**:
- Review ADRs and tech specs for lessons learned
- Update workflow guide with new best practices
- Gather team feedback and iterate

**When Tech Stack Changes**:
- Update `.cursor/project_rules.md`
- Update all templates
- Notify team

---

## 🤝 Contributing

### Adding New Templates

1. Create template in `templates/` directory
2. Follow existing template structure
3. Update this INDEX.md
4. Update GETTING_STARTED.md

### Improving Documentation

1. Identify gap or improvement
2. Make changes
3. Test with team
4. Update revision history

---

## 📞 Support & Resources

### Internal Resources
- **Team Wiki**: [Link to your wiki]
- **Slack Channel**: [#ai-development]
- **Weekly Office Hours**: [Schedule]

### External Resources
- **Claude Documentation**: [docs.anthropic.com](https://docs.anthropic.com)
- **Cursor Documentation**: [cursor.sh/docs](https://cursor.sh/docs)
- **OpenAI Best Practices**: [platform.openai.com/docs/guides](https://platform.openai.com/docs/guides)

---

## ✅ Checklist: Am I Set Up?

- [ ] Read GETTING_STARTED.md
- [ ] Created `.cursor/project_rules.md`
- [ ] Set up Claude Project with org context
- [ ] Copied all templates to docs/ folders
- [ ] Printed QUICK_REFERENCE.md
- [ ] Tried one feature end-to-end
- [ ] Bookmarked CLAUDE_CURSOR_WORKFLOW_GUIDE.md

---

## 📊 File Summary

| File | Type | Size | Purpose |
|------|------|------|---------|
| README.md | Guide | ~15KB | Strategy & comparison |
| CLAUDE_CURSOR_WORKFLOW_GUIDE.md | Tutorial | ~40KB | Step-by-step workflow |
| GETTING_STARTED.md | Guide | ~12KB | Quick start & onboarding |
| QUICK_REFERENCE.md | Cheat Sheet | ~8KB | Daily reference card |
| INDEX.md | Index | ~6KB | This file |
| templates/tech_spec_template.md | Template | ~15KB | Tech spec structure |
| templates/adr_template.md | Template | ~12KB | ADR structure |
| templates/implementation_plan_template.md | Template | ~18KB | Implementation plan |
| templates/cursor_project_rules.md | Config | ~20KB | Cursor AI context |

**Total**: ~146KB of comprehensive documentation

---

## 🎯 Success Metrics

Track these to measure documentation effectiveness:

| Metric | Target | How to Measure |
|--------|--------|----------------|
| **Time to Onboard** | <1 day | Survey new users |
| **Documentation Usage** | >80% of team | Analytics / surveys |
| **Clarity Rating** | >4.5/5 | Feedback forms |
| **Update Frequency** | Monthly | Git commit history |
| **Issues Reported** | <5/month | Issue tracker |

---

## 🔄 Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2025-10-21 | Initial release |

---

## 📜 License

This documentation is provided as-is for internal use.

---

**You're all set! Start with [GETTING_STARTED.md](./GETTING_STARTED.md) 🚀**

