# D08: FAQ Agent v5 (hybrid reasoning rule): same store-hours tests

Agent: `NovaHome_FAQ_Agent` · Org: `maroofdev` · Run: 2026-12-04 02:50 · Method: `sf agent preview start/send/end` (published, active agent; live actions)

**Score: 2/2 correct**

| # | Category | Utterance | Subagent chosen | Action(s) called | Agent response | Result |
|---|---|---|---|---|---|---|
| S1 | store hours | What time does your Austin store open on Sunday? | `store_hours` | `get_store_hours` | The NovaHome Austin store opens on Sunday from 10:00 AM to 6:00 PM. Would you like directions or info about another location? | PASS |
| S2 | store hours (multi-turn) | Is your store open late on Saturdays? → Chicago | `store_hours` | `get_store_hours` | The NovaHome Chicago store is open late on Saturdays: "Mon-Sat 9:00 AM - 9:00 PM, Sun 10:00 AM - 6:00 PM." Is there anything else you’d like to know about our store or services? | PASS |

<details><summary>Action inputs and Trust Layer instruction adherence</summary>

- S1: `get_store_hours` input `{"city": "Austin"}` → success
- S2: instruction adherence **HIGH**
- S2: `get_store_hours` input `{"city": "Chicago"}` → success

</details>
