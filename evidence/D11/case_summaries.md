# D11: Case Summary (Field Generation prompt template): results

**Template:** `Case_Summary` (type *Field Generation*, `einstein_gpt__fieldCompletion`), bound to field `Case.AI_Summary__c` · [source](../../force-app/main/default/genAiPromptTemplates/Case_Summary.genAiPromptTemplate-meta.xml)
**Grounding:** Case Number, Subject, Description, Status, Priority, Origin, Account Name (merge fields `{!$Input:Case.*}`).
**Guardrails in the prompt:** use only the case data, fixed 4-line format, at most 80 words, "Not provided" when the serial number is missing.

Generated 2026-12-04 through the Einstein Generations API and saved to `AI_Summary__c` on each Case:

## Case 00001026: Refrigerator not cooling (Priority: High)
```
Issue: Refrigerator section of NovaChill RF-900 is not cooling, while the freezer is functioning.  
Customer impact: Food is spoiling; technician needed urgently due to high priority.  
Product / serial: NovaChill RF-900, serial NH-RF-1001.  
Recommended next step: Schedule an urgent technician visit to diagnose and resolve the issue.
```

## Case 00001027: Dishwasher leaving residue (Priority: Medium)
```
Issue: Dishwasher leaves a white film on glasses after every cycle.  
Customer impact: Medium priority; customer seeks resolution for consistent residue issue.  
Product / serial: NovaClean DW-300; serial number not provided.  
Recommended next step: Provide guidance on resolving residue issue or schedule a service visit under the extended warranty.
```

## Case 00001028: Delivery delayed - order still not here (Priority: Medium)
```
Issue: Delivery of dryer order delayed according to tracking.  
Customer impact: Customer took a day off work and seeks confirmation of a new delivery date.  
Product / serial: Not provided.  
Recommended next step: Confirm the updated delivery date and inform the customer promptly.
```

## Template types (for the quiz)
| Type | Use |
|---|---|
| Sales Email | Drafts an email for a contact or lead |
| Field Generation | Fills one field on a record page (this one) |
| Record Summary | Summarizes a record for the Agentforce panel / agent action |
| Flex | Free-form, up to 5 inputs of any type; used in Flows, Apex and agent actions (D02) |

## Put it on the Case page (you, about 5 min)
1. Open any Case → gear icon → **Edit Page**.
2. Select the Details/Record Detail component → **Upgrade Now** (Dynamic Forms) → Finish.
3. Drag **AI Summary** into a field section → in its properties, choose **Prompt Template: Case Summary**.
4. **Save** → **Activate** → *Assign as Org Default* → Save.
5. On cases 00001026, 00001027, 00001028: click the sparkle icon in **AI Summary** → it regenerates → **Use** → Save. Screenshot each (`D11_02_case1.png` … `D11_04_case3.png`).
6. Setup → **Prompt Builder** → Case Summary → screenshot (`D11_01_template.png`).
