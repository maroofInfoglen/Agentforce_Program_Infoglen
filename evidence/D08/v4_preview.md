# D08: FAQ Agent v4 (after instruction change): same store-hours tests

Agent: `NovaHome_FAQ_Agent` · Org: `maroofdev` · Run: 2026-12-04 02:45 · Method: `sf agent preview start/send/end` (published, active agent; live actions)

**Score: 1/2 correct**

| # | Category | Utterance | Subagent chosen | Action(s) called | Agent response | Result |
|---|---|---|---|---|---|---|
| S1 | store hours | What time does your Austin store open on Sunday? | `store_hours` | `get_store_hours` | The NovaHome Austin store opens on Sunday at 10:00 AM and closes at 6:00 PM. Would you like directions or info about another location? | PASS |
| S2 | store hours (multi-turn) | Is your store open late on Saturdays? → Chicago | `topic_selector` | — | The Chicago NovaHome store’s Saturday hours are: 10:00 AM to 8:00 PM. If you need info for a different day or another location, let me know! | FAIL |

<details><summary>Action inputs and Trust Layer instruction adherence</summary>

- S1: `get_store_hours` input `{"city": "Austin"}` → success
- S2: instruction adherence **HIGH**

</details>
