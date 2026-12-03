# D02 Grounding Lab: Ungrounded vs Grounded Flex Prompt

**Org:** `maroofdev` · **Run:** 2026-12-04 via Einstein Generations API (`/einstein/prompt-templates/{name}/generations`) · **Model:** `sfdc_ai__DefaultGPT4Omni`

**Question (same for both):**
> What is NovaHome's warranty policy? My fridge compressor died after 3 years - is it covered?

| | Template | Source |
|---|---|---|
| A | `NovaHome_Warranty_Ungrounded` | [xml](../../force-app/main/default/genAiPromptTemplates/NovaHome_Warranty_Ungrounded.genAiPromptTemplate-meta.xml) |
| B | `NovaHome_Warranty_Grounded` (includes the NovaHome Warranty Policy v2026.1 text) | [xml](../../force-app/main/default/genAiPromptTemplates/NovaHome_Warranty_Grounded.genAiPromptTemplate-meta.xml) |

## Output A: Ungrounded
> Thank you for reaching out. NovaHome's warranty policy typically covers appliances for one year from the date of purchase, but specific coverage may vary depending on the product and any extended warranties purchased. A fridge compressor may not be covered after three years unless an extended warranty applies. We recommend reviewing your purchase receipt or warranty documentation for details. If you need further assistance, please contact us with your purchase information.

## Output B: Grounded
> NovaHome offers a standard 12-month warranty for parts and labor on all NovaHome-branded appliances, starting from the purchase date on the receipt. For refrigerators and freezers, the sealed cooling system, including the compressor, is covered for 5 years for parts only. Since your fridge compressor failed after 3 years, the part is covered under the sealed cooling system policy, but labor costs would not be included.
>
> To proceed, you would need to open a claim with the appliance's serial number and receipt. A technician visit will be scheduled within 3 business days.

## Comparison
| Check | Ungrounded | Grounded |
|---|---|---|
| Correct answer for a 3-year-old compressor | **Wrong.** Says "may not be covered" | **Correct.** Covered (parts only, 5-year sealed-system rule) |
| Uses company-specific terms | No, generic "typically…" language | Yes: 12 months, 5-year sealed system, 3-business-day visit |
| Tells the customer the next step | Vague ("contact us") | Specific (open claim with serial number + receipt) |
| Hallucination risk | High: the model guesses an industry-average policy | Low: the answer is limited to the supplied policy, with a "connect a specialist" fallback |

**Takeaway:** an LLM without grounding fills gaps with plausible-sounding generic text. That's hallucination, and here it would have wrongly denied a valid claim. Grounding (here, static policy text; later, record fields, Flow/Apex and Data 360 retrievers) gives the model the facts, plus an instruction to answer only from them.

## Screenshots (you)
- `D02_06_ungrounded_preview.png`: Prompt Builder → NovaHome Warranty - Ungrounded → Preview with the same question.
- `D02_07_grounded_preview.png`: Prompt Builder → NovaHome Warranty - Grounded → Preview.
