# D12: Revision + finish Agentblazer Champion 2026

**Done when:** Re-run log >=14/15; Champion 2026 on profile.

Full steps: [docs/D01-D13_Guide.md](../../docs/D01-D13_Guide.md#d12)

## Screenshots to save in this folder
- [ ] `D12_01_champion_profile.png`

## Logs / notes
_(Claude adds CLI outputs and logs here.)_

### D10 → D12 revision (CLI)
D10 had **no failed utterances** (15/15), so the revision targeted the two quality issues found when reading the replies by hand:

| Issue in v1 (D10) | Fix in Service Agent v2 (system instruction) | Re-run result |
|---|---|---|
| Inconsistent date formats: "December 6, 2026" vs "2026-11-26" vs "2/1/2025" | "Always write dates as Month D, YYYY" | ✅ **Fixed in all 15**: e.g. U03 "November 26, 2026", U08 "February 1, 2025" |
| Repeated the customer's email back (U02, U03): unnecessary PII in the reply | "Never repeat the customer's email address back" | ⚠️ Improved 2 → 1 (U02 still echoes it). Next step: enforce it deterministically, e.g. a Trust Layer masking rule on email (D16) instead of relying on an instruction |

### Re-run: **15/15 correct** (target ≥ 14/15) → [rerun_log.md](rerun_log.md)
Same 15 utterances ([tests/agent/d10_service_cases.json](../../tests/agent/d10_service_cases.json)) on Service Agent **v2** (active).

### Trailhead (you)
Finish the remaining **Agentblazer Champion 2026** modules (https://trailhead.salesforce.com/agentblazer) → screenshot your profile showing Champion 2026 → `D12_01_champion_profile.png`.
