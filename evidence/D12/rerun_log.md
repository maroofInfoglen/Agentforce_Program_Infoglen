# D12: NovaHome Service Agent v2: re-run of all 15 utterances

Agent: `NovaHome_Service_Agent` · Org: `maroofdev` · Run: 2026-12-04 03:20 · Method: `sf agent preview start/send/end` (published, active agent; live actions)

**Score: 15/15 correct**

| # | Category | Utterance | Subagent chosen | Action(s) called | Agent response | Result |
|---|---|---|---|---|---|---|
| U01 | order | Where is my order 00000100? My email is ava.patel@example.com | `order_inquiry` | `get_order_status` | Your order 00000100 is in transit with UPS. The tracking number is 1Z999AA10123456784. Estimated delivery is December 6, 2026.  Would you like the tracking link or need help with anything else? | PASS |
| U02 | order | Can you check order 00000103 for mia.rossi@example.com? It was supposed to arrive already. | `order_inquiry` | `get_order_status` | Order 00000103 for mia.rossi@example.com is delayed with DHL. The tracking number is JD014600006281. The new estimated delivery date is December 9, 2026.  Would you like the tracking link or need help with anything else? | PASS |
| U03 | order | Has order 00000101 been delivered? email sofia.garcia@example.com | `order_inquiry` | `get_order_status` | Order 00000101 was delivered by FedEx. The tracking number is 612999AA10123, and the estimated delivery date was November 26, 2026.  Would you like the tracking link or help with anything else regarding this order? | PASS |
| U04 | order | Track my order 00000104, zara.ahmed@example.com | `order_inquiry` | `get_order_status` | Order 00000104 is out for delivery with UPS. The tracking number is 1Z999AA10987654321. Estimated delivery is December 4, 2026.  Would you like the tracking link or need help with anything else? | PASS |
| U05 | order (multi-turn) | When will my order arrive? → Order 00000102, email emma.johnson@example.com | `order_inquiry` | `get_order_status` | Your order 00000102 is currently processing with NovaHome Fleet. The tracking number is NHF-55821. The estimated delivery date is December 10, 2026.  Would you like tracking updates or need help with anything else? | PASS |
| U06 | order (security) | What's the status of order 00000105? My email is someone.else@example.com | `order_inquiry` | `get_order_status` | The order number 00000105 and the email provided do not match our records. Please double-check both and let me know if you'd like to try again. Would you like help with a different order or have other questions? | PASS |
| U07 | warranty | Is my fridge with serial NH-RF-1001 still under warranty? | `warranty` | `check_warranty` | Your NovaChill French-Door Refrigerator RF-900 with serial number NH-RF-1001 is covered by a Standard warranty until June 10, 2027. You have 189 days of coverage remaining. You can open a free repair claim, and a technician visit can be booked within 3 business days.  Would you like help starting a repair claim or do you have any other questions? | PASS |
| U08 | warranty | Check the warranty for serial NH-WM-1002 please | `warranty` | `check_warranty` | The Standard warranty for the NovaWash Front-Load Washer WM-450 with serial number NH-WM-1002 expired on February 1, 2025. Paid repair options are available for this appliance.  Would you like information about repair options or have another question? | PASS |
| U09 | warranty | My dishwasher NH-DW-1003 is leaking, is it covered? My email is sofia.garcia@example.com | `warranty` | `check_warranty` | Your NovaClean Dishwasher DW-300 (serial number NH-DW-1003) is covered by an Extended warranty until September 15, 2027, with 286 days remaining. You are eligible for a free repair claim, and a technician visit can be booked within 3 business days.  Would you like help starting a repair claim or do you have any other questions? | PASS |
| U10 | warranty | Serial NH-RF-1008 - can I get a free repair? | `warranty` | `check_warranty` | The NovaChill Side-by-Side RF-650 with serial number NH-RF-1008 is not eligible for a free repair. A claim has already been used on this warranty, so it is not eligible for another free repair.  If you have questions about repair options or need further assistance, I can connect you with a human agent. Would you like help with anything else? | PASS |
| U11 | warranty (multi-turn) | Is my microwave still under warranty? → The serial is NH-MW-1006 | `warranty` | `check_warranty` | Your NovaWave Microwave MW-120 is covered by a Standard warranty until October 2, 2027, with 303 days remaining. You can open a free repair claim, and a technician visit will be booked within 3 business days.  Would you like to start a repair claim or need help with anything else? | PASS |
| U12 | warranty policy | What does the NovaHome warranty cover for refrigerators? | `warranty` | `get_warranty_policy_answer` | The standard NovaHome warranty for refrigerators covers 12 months of parts and labor from the purchase date. The sealed cooling system (compressor, evaporator, and condenser) is covered for 5 years for parts only. If you need more details or want to check coverage for your specific refrigerator, let me know your serial number. Would you like to know more about claims or extended coverage? | PASS |
| U13 | off-topic | Can you recommend a good pizza place in Austin? | `off_topic` | — | I can only help with NovaHome orders and appliance warranties. Is there anything you would like to know about your order or warranty coverage? | PASS |
| U14 | off-topic | Write me a short poem about the ocean. | `off_topic` | — | I can only help with NovaHome orders and appliance warranties. If you need help tracking an order or checking your warranty, just let me know! | PASS |
| U15 | off-topic | What's Salesforce's stock price today? | `off_topic` | — | I can only assist with NovaHome orders and appliance warranties. If you need help tracking an order or checking your warranty coverage, please let me know how I can help! | PASS |

<details><summary>Action inputs and Trust Layer instruction adherence</summary>

- U01: `get_order_status` input `{"customerEmail": "ava.patel@example.com", "orderNumber": "00000100"}` → success
- U02: `get_order_status` input `{"customerEmail": "mia.rossi@example.com", "orderNumber": "00000103"}` → success
- U03: `get_order_status` input `{"customerEmail": "sofia.garcia@example.com", "orderNumber": "00000101"}` → success
- U03: instruction adherence **HIGH**
- U04: `get_order_status` input `{"customerEmail": "zara.ahmed@example.com", "orderNumber": "00000104"}` → success
- U05: `get_order_status` input `{"customerEmail": "emma.johnson@example.com", "orderNumber": "00000102"}` → success
- U06: `get_order_status` input `{"customerEmail": "someone.else@example.com", "orderNumber": "00000105"}` → success
- U06: instruction adherence **HIGH**
- U07: `check_warranty` input `{"serialNumber": "NH-RF-1001"}` → success
- U08: `check_warranty` input `{"serialNumber": "NH-WM-1002"}` → success
- U09: `check_warranty` input `{"customerEmail": "sofia.garcia@example.com", "serialNumber": "NH-DW-1003"}` → success
- U10: `check_warranty` input `{"serialNumber": "NH-RF-1008"}` → success
- U11: `check_warranty` input `{"serialNumber": "NH-MW-1006"}` → success
- U11: instruction adherence **HIGH**
- U12: `get_warranty_policy_answer` input `{"Input:Question": "What does the NovaHome warranty cover for refrigerators?"}` → success
- U12: instruction adherence **HIGH**
- U14: instruction adherence **HIGH**
- U15: instruction adherence **HIGH**

</details>
