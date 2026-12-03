# D13: Starter quiz prep (D01–D12 key concepts)

## Agentic AI basics (D04)
- **Bot**: fixed dialog tree, rule-based. **Copilot/assistant**: helps a human, who decides. **Agent**: an LLM reasons, picks tools and acts autonomously within guardrails.
- **Reasoning loop** (Atlas Reasoning Engine): *plan → act (call action) → observe (result) → respond / iterate*.
- **Autonomy levels / human-in-the-loop**: escalation to a human, confirmation before actions, scoping by subagent.

## Agentforce building blocks (D07–D08)
| Term | Meaning |
|---|---|
| **Agent** | Has a role, system instructions, an agent user, channels |
| **Subagent** (formerly *Topic*) | A job the agent can do: description (used for routing) + instructions + actions |
| **Action** | Something the agent can execute: Flow, Apex `@InvocableMethod`, prompt template, API / External Service |
| **Instructions** | Natural-language guidance for the LLM inside a subagent (probabilistic) |
| **Variables** | Agent state (mutable or linked to context such as MessagingSession) |
| **Agent Script** | Language behind the new Builder's Script view. **Hybrid reasoning** = deterministic `before_reasoning` / `after_reasoning`, `if`, `set`, `transition` + LLM reasoning |
| **Canvas vs Script view** | Same agent, visual vs code. **Commit Version** creates an immutable version; one version is active |
| **Agent user** | Agents act *as their running user* (Einstein Agent license for service agents), so permission sets and FLS limit what the agent can see and do |
| **Channels** | Messaging/Enhanced Chat, Slack, Voice, Agent API |
- Routing uses subagent **descriptions**; action selection uses action and input/output **descriptions**. Write them precisely.

## Trust & Responsible AI (D06)
- **Einstein Trust Layer**: secure data retrieval and **grounding**, **data masking** of PII, **zero data retention** with LLM providers, **toxicity scoring**, **prompt-injection defense**, **audit trail**.
- Trusted AI principles: accuracy, safety, honesty, empowerment, sustainability.
- **Prompt injection** = user text tries to override system instructions. Defenses: built-in detection, guardrail instructions, least-privilege agent user, deterministic checks.
- **Hallucination** = fluent but invented answer → fix with **grounding** (D02 lab).

## Prompt Builder (D02, D11)
| Template type | Use |
|---|---|
| Sales Email | Draft emails for contacts/leads |
| **Field Generation** | Fill one field on a record (e.g. Case.AI_Summary__c), sparkle button on the Dynamic Forms page |
| Record Summary | Summarize a record (Agentforce panel / actions) |
| **Flex** | Free-form, up to 5 inputs; used from Flow, Apex and agents |
- Grounding sources: merge fields (record), related lists, Flow, Apex, Data 360 retrievers.
- Templates can be **agent actions** (`prompt://...`).

## Flow & Apex as actions (D09)
- Autolaunched Flow with input/output variables marked *Available for input/output*.
- Apex: `@InvocableMethod(label, description)` + `@InvocableVariable(label, description, required)`. List in, list out (bulkified). Test coverage ≥ 75% to deploy (program target 85%).
- `WITH USER_MODE` / `with sharing` → respects the running (agent) user's permissions.

## Integration (D05)
- **External Credential** = *how* to authenticate (protocol, principals, mapped to users through permission sets).
- **Named Credential** = *where* (URL) + which External Credential. Code calls `callout:Name/path`, with no secrets in code.
- OAuth flows: client credentials (server-to-server), JWT bearer, web server / authorization code (user), device.
- **External Client App** = newer replacement for Connected Apps.

## Data model & security (D03)
- Lookup vs master-detail; validation rules; formula fields.
- **Profiles / permission sets / permission set groups**, **OWD + sharing rules**, **FLS**. Least privilege for agent users.
- `sf data import tree` (plan file with references) · `sf project deploy start` / `retrieve start`.

## Dev tools (D02)
- `sf org login web`, `sf project retrieve/deploy`, `sf apex run`, `sf apex run test --code-coverage`.
- Agentforce DX: `sf agent generate agent-spec` → `generate authoring-bundle` → `validate` → `publish authoring-bundle` → `activate` → `preview` / `test`.
