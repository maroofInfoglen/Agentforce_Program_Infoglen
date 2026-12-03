# D10: BUILD: NovaHome Service Agent v1

**Done when:** >=12/15 correct; test log in repo.

Full steps: [docs/D01-D13_Guide.md](../../docs/D01-D13_Guide.md#d10)

## Screenshots to save in this folder
- [ ] `D10_01_badge.png`
- [ ] `D10_02_service_agent_builder.png`
- [ ] `D10_03_order_inquiry_preview.png`
- [ ] `D10_04_warranty_preview.png`

## Logs / notes
_(Claude adds CLI outputs and logs here.)_

### What was built (CLI, in `maroofdev`)
**NovaHome Service Agent v1**: [NovaHome_Service_Agent.agent](../../force-app/main/default/aiAuthoringBundles/NovaHome_Service_Agent/NovaHome_Service_Agent.agent), runs as the *NovaHome Agent* user (Einstein Agent license, least privilege).

| Subagent | Action(s) | Target |
|---|---|---|
| Order Inquiry | `get_order_status` | `flow://NovaHome_Get_Order_Status` (D09): needs order number **and** checkout email |
| Warranty | `check_warranty`, `get_warranty_policy_answer` | `apex://WarrantyEligibilityService` (D09) · `prompt://NovaHome_Warranty_Grounded` (D02) |
| Escalation / Off Topic / Ambiguous Question | `@utils.escalate` | n/a |

Design choices:
- **Hybrid reasoning (lesson from D08):** `awaiting_order_info` / `awaiting_warranty_info` variables + `before_reasoning` in the router, so a follow-up ("Order 00000102, email …", "The serial is …") always goes back to the subagent that asked for it.
- The system instruction says to state only facts that came from an action result in this conversation. That's grounding by design.
- The Flow never confirms whether an order exists unless the email matches (tested in U06).

### Test result: **15/15 correct** (target ≥ 12/15) → [test_log.md](test_log.md)
12 on-topic (6 order incl. multi-turn + wrong-email security test, 6 warranty incl. multi-turn + policy question) + 3 off-topic. A test passes only if (1) the expected subagent handled it, (2) the expected action was called, and (3) the reply contains the right fact (e.g. "delayed", "expired", "already used"). Every reply was also checked by hand against the sample data.

### Trailhead (you)
Complete **Quick Start: Assemble a Service Agent with Agentforce Builder**: https://trailhead.salesforce.com/content/learn/modules/quick-start-assemble-a-service-agent-with-agentforce-builder. Use the special org the badge gives you, **not** `maroofdev`. Screenshot the badge → `D10_01_badge.png`.

### Screenshots in your org (you)
- Agentforce Builder → NovaHome Service Agent → Canvas showing Order Inquiry + Warranty subagents → `D10_02_service_agent_builder.png`
- Preview: `Where is my order 00000100? My email is ava.patel@example.com` → `D10_03_order_inquiry_preview.png`
- Preview: `Is my fridge with serial NH-RF-1001 still under warranty?` → `D10_04_warranty_preview.png`
