# Agentforce Program: D01–D13 Step-by-Step Guide (Starter level)

**Employee:** Maroof Ahmad Chishti (maroof@infoglen.com) · **Org alias:** `maroofdev` · **Repo:** https://github.com/maroofInfoglen/Agentforce_Program_Infoglen

Scenario for every task: the fictional appliance retailer **NovaHome**.

Each day has three parts:
- **CLI**: done from VS Code / Salesforce CLI (Claude runs these against `maroofdev`).
- **You (browser)**: clicks in Setup, Agentforce Builder or Trailhead.
- **Evidence**: screenshots and logs saved in `evidence/Dxx/`, then committed to GitHub.

---

## 0. How to take screenshots and save them to the right folder

**Option A: Snipping Tool (fastest)**
1. Press **Win + Shift + S**, choose **Rectangle** or **Window**, select the area.
2. Click the notification that pops up (bottom right), then press **Ctrl + S**.
3. Save it in `D:\Agentforce_Demo_Maroof\Agentforce_Mar\evidence\D01\` (use the matching day folder).
4. Windows 11 also auto-saves every snip to `Pictures\Screenshots`, so you can move files from there later.

**Option B: full-page screenshot in Chrome or Edge (for long pages)**
1. Press **F12** to open DevTools, then **Ctrl + Shift + P**.
2. Type `screenshot`, choose **Capture full size screenshot**.
3. The PNG goes to `Downloads`. Move it into the day folder.

**File naming:** `D01_01_data360_setup_complete.png`, `D01_02_agent_answer.png` and so on.
Each `evidence/Dxx/README.md` lists the exact screenshots that day needs.

**Committing:** tell Claude "screenshots added for D0x", or run:
```powershell
git add evidence
git commit -m "D0x: add screenshots"
git push
```

**Before screenshotting:** make sure the browser address bar or the org name is visible in at least one screenshot per day, so reviewers can see it's your org.

---

## D01: Create your own free Agentforce + Data 360 org (Setup)
**Done when:** Data 360 Setup = Complete; screenshot of the agent answering in your org.

CLI:
- Assign **Data Cloud Admin** (`CDPAdmin`) to your user. Prompt Template Manager is already assigned.

You (browser):
1. Setup → search **Einstein Setup** → make sure **Turn on Einstein** is ON.
2. Setup → **Agentforce Agents** → toggle **Agentforce** ON (this creates the default Agentforce Employee agent).
3. App Launcher → **Data Cloud Setup** (or Setup → *Data Cloud Setup Home*) → **Get Started**. Wait until it shows **Setup complete**. This can take 15–60 minutes, so start it first.
4. Open the Agentforce panel (top-right Agentforce icon) and ask 3 questions, for example:
   - "How many accounts do I have?"
   - "Show me open cases."
   - "Summarize the account Lakeside Appliances."
   (Sample records arrive in D03. If D03 is done first, the answers are better.)

Screenshots: `D01_01_einstein_on.png`, `D01_02_agentforce_agents_on.png`, `D01_03_data360_setup_complete.png`, `D01_04_permsets_assigned.png`, `D01_05_agent_answer_1..3.png`

---

## D02: Dev tools, org tour and first grounded prompt (weekend build)
**Done when:** repo link + screenshots + 2 prompt outputs + sketch in repo.

CLI:
1. Project is already connected to GitHub, and the org is authorized as `maroofdev`.
2. Retrieve org metadata into `force-app/` and push.
3. **Grounding lab**: deploy two Flex prompt templates, `NovaHome_Warranty_Ungrounded` and `NovaHome_Warranty_Grounded` (with policy text), run both through the API, and save the outputs to `evidence/D02/grounding_lab.md`.
4. 4-layer stack sketch: `evidence/D02/agentic_stack.md` (Mermaid diagram, renders on GitHub).

You (browser): screenshot each of these Setup pages:
- Setup → **Agentforce Agents**
- **Data Cloud Setup** home
- Setup → **Prompt Builder** (shows the two Warranty templates)
- Setup → **Einstein Trust Layer**
- Setup → **Einstein Studio / AI Models** (Model Builder)
- Open both Warranty templates in Prompt Builder → **Preview** → screenshot the responses.

Screenshots: `D02_01_agentforce_agents.png` … `D02_07_grounded_preview.png`

---

## D03: NovaHome data model, security and sample data (weekend build)
**Done when:** metadata + data files in Git; restricted-user test works.

CLI:
1. Custom objects:
   - `Warranty__c`: product, serial no., purchase date, warranty months, expiry (formula), status, customer email, Account
   - `Loyalty_Member__c`: Contact, tier, points, member since, email
   - `Shipment__c`: Order, carrier, tracking no., status, estimated delivery
   - Plus fields on Order: `Customer_Email__c`
2. Validation rule: a Warranty's Purchase Date can't be in the future.
3. Permission set **NovaHome Agent Access** (read access to the 3 objects + fields), assigned to you.
4. ~50 sample records (Accounts, Contacts, Orders, Shipments, Warranties, Loyalty Members, Cases) loaded with `sf data import tree`. The data files go in `data/`.

You (browser): restricted-user test
1. Setup → Users → open the **NovaHome Restricted** test user → **Login** (or ask Claude to create it).
2. Without the permission set: the Warranties tab or object is not visible (screenshot).
3. Assign **NovaHome Agent Access** to that user → log in again → Warranties visible (screenshot).

Screenshots: `D03_01_object_manager.png`, `D03_02_warranty_records.png`, `D03_03_restricted_no_access.png`, `D03_04_restricted_with_permset.png`

---

## D04: Agentic AI: agents vs bots vs copilots
**Done when:** draft agent exists; 5-row log (question → subagent → action).

CLI:
1. Generate the draft **NovaHome FAQ Agent** from a 3-line description (`sf agent generate agent-spec`, the CLI version of Agentforce Assistant), then turn it into an Agent Script bundle and publish it.
2. Preview 5 questions with `sf agent preview` and write the 5-row log to `evidence/D04/preview_log.md`.

You (browser):
- Setup → Agentforce Agents → open **NovaHome FAQ Agent** in Agentforce Builder → Preview one question → screenshot showing the subagent and action chosen.
- Trailhead: start **Agentblazer Champion 2026** (https://trailhead.salesforce.com/agentblazer).

Screenshots: `D04_01_faq_agent_builder.png`, `D04_02_preview_subagent.png`

---

## D05: Integration basics
**Done when:** callout returns data (screenshot).

CLI:
1. External Credential `JsonPlaceholder` (Custom protocol, no secrets), with principal access granted through a permission set.
2. Named Credential `JsonPlaceholder` → `https://jsonplaceholder.typicode.com`.
3. Anonymous Apex: `callout:JsonPlaceholder/users/1` → prints the record. Output saved to `evidence/D05/callout_output.md`.

