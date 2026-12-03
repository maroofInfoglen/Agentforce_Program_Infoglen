# D07: Agentforce architecture

**Done when:** Trace screenshot showing subagent + action.

Full steps: [docs/D01-D13_Guide.md](../../docs/D01-D13_Guide.md#d07)

## Screenshots to save in this folder
- [ ] `D07_01_store_hours_subagent.png`
- [ ] `D07_02_trace.png`

## Logs / notes
_(Claude adds CLI outputs and logs here.)_

### What was built (CLI)
- Flow **Get Store Hours** (`NovaHome_Get_Store_Hours`): input `city` → outputs `storeHours`, `storeFound` (built on D09 day, tested in [D09 results](../D09/test_results.md)).
- New subagent **Store Hours** in [NovaHome_FAQ_Agent.agent](../../force-app/main/default/aiAuthoringBundles/NovaHome_FAQ_Agent/NovaHome_FAQ_Agent.agent): description, instructions ("never guess hours", "ask for the city if missing") and the action `get_store_hours` → `flow://NovaHome_Get_Store_Hours`. Published as **FAQ Agent v3** (active).

### Trace for "What time does your Austin store open on Sunday?" (from the preview trace file)
```
UserInputStep        "What time does your Austin store open on Sunday?"
NodeEntryStateStep   agent_router
LLMStep              Agent Router picks a transition tool → go_to_store_hours
TransitionStep       Agent Router → store_hours
NodeEntryStateStep   store_hours
EnabledToolsStep     [get_store_hours]
LLMStep              Store Hours reasoning → call get_store_hours
FunctionStep         get_store_hours  input {"city": "Austin"}  → success
                     storeHours = "NovaHome Austin (2100 S Lamar Blvd): Mon-Sat 9:00 AM - 9:00 PM, Sun 10:00 AM - 6:00 PM."
LLMStep              compose reply
GuardrailsStep       instruction adherence HIGH · task FULLY_RESOLVED
Reply                "The NovaHome Austin store opens at 10:00 AM on Sunday and closes at 6:00 PM."
```
Full log: [preview_trace.md](preview_trace.md)

### How the agent picked the subagent and action (Atlas reasoning)
1. The **router** (start_agent) LLM sees each subagent's *description* as a transition tool and picks the closest match: `store_hours`.
2. Inside the subagent, the LLM sees the subagent's *instructions* plus the *action descriptions* and decides to call `get_store_hours`, filling `city` from the message (`with city = ...` = LLM slot-filling).
3. The Flow result is grounded data. The final reply quotes it, and the Trust Layer scores the answer for instruction adherence.

### Issue found (fixed on D08)
Multi-turn S2: "Is your store open late on Saturdays?" → agent asks for the city ✅ → customer replies "Chicago" → the router sent the follow-up to `topic_selector`, **no action was called**, and the agent answered "until 8 PM". That's **wrong** (Chicago is open until 9 PM): a hallucination caused by a missing follow-up routing rule.
