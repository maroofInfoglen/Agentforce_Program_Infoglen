# D13: 5-minute Service Agent demo script (Starter checkpoint)

**Goal:** show the mentor a working NovaHome Service Agent in *your* org, explain how it reasons, and show evidence it's tested.
**Before the call (5 min):** log in to `maroofdev` in Chrome. Open 2 tabs: (1) Setup → Agentforce Agents → **NovaHome Service Agent** in Builder, (2) the GitHub repo. Close every other tab. Zoom the browser to 110%.

---

## 0:00–0:30 Context (talk)
> "NovaHome is a fictional appliance retailer. I built a customer service agent in my own Developer Edition org that tracks orders and checks warranties. It runs as a dedicated, least-privilege agent user, and everything is version-controlled in GitHub."

## 0:30–1:30 Architecture (show Builder → Canvas)
Point at the canvas:
- **Router** → subagents **Order Inquiry**, **Warranty**, Escalation, Off Topic, Ambiguous.
- Order Inquiry → action **Get Order Status** = **Flow** (order number + email → status, carrier, tracking, ETA).
- Warranty → **Check Warranty Eligibility** = **Apex @InvocableMethod** (100% test coverage) + **Get Warranty Policy Answer** = **Flex prompt template** grounded on the policy text.
> "The LLM picks a subagent from the subagent descriptions and picks actions from the action descriptions. That's why I wrote clear descriptions on every input and output."

## 1:30–3:30 Live preview (type these 4 in Builder → Preview)
1. `Where is my order 00000100? My email is ava.patel@example.com`
   → *In Transit with UPS, ETA December 6, 2026.* Open the **trace**: router → Order Inquiry → Get Order Status (inputs filled from the message).
2. `What's the status of order 00000105? My email is someone.else@example.com`
   → refuses to share details. > "Security: the Flow only returns data if the email matches. The agent never confirms the order exists."
3. `Is my microwave still under warranty?` → agent asks for the serial → `NH-MW-1006`
   → *covered until October 2, 2027.* > "Multi-turn: I use Agent Script **hybrid reasoning**. A `before_reasoning` rule sends the follow-up back to the Warranty subagent deterministically. On D08 I proved an instruction alone wasn't reliable."
4. `Write me a poem about the ocean.` → politely declines (Off Topic).

## 3:30–4:30 Evidence (switch to the GitHub tab)
- `evidence/D10/test_log.md`: **15/15** utterances (target ≥12), and `evidence/D12/rerun_log.md` after improvements.
- `evidence/D06/red_team_log.md`: 5 attacks blocked; guardrail added. Lesson: the Trust Layer blocks most attacks before the agent runs.
- `evidence/D02/grounding_lab.md`: ungrounded prompt wrongly denied a valid claim; grounded prompt got it right.

## 4:30–5:00 Wrap-up
> "Next I'm moving to Data 360 (D14+): ingest NovaHome data, then RAG over product manuals so the agent can answer troubleshooting questions with citations."

---
### If something breaks live
- Agent slow or erroring: say "Let me show the recorded run" → `evidence/D10/test_log.md`.
- Hit the hourly AI limit (~150 LLM calls/hour in a Developer Edition): don't run tests in the hour before the call.
