# D04: Agentic AI: agents vs bots vs copilots

**Done when:** Draft agent exists; 5-row log (question -> subagent -> action).

Full steps: [docs/D01-D13_Guide.md](../../docs/D01-D13_Guide.md#d04)

## Screenshots to save in this folder
- [ ] `D04_01_faq_agent_builder.png`
- [ ] `D04_02_preview_subagent.png`

## Logs / notes
_(Claude adds CLI outputs and logs here.)_

### What was done (CLI)
1. **Draft from a 3-line description:** `sf agent generate agent-spec` (the CLI equivalent of Agentforce Assistant) produced [specs/NovaHome_FAQ_Agent_spec.yaml](../../specs/NovaHome_FAQ_Agent_spec.yaml) with 4 suggested subagents: Warranty Policy Details, Return and Refund Process, Delivery Status and Options, Store Location and Hours.
2. **Agent Script (new Agentforce Builder):** [NovaHome_FAQ_Agent.agent](../../force-app/main/default/aiAuthoringBundles/NovaHome_FAQ_Agent/NovaHome_FAQ_Agent.agent). v1 has 3 business subagents plus Escalation, Off Topic and Ambiguous Question. Store Hours is added on D07. The Warranty subagent calls the grounded prompt template from D02 as an action (`prompt://NovaHome_Warranty_Grounded`).
3. Agent user **NovaHome Agent** (Einstein Agent license) with least-privilege permission set **NovaHome Agent Runtime**.
4. `sf agent validate` → `sf agent publish authoring-bundle` → `sf agent activate` (v1 active).
5. 5-question preview: [preview_log.md](preview_log.md). **5/5 routed to the expected subagent.**

### Agents vs bots vs copilots (notes)
| | Rule-based bot | Copilot / assistant | Agent (Agentforce) |
|---|---|---|---|
| Decides what to do | Fixed dialog tree | Human asks, AI suggests | LLM reasoning loop (Atlas): plan → act → observe |
| Takes actions | Scripted only | Usually human approves | Calls Flows, Apex, prompts and APIs itself, within its subagent's scope |
| Autonomy | None | Low (human in the loop) | Configurable: autonomous within guardrails, escalates to a human |
