# D02: The 4-Layer Agentic Enterprise Stack (NovaHome view)

```mermaid
flowchart TB
    subgraph L4["4 · Engagement / Interfaces"]
        direction LR
        W[Web chat / Enhanced Chat] --- S[Slack] --- V[Voice] --- API[Agent API / MCP clients]
    end
    subgraph L3["3 · Agents: Agentforce"]
        direction LR
        A1[NovaHome FAQ Agent] --- A2[NovaHome Service Agent] --- ATLAS[Atlas Reasoning Engine<br/>plan → act → observe]
    end
    subgraph L2["2 · Apps, Workflows & Actions: Customer 360 platform"]
        direction LR
        F[Flows<br/>Get Order Status] --- AP[Apex<br/>WarrantyEligibilityService] --- PT[Prompt Builder templates] --- INT[Named Credentials / MuleSoft]
    end
    subgraph L1["1 · Data: Data 360 + CRM"]
        direction LR
        CRM[(CRM: Account, Contact, Order, Case,<br/>Warranty__c, Shipment__c, Loyalty_Member__c)] --- D360[(Data 360: DLO → DMO,<br/>identity resolution, retrievers)]
    end
    TRUST["Einstein Trust Layer: grounding · data masking · zero data retention · toxicity scoring · audit"]

    L4 --> L3 --> L2 --> L1
    L3 -.-> TRUST
    TRUST -.-> LLM[(LLMs via Model Builder)]
```

| Layer | What it does | NovaHome examples in this repo |
|---|---|---|
| 1. Data | Trusted, unified customer data the agent reasons over | D03 objects + sample data; Data 360 from D14 |
| 2. Apps / Workflows / Actions | Deterministic business logic the agent can call | D09 Flow + Apex, D05 Named Credential, D11 prompt templates |
| 3. Agents | LLM-driven reasoning that picks subagents and actions | D04 FAQ agent, D10 Service Agent |
| 4. Engagement | Where people talk to the agent | Builder preview now; Enhanced Chat, Slack, Agent API later |
| Trust Layer (cross-cutting) | Secure gateway between agents and LLMs | Masking (D16), guardrails (D06) |
