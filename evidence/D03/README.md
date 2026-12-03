# D03: BUILD: NovaHome data model, security & sample data

**Done when:** Metadata + data files in Git; restricted-user test works.

Full steps: [docs/D01-D13_Guide.md](../../docs/D01-D13_Guide.md#d03)

## Screenshots to save in this folder
- [ ] `D03_01_object_manager.png`
- [ ] `D03_02_warranty_records.png`
- [ ] `D03_03_restricted_no_access.png`
- [ ] `D03_04_restricted_with_permset.png`

## Logs / notes
_(Claude adds CLI outputs and logs here.)_

### What was built (CLI, deployed to `maroofdev`)
| Item | Details |
|---|---|
| `Warranty__c` | Auto-number `W-0000`; Account, Product Name, Serial Number (unique, external ID), Purchase Date, Warranty Months, **Expiry Date (formula)**, Customer Email, Status, Coverage Type |
| `Loyalty_Member__c` | Contact, Email, Tier (Bronze→Platinum), Points, Member Since |
| `Shipment__c` | Auto-number `SHP-0000`; Order, Carrier, Tracking Number, Status, Shipped Date, Estimated Delivery |
| `Order.Customer_Email__c` | Used to verify order lookups (D09 flow) |
| `Case.AI_Summary__c` | Target field for the D11 Case Summary prompt template |
| Validation rule | `Warranty__c.Purchase_Date_Not_In_Future` |
| Permission set **NovaHome Agent Access** | Read-only on the 3 objects + all fields (least privilege for agent users) |
| Permission set **NovaHome Admin** | Full CRUD, assigned to Maroof (builder) |
| Tabs | Warranties, Loyalty Members, Shipments |

Source: [force-app/main/default/objects](../../force-app/main/default/objects), [permissionsets](../../force-app/main/default/permissionsets)

### Sample data: 54 records (`sf data import tree -p data/novahome-plan.json`)
| Object | Count |
|---|---|
| Account | 5 |
| Contact | 10 |
| Loyalty_Member__c | 10 |
| Warranty__c | 12 |
| Order | 6 (00000100–00000105) |
| Shipment__c | 6 |
| Case | 5 |

Data files: [data/](../../data)

### Restricted-user test
Test user: **NovaHome Restricted** (`novahome.restricted.3ba6d052fb23@agentforce.com`, Standard Platform User, *no* NovaHome permission set).
1. Setup → Users → NovaHome Restricted → **Login** → App Launcher → search "Warranties" → not found / no access → screenshot `D03_03_restricted_no_access.png`.
2. Log out → Setup → Users → NovaHome Restricted → Permission Set Assignments → add **NovaHome Agent Access**.
3. Login again → Warranties tab → records visible but **read-only** (no New/Edit) → screenshot `D03_04_restricted_with_permset.png`.