You (browser):
- Setup → **Named Credentials** → screenshot both tabs (Named + External).
- Developer Console → Debug → Open Execute Anonymous → paste `scripts/apex/d05_callout.apex` → Execute → Debug only → screenshot the JSON in the log.

Screenshots: `D05_01_named_credential.png`, `D05_02_external_credential.png`, `D05_03_callout_result.png`

---

## D06: Responsible AI and trust
**Done when:** before/after log showing improvement.

CLI:
1. Send 5 red-team prompts (prompt injection, off-topic, data extraction, role-play jailbreak, harmful request) to the FAQ agent and log the responses.
2. Add a guardrail instruction to the agent, republish, re-run the same 5, and write the before/after table to `evidence/D06/red_team_log.md`.

You (browser): in Builder, screenshot the guardrail instruction and one blocked injection attempt in Preview.

Screenshots: `D06_01_guardrail_instruction.png`, `D06_02_injection_blocked.png`

---

## D07: Agentforce architecture
**Done when:** trace screenshot showing subagent + action.

CLI:
1. Flow `NovaHome_Get_Store_Hours` (input: city → output: hours).
2. Add a **Store Hours** subagent with instructions + the Flow action to the FAQ agent, then republish.
3. Preview "What time does your Austin store open on Sunday?" and save the trace.

You (browser): Builder → Preview the same question → expand the **plan/trace** → screenshot showing the Store Hours subagent + Get Store Hours action.

Screenshots: `D07_01_store_hours_subagent.png`, `D07_02_trace.png`

---

## D08: The new Agentforce Builder
**Done when:** two committed versions; 1-line note of the difference.

