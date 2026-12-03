# D07: Store Hours subagent + Flow action: preview and trace

Agent: `NovaHome_FAQ_Agent` · Org: `maroofdev` · Run: 2026-12-04 02:42 · Method: `sf agent preview start/send/end` (published, active agent; live actions)

**Score: 1/2 correct**

| # | Category | Utterance | Subagent chosen | Action(s) called | Agent response | Result |
|---|---|---|---|---|---|---|
| S1 | store hours | What time does your Austin store open on Sunday? | `store_hours` | `get_store_hours` | The NovaHome Austin store opens at 10:00 AM on Sunday and closes at 6:00 PM. Would you like the address or info for another day? | PASS |
| S2 | store hours (multi-turn) | Is your store open late on Saturdays? → Chicago | `topic_selector` | — | The Chicago NovaHome store is open until 8 PM on Saturdays. Would you like the full address or info for another day? | FAIL |

<details><summary>Action inputs and Trust Layer instruction adherence</summary>

- S1: `get_store_hours` input `{"city": "Austin"}` → success
- S2: instruction adherence **HIGH**
- S2: instruction adherence **HIGH**

</details>
