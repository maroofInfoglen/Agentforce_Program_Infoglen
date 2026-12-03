# D09: Flow and Apex as agent actions: results

## Apex `WarrantyEligibilityService` (@InvocableMethod "Check Warranty Eligibility")
- Source: [WarrantyEligibilityService.cls](../../force-app/main/default/classes/WarrantyEligibilityService.cls) · Tests: [WarrantyEligibilityServiceTest.cls](../../force-app/main/default/classes/WarrantyEligibilityServiceTest.cls)
- Bulk-safe (one SOQL query for all requests), `WITH USER_MODE` (respects the running user's object and field access, which matters for agents).
- Every input and output has a label + description, because the agent's LLM reads them to decide when to call the action and what to pass.
- Doesn't reveal warranty details when the email doesn't match the registered owner.

`sf apex run test -n WarrantyEligibilityServiceTest --code-coverage` (2026-12-04):
| Metric | Result |
|---|---|
| Tests ran | 8 |
| Pass rate | **100%** |
| `WarrantyEligibilityService` coverage | **100%** (target ≥ 85%) |

Test cases: active → eligible · expired → not eligible · claimed · void · unknown serial · email mismatch hides details · blank serial / null request · bulk of 3 in order.

## Flow `Get Order Status` (`NovaHome_Get_Order_Status`, autolaunched)
Inputs: `orderNumber`, `customerEmail` → Outputs: `found`, `orderStatus`, `shipmentStatus`, `carrier`, `trackingNumber`, `estimatedDelivery`, `message`.
Logic: Get Order → found? → email matches (case-insensitive)? → Get latest Shipment → shipment exists? → assign outputs.

Invoked through REST `/actions/custom/flow/NovaHome_Get_Order_Status`:
| Input | Output `message` |
|---|---|
| 00000100 + ava.patel@example.com | Order 00000100 is In Transit with UPS (tracking number 1Z999AA10123456784). Estimated delivery: 2026-12-06. |
| 00000102 + emma.johnson@example.com | Order 00000102 is Processing with NovaHome Fleet (tracking number NHF-55821). Estimated delivery: 2026-12-10. |
| 00000100 + wrong@example.com | No order was found with that order number and email address. Please check both and try again. |

## Flow `Get Store Hours` (`NovaHome_Get_Store_Hours`, used in D07)
| Input | Output `storeHours` |
|---|---|
| Austin | NovaHome Austin (2100 S Lamar Blvd): Mon-Sat 9:00 AM - 9:00 PM, Sun 10:00 AM - 6:00 PM. |
| boston | NovaHome does not have a store in that city yet. Our stores are in Austin, Seattle, Denver, Miami and Chicago… |

## Screenshots (you)
- Setup → Flows → **Get Order Status** → open in Flow Builder → `D09_01_flow.png`. You can also click **Debug**, enter `00000100` / `ava.patel@example.com` and screenshot the output.
- Setup → **Apex Test Execution** → Select Tests → WarrantyEligibilityServiceTest → Run, then Setup → **Apex Classes** → *Estimate your organization's code coverage* / Developer Console → Tests tab → Overall Code Coverage → `D09_02_apex_coverage.png`