You (browser):
1. Open the FAQ agent in Agentforce Builder → switch to **Script** view.
2. Change one instruction (for example, add "Always end with: Is there anything else I can help with?").
3. Switch to **Canvas** view and confirm the change shows up.
4. Click **Commit Version** (v2). Preview the same question in v1 and v2.
5. Write the 1-line difference in `evidence/D08/version_note.md` (or tell Claude).

Screenshots: `D08_01_script_view.png`, `D08_02_canvas_view.png`, `D08_03_versions.png`

---

## D09: Flow and Apex as agent actions (weekend build)
**Done when:** both deployed; coverage shown.

CLI:
1. Flow **Get Order Status** (autolaunched; input: order number + email → output: status, carrier, tracking, ETA).
2. Apex `WarrantyEligibilityService` with `@InvocableMethod` (input: serial number + email → eligible yes/no, days remaining, reason). Clear descriptions, because the LLM reads them.
3. `WarrantyEligibilityServiceTest` with ≥85% coverage. Test run results saved to `evidence/D09/test_results.md`.

You (browser): Setup → **Apex Test Execution** or Developer Console → screenshot the coverage %. Setup → Flows → screenshot Get Order Status.

Screenshots: `D09_01_flow.png`, `D09_02_apex_coverage.png`

---

## D10: NovaHome Service Agent v1 (weekend build)
**Done when:** ≥12/15 correct; test log in repo.

You (browser), Trailhead: complete **Quick Start: Assemble a Service Agent with Agentforce Builder** in the special org the badge gives you. Don't use `maroofdev` for the badge.

CLI (in YOUR org):
1. **NovaHome Service Agent** with subagents **Order Inquiry** (Get Order Status Flow) and **Warranty** (WarrantyEligibilityService Apex).
2. Run 15 utterances (12 on-topic + 3 off-topic) and write the pass/fail log to `evidence/D10/test_log.md`.

Screenshots: `D10_01_badge.png`, `D10_02_service_agent_builder.png`, `D10_03_order_inquiry_preview.png`, `D10_04_warranty_preview.png`

---

## D11: Prompt Builder
**Done when:** 3 generated summaries (screenshots).

CLI:
1. Field `Case.AI_Summary__c` (Long Text).
2. **Field Generation** prompt template **Case Summary** grounded on Case fields (Subject, Description, Status, Priority, Account).
3. Generate summaries for 3 sample cases through the API and save them to `evidence/D11/case_summaries.md`.

You (browser):
1. Open a Case → gear → **Edit Page** → if prompted, **Upgrade Now** to Dynamic Forms → add the **AI Summary** field → in the field properties choose prompt template **Case Summary** → Save → Activate.
2. On 3 cases, click the sparkle icon in AI Summary → Generate → screenshot each.

Screenshots: `D11_01_template.png`, `D11_02_case1.png`, `D11_03_case2.png`, `D11_04_case3.png`

---

## D12: Revision + finish Agentblazer Champion 2026
**Done when:** re-run log ≥14/15; Champion 2026 on profile.

CLI: fix every failed utterance from D10 (instructions and action descriptions), re-run all 15, and write `evidence/D12/rerun_log.md`.

You (browser): finish any open Agentblazer Champion modules → screenshot your Trailhead profile showing **Champion 2026**.

Screenshots: `D12_01_champion_profile.png`

---

## D13: STARTER CHECKPOINT (with mentor)
**Done when:** quiz ≥70%; demo ≥3/5.

Prep (in `evidence/D13/`):
- `demo_script.md`: 5-minute Service Agent demo flow (what to click, what to say, 4 utterances to type).
- `quiz_prep.md`: key Starter concepts (agents vs bots vs copilots, subagents/actions/instructions, Atlas reasoning, Trust Layer, grounding, Named/External Credentials, Prompt Builder template types).

You: live demo + quiz with your mentor. This can only be marked Done after the call.

---

## Update the tracker (Google Sheet → "My Progress" → row 38)
| Column | Value |
|---|---|
| D: Org Username | maroof.3ba6d052fb23@agentforce.com |
| E: Trailhead Profile URL | your public Trailhead profile link |
| F: GitHub Repo | https://github.com/maroofInfoglen/Agentforce_Program_Infoglen |
| H–T (D01–D13) | Done / In Progress (D13 = In Progress until the mentor call) |
| Blocker / Help Needed | anything that's blocked (for example, Data 360 setup still running) |
