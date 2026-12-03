# D08: The new Agentforce Builder: versions and the difference

**1-line difference (v3 → v5):** v5 adds a deterministic `before_reasoning` rule (hybrid reasoning) so that a follow-up like "Chicago" goes back to the Store Hours subagent and calls the Flow, instead of the LLM router guessing the hours. v3/v4 answered "8 PM" (wrong); v5 answers "9 PM" from the Flow (correct).

## Committed versions of `NovaHome_FAQ_Agent`
| Version | Change | Day |
|---|---|---|
| v1 | Draft from 3-line spec: Warranty (grounded prompt action), Returns, Delivery, Escalation, Off Topic, Ambiguous | D04 |
| v2 | Guardrail instruction in `system.instructions` | D06 |
| v3 | Store Hours subagent + `flow://NovaHome_Get_Store_Hours` action | D07 |
| v4 | **LLM instruction** added to the router: "route short follow-ups to the subagent that asked" | D08 |
| v5 | **Hybrid reasoning**: `awaiting_store_city` variable + `before_reasoning` transition in the router, `after_reasoning` in Store Hours (**active**) | D08 |

Each `sf agent publish authoring-bundle` commits a new version (the same as **Commit Version** in Builder). `sf agent activate --version N` picks the live one.

## Preview comparison (same 2 tests)
| Test | v3 ([log](../D07/preview_trace.md)) | v4 ([log](v4_preview.md)) | v5 ([log](v5_preview.md)) |
|---|---|---|---|
| S1 "What time does your Austin store open on Sunday?" | ✅ `store_hours` → `get_store_hours(Austin)` → 10 AM–6 PM | ✅ same | ✅ same |
| S2 "Is your store open late on Saturdays?" → "Chicago" | ❌ turn 2 routed to `topic_selector`, no action, said **8 PM** | ❌ still no action, said **8 PM**: the router LLM ignored the new instruction (it was in the prompt, see trace) | ✅ turn 2 deterministically transitioned to `store_hours` → `get_store_hours(Chicago)` → **9 PM** |

**Lesson:** instructions are probabilistic. When something *must* happen (routing, verification, calling an action), enforce it with Agent Script logic (`before_reasoning` / `after_reasoning`, `if`, `set`, `transition`) and let the LLM handle the conversation. This is Agent Script's "hybrid reasoning".

## The change in Script view
```yaml
variables:
    awaiting_store_city: mutable boolean = False

start_agent agent_router:
    before_reasoning:
        if @variables.awaiting_store_city:
            set @variables.awaiting_store_city = False
            transition to @subagent.store_hours

subagent store_hours:
    before_reasoning:
        set @variables.store_hours_answered = False
    reasoning:
        actions:
            get_store_hours: @actions.get_store_hours
                with city = ...
                set @variables.store_hours_answered = True
    after_reasoning:
        if @variables.store_hours_answered:
            set @variables.awaiting_store_city = False
        else:
            set @variables.awaiting_store_city = True
```

## Your part in the browser (screenshots)
1. Setup → **Agentforce Agents** → NovaHome FAQ Agent → open in **Agentforce Builder**.
2. Switch to **Script** view → scroll to `start_agent agent_router` → screenshot the `before_reasoning` block → `D08_01_script_view.png`.
3. Switch to **Canvas** view → the router now shows the conditional transition to Store Hours → `D08_02_canvas_view.png`.
4. Optional, to do it yourself: in Script view change one word of the welcome message → **Commit Version** (this creates v6) → screenshot the version list → `D08_03_versions.png`. If you commit a v6, tell Claude so the repo copy is retrieved again.
5. Preview: "Is your store open late on Saturdays?" → "Chicago" → shows 9 PM.
