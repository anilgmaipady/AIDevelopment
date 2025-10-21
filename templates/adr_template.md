# ADR-XXX: [Short Decision Title]

**Status**: `Proposed` | `Accepted` | `Deprecated` | `Superseded by ADR-YYY`  
**Date**: [YYYY-MM-DD]  
**Author(s)**: [Names]  
**Reviewers**: [Names]  
**Deciders**: [Names of decision makers]

---

## Context

### Problem
[What is the issue or challenge we're facing? What forces are at play?]

### Current Situation
[Describe the current state and why it's not sufficient]

### Constraints
- **Technical**: [e.g., Must integrate with existing auth system]
- **Business**: [e.g., Must launch within 6 weeks]
- **Compliance**: [e.g., HIPAA compliant, data residency in US]
- **Resources**: [e.g., Team of 3 engineers, $10K/month infra budget]
- **Legacy**: [e.g., Must maintain backward compatibility with v1 API]

---

## Decision

[What is the decision we're making? Be specific and actionable.]

**We will [action] because [primary reason].**

### Key Components
1. [First aspect of the decision]
2. [Second aspect of the decision]
3. [Third aspect of the decision]

---

## Rationale

### Why This Approach?

#### Technical Reasons
- [Reason 1: e.g., Scalability - handles 10x growth without re-architecture]
- [Reason 2: e.g., Performance - reduces latency by 60%]
- [Reason 3: e.g., Maintainability - aligns with existing patterns]

#### Business Reasons
- [Reason 1: e.g., Time to market - can launch in 4 weeks vs 8 weeks]
- [Reason 2: e.g., Cost - $3K/month vs $8K/month alternatives]
- [Reason 3: e.g., Flexibility - easy to extend for future features]

#### Risk Mitigation
- [How this decision reduces specific risks]

---

## Consequences

### Positive (Benefits)
- ✅ [Benefit 1: e.g., Improved developer productivity]
- ✅ [Benefit 2: e.g., Better user experience (faster load times)]
- ✅ [Benefit 3: e.g., Cost savings of $5K/month]
- ✅ [Benefit 4: e.g., Easier to hire (popular tech stack)]

### Negative (Tradeoffs)
- ⚠️ [Tradeoff 1: e.g., Learning curve for team (estimated 2 weeks)]
- ⚠️ [Tradeoff 2: e.g., Vendor lock-in risk]
- ⚠️ [Tradeoff 3: e.g., Initial migration effort (1 sprint)]

### Risks
- ⚠️ **[Risk 1]**: [Description]
  - **Likelihood**: Low | Medium | High
  - **Impact**: Low | Medium | High | Critical
  - **Mitigation**: [How we'll address this]

- ⚠️ **[Risk 2]**: [Description]
  - **Likelihood**: Low | Medium | High
  - **Impact**: Low | Medium | High | Critical
  - **Mitigation**: [How we'll address this]

---

## Alternatives Considered

### Alternative 1: [Name/Description]

**Overview**: [Brief description of this approach]

**Pros**:
- ✅ [Pro 1]
- ✅ [Pro 2]

**Cons**:
- ❌ [Con 1]
- ❌ [Con 2]

**Why Not Chosen**: [Primary reason for rejection]

---

### Alternative 2: [Name/Description]

**Overview**: [Brief description of this approach]

**Pros**:
- ✅ [Pro 1]
- ✅ [Pro 2]

**Cons**:
- ❌ [Con 1]
- ❌ [Con 2]

**Why Not Chosen**: [Primary reason for rejection]

---

### Alternative 3: Do Nothing (Status Quo)

**Consequences of Not Deciding**:
- [What happens if we don't make any change?]
- [What problems persist?]

**Why Not Viable**: [Why status quo is not acceptable]

---

## Comparison Matrix

| Criterion | Selected Option | Alternative 1 | Alternative 2 | Status Quo | Weight |
|-----------|----------------|---------------|---------------|------------|--------|
| **Performance** | ⭐⭐⭐⭐⭐ 200ms | ⭐⭐⭐ 400ms | ⭐⭐⭐⭐ 250ms | ⭐⭐ 800ms | High |
| **Cost** | ⭐⭐⭐⭐ $3K/mo | ⭐⭐⭐ $5K/mo | ⭐⭐ $8K/mo | ⭐⭐⭐⭐⭐ $1K/mo | Medium |
| **Time to Implement** | ⭐⭐⭐⭐ 4 weeks | ⭐⭐ 10 weeks | ⭐⭐⭐ 6 weeks | ⭐⭐⭐⭐⭐ 0 weeks | High |
| **Scalability** | ⭐⭐⭐⭐⭐ 10x | ⭐⭐⭐⭐ 8x | ⭐⭐⭐⭐⭐ 10x | ⭐⭐ 2x | High |
| **Team Familiarity** | ⭐⭐⭐ New | ⭐⭐⭐⭐⭐ Known | ⭐⭐ New | ⭐⭐⭐⭐⭐ Known | Medium |
| **Maintenance Burden** | ⭐⭐⭐⭐ Low | ⭐⭐⭐ Medium | ⭐⭐⭐⭐ Low | ⭐⭐ High | Medium |
| **Ecosystem Maturity** | ⭐⭐⭐⭐ Mature | ⭐⭐⭐⭐⭐ Very Mature | ⭐⭐⭐ Growing | ⭐⭐⭐⭐ Mature | Low |

**Weighted Score**: [Calculate if needed]

---

## Implementation Plan

### Phase 1: Preparation (Week 1)
- [ ] Set up development environment
- [ ] Install dependencies and tools
- [ ] Create proof-of-concept
- [ ] Document setup process

### Phase 2: Migration (Weeks 2-3)
- [ ] [Specific migration task 1]
- [ ] [Specific migration task 2]
- [ ] [Specific migration task 3]
- [ ] Write tests for migrated components

### Phase 3: Validation (Week 4)
- [ ] Integration testing
- [ ] Load testing
- [ ] Security review
- [ ] Performance benchmarking

### Phase 4: Rollout (Week 5)
- [ ] Deploy to staging
- [ ] Deploy to production (feature flag)
- [ ] Monitor metrics
- [ ] Full rollout or rollback decision

### Rollback Plan
[How to revert if this decision proves problematic]

---

## Success Criteria

### Technical Metrics
| Metric | Target | Measurement Method |
|--------|--------|-------------------|
| Performance | p95 latency < 200ms | APM monitoring |
| Reliability | 99.9% uptime | Uptime monitoring |
| Error Rate | < 0.1% | Error tracking |

### Business Metrics
| Metric | Target | Measurement Method |
|--------|--------|-------------------|
| User Satisfaction | > 4.5/5 | User surveys |
| Adoption | > 80% of users | Analytics |
| Cost Savings | $5K/month | Finance dashboard |

### Timeline
- **Proof of Concept**: [Date]
- **Full Implementation**: [Date]
- **Evaluation Checkpoint**: [Date - assess if decision was right]

---

## Dependencies

### Technical Dependencies
- [ ] [Dependency 1: e.g., Kubernetes cluster upgraded to v1.25]
- [ ] [Dependency 2: e.g., Team trained on new technology]

### External Dependencies
- [ ] [Dependency 1: e.g., Vendor provides API access]
- [ ] [Dependency 2: e.g., Security review approved]

---

## Communication Plan

### Who Needs to Know?
| Audience | What They Need | When | Method |
|----------|---------------|------|--------|
| Engineering Team | Technical details, migration plan | Immediately | Tech talk, Slack |
| Product Team | Impact on features, timeline | Immediately | Email, meeting |
| Leadership | Business impact, risks, costs | Week 1 | Presentation |
| Support Team | Changes in behavior, new features | Week 3 | Training session |
| Customers | Feature changes (if applicable) | Week 5 | Release notes, email |

---

## Long-term Implications

### What This Enables
- [Future capability 1]
- [Future capability 2]

### What This Constrains
- [Future limitation 1]
- [Future limitation 2]

### Exit Strategy
[How do we exit this decision in the future if needed? What's the cost?]

---

## Related Decisions

### Upstream (Dependencies)
- **ADR-XXX**: [Title] - This decision depends on that one

### Downstream (Impacted by This)
- **ADR-YYY**: [Title] - That decision will need to account for this one

### Related
- **ADR-ZZZ**: [Title] - Related context

---

## Notes & Discussion

### Open Questions
- [ ] [Question 1 that still needs resolution]
- [ ] [Question 2 that still needs resolution]

### Discussion Summary
[Key points from team discussions, disagreements, consensus reached]

### Follow-up Actions
- [ ] [Action item 1] - Owner: [Name] - Due: [Date]
- [ ] [Action item 2] - Owner: [Name] - Due: [Date]

---

## References

- **Tech Spec**: [Link to related tech spec]
- **Research**: [Links to papers, blog posts, benchmarks]
- **Similar Decisions**: [How other companies solved this (if applicable)]
- **Vendor Documentation**: [Links to official docs]
- **Internal Docs**: [Links to wiki pages, runbooks]
- **Meetings**: [Links to meeting notes where this was discussed]

---

## Approval

| Role | Name | Status | Date | Signature/Comment |
|------|------|--------|------|-------------------|
| Tech Lead | [Name] | ✅ Approved | YYYY-MM-DD | [Optional comment] |
| Engineering Manager | [Name] | ✅ Approved | YYYY-MM-DD | [Optional comment] |
| Product Manager | [Name] | ⏳ Pending | - | - |
| Security Lead | [Name] | ⏳ Pending | - | - |
| CTO/VP Eng | [Name] | ⏳ Pending | - | - |

---

## Revision History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 0.1 | YYYY-MM-DD | [Name] | Initial draft for review |
| 1.0 | YYYY-MM-DD | [Name] | Approved version |
| 1.1 | YYYY-MM-DD | [Name] | Updated based on implementation learnings |

---

## Retrospective (Post-Implementation)

> **Note**: Fill this out 3-6 months after implementation

### What Worked Well?
- [Aspect 1 that went as expected or better]
- [Aspect 2 that worked well]

### What Didn't Work?
- [Aspect 1 that was problematic]
- [Aspect 2 that didn't meet expectations]

### Lessons Learned
- [Lesson 1]
- [Lesson 2]

### Would We Make the Same Decision Again?
- **Answer**: Yes | Yes with modifications | No
- **Reasoning**: [Explanation]

### Recommended Updates to This ADR
- [Suggestion 1]
- [Suggestion 2]

---

*This ADR is a living document. Update it as new information becomes available or circumstances change.*

