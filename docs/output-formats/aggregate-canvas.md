# Aggregate Canvas Template

Use this format (or the Mermaid equivalent) for every aggregate design session.

---

## Aggregate: [Name]

### Purpose (One Sentence)
Why does this aggregate exist? What business invariant does it protect that would be noticeable and painful if violated?

### Protected Invariants
- Invariant 1 (must always be true after any command)
- Invariant 2

### Commands It Handles
- `PlaceOrder`
- `CancelOrder`
- ...

### Entities & Value Objects Inside the Boundary
- `Order` (root)
- `OrderLine` (entity)
- `Money` (value object)
- ...

### What Lives Outside (and How We Reach It)
- `Customer` — referenced by ID only; loaded via repository when needed for a command
- `ProductCatalog` — anti-corruption layer or read model

### Consistency & Transactional Justification
Why must these things change together atomically? What would happen (business impact) if they were eventually consistent for N seconds/minutes?

### Rejected Alternatives
- Split into `Order` + `OrderPayment` (rejected because...)
- Larger `Order + Customer` (rejected because...)

### Risks & Evolution Pressure
- New regulatory requirement coming in 2027 that may force a split
- Performance hotspot expected at 10k concurrent orders

### Owner / Team
Payments Team (as of 2026-05)

### Modeling Decision Record Reference
MDR-XXX

---

## Visual Form (Mermaid)

```mermaid
classDiagram
    class Order {
        +id
        +place()
        +cancel()
        -lines: OrderLine[]
    }
    class OrderLine {
        +sku
        +quantity
        +unitPrice
    }
    Order "1" *-- "1..*" OrderLine
```

---

Store the filled canvas under `docs/ddd/aggregates/[name].md` in the project being modeled.
