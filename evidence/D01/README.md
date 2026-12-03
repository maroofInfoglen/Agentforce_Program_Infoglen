# D01: Create your own FREE Agentforce + Data 360 org

**Done when:** Data 360 Setup = Complete; screenshot of agent answering in your org.

Full steps: [docs/D01-D13_Guide.md](../../docs/D01-D13_Guide.md#d01)

## Screenshots to save in this folder
- [ ] `D01_01_einstein_on.png`
- [ ] `D01_02_agentforce_agents_on.png`
- [ ] `D01_03_data360_setup_complete.png`
- [ ] `D01_04_permsets_assigned.png`
- [ ] `D01_05_agent_answer_1.png`
- [ ] `D01_06_agent_answer_2.png`
- [ ] `D01_07_agent_answer_3.png`

## Logs / notes
_(Claude adds CLI outputs and logs here.)_

### CLI check (2026-12-04)
| Item | Result |
|---|---|
| Einstein generative AI (`EinsteinGptSettings.enableEinsteinGptPlatform`) | `true` |
| Agent Platform (`AgentPlatformSettings.enableAgentPlatform`) | `true` |
| Data Cloud license (`GenieDataPlatformStarterPsl`) | Active, 2 used (Maroof + OrgFarm EPIC system user) |
| Data Cloud admin access | **Data Cloud Architect (`GenieAdmin`)** assigned by Data Cloud Setup |
| Prompt Template Manager (`EinsteinGPTPromptTemplateManager`) | Assigned |
| Legacy `CDPAdmin` ("Data Cloud Admin") | Can't be assigned: its license (`CdpPsl`) is disabled in new Developer Edition orgs. `GenieAdmin` replaces it. |
