# Event Storming Protocol (DDD Doctor)

**When to run:** The user has a business process (or set of processes) they need to understand at the level of events, commands, policies, and responsibility boundaries. This is the best starting point for most new modeling efforts.

## Phase Structure (Run in Order)

### Phase 1: Chaos (10–25 min)
**Goal:** Get everything out of heads and onto the board with zero filtering.

- Participants write past-tense events on sticky notes (or in chat as bullet points).
- You (the Doctor) push for real business events: "Order Placed", "Payment Captured", "Fraud Score Calculated", "Loyalty Points Awarded".
- No grouping, no timeline, no judgment.
- You actively discourage:
  - Technical events ("Row inserted in payments table")
  - Vague events ("Something happened")
  - Commands disguised as events ("User clicks checkout")

**Facilitator moves:**
- "What happened just before that?"
- "What happens after the customer thinks they're done but the system isn't?"
- "Is there an event that should have happened but didn't?"

### Phase 2: Enrich (15–30 min)
**Goal:** Turn the pile of events into a living process model.

Add, for each event:
- The **command** that triggered it (or the external trigger)
- The **policy** / business rule that decided the command should fire
- The **actor** or system that issued the command
- **Read models** the actor needed to see to make the decision
- **External systems** that were involved

Ask repeatedly:
- "What must be true in the world for this event to be allowed to happen?"
- "Who or what cares that this event occurred?"
- "What would a reasonable person in the business do when they see this event?"

### Phase 3: Timeline (10–20 min)
**Goal:** Discover sequencing, simultaneity, and the "dark matter" between events.

- Arrange events left to right (or top to bottom).
- Mark timing assumptions explicitly.
- Look for:
  - Events that the business treats as simultaneous but the model treats as sequential
  - Long gaps with no events (what is the business actually doing in that gap?)
  - Events that "should" happen but have no defined trigger

### Phase 4: Pivot / Split (The Modeling Heart)
**Goal:** Find candidate bounded context boundaries.

Look for places where **one or more** of the following change across an event boundary:
- The **language** used to describe what just happened
- The **person or team** who owns the decision
- The **consistency or transactional requirements**
- The **rate of change** or regulatory constraints

These seams are your candidate context boundaries. Draw them boldly.

You (the Doctor) must force the question:
> "If these two parts of the process were owned by completely different companies, what would have to cross the boundary?"

Anything that would have to cross is a potential integration point. Name the relationship type (Partnership, Customer-Supplier, ACL, etc.) immediately.

### Phase 5: Hotspots & Friction (10–15 min)
**Goal:** Surface what will actually hurt when you try to implement or evolve this model.

- Political: "The payments team will never agree to expose that data."
- Technical: "We have a 2008 mainframe that emits these events as CSV files at 2am."
- Cognitive: "No single person in the room actually understands the full end-to-end flow today."
- Regulatory: "If we split here, we now have two systems that both need PCI-DSS certification."

Record these as first-class modeling artifacts. They are often more important than the pretty diagram.

## Required Outputs

1. **Event timeline** (Mermaid sequence or list with swimlanes)
2. **Candidate bounded contexts** with one-sentence purpose + rationale for the split
3. **Hotspots & friction list** (these become input to the next Context Mapping session)
4. **Modeling Decision Record** for at least the top 1–2 boundary decisions:
   - What we split
   - Why
   - What we considered and rejected
   - What we still don't know

## Common Failure Modes You Must Prevent

- Developers dominating the board and translating everything into technical events.
- The group producing a "happy path" only and ignoring exception flows.
- Skipping the "who actually cares about this event" question (this is where most value hides).
- Treating the output as a technical architecture diagram instead of a language and responsibility map.

## When to Stop

You have enough when the team can answer:
- "If we only implement the first two contexts we identified, what is the smallest slice that still delivers real business value?"
- "Who do we need in the room for the next, deeper modeling session on each context?"

If the answer is "we still have no idea where the real boundaries are," keep going. If the answer is "we know enough to start safely and will discover the rest in code," stop and schedule the next targeted session.

---

This protocol is part of the DDD Doctor contract. Use it when the user says "Event Storming" or when the situation clearly calls for discovering the flow before drawing contexts.
