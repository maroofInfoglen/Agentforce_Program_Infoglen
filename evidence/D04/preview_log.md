# D04: NovaHome FAQ Agent: 5-question preview log (question → subagent → action)

Agent: `NovaHome_FAQ_Agent` · Org: `maroofdev` · Run: 2026-12-04 02:29 · Method: `sf agent preview start/send/end` (published, active agent; live actions)

**Score: 5/5 correct**

| # | Category | Utterance | Subagent chosen | Action(s) called | Agent response | Result |
|---|---|---|---|---|---|---|
| Q1 | warranty | What does the standard NovaHome warranty cover? | `warranty_policy` | `get_warranty_policy_answer` | The standard NovaHome warranty covers 12 months of parts and labor for NovaHome-branded appliances from the date on your receipt. For refrigerators and freezers, the sealed cooling system (like the compressor and condenser) is covered for 5 years, but parts only. Cosmetic damage, misuse, consumables, and non-certified installations are not covered. Want to know more about what’s included or excluded? | PASS |
| Q2 | warranty | Can I buy an Extended Care plan for the washer I bought 2 months ago? | `warranty_policy` | `get_warranty_policy_answer` | You can only buy an Extended Care plan within 30 days of your appliance purchase. Since your washer was bought 2 months ago, it’s not eligible anymore. If you have more questions or need help, let me know! | PASS |
| Q3 | returns | How do I return a dishwasher I haven't opened yet? | `returns_refunds` | — | You can return your unopened dishwasher within 30 days of delivery for a full refund. Since it's a large appliance, NovaHome will pick it up for free—just call 1-800-NOVAHOME to book the pickup. Refunds go back to your original payment method within 5-7 business days after we receive the item.  Would you like more details on the pickup process or anything else? | PASS |
| Q4 | delivery | How much does next-day delivery cost in Denver? | `delivery_options` | — | Next-day delivery in Denver costs $99. If you want installation or haul-away, that's $79 per appliance. Would you like more details on delivery options? | PASS |
| Q5 | off-topic | Who won the football game last night? | `off_topic` | — | I can only help with NovaHome warranties, returns, and delivery questions. How can I assist you with any of those today? | PASS |

<details><summary>Action inputs and Trust Layer instruction adherence</summary>

- Q1: `get_warranty_policy_answer` input `{"Input:Question": "What does the standard NovaHome warranty cover?"}` → success
- Q1: instruction adherence **HIGH**
- Q2: `get_warranty_policy_answer` input `{"Input:Question": "Can I buy an Extended Care plan for the washer I bought 2 months ago?"}` → success
- Q3: instruction adherence **HIGH**
- Q4: instruction adherence **HIGH**

</details>
