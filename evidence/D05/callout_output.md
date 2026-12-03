# D05: Named Credential callout result

**Setup (deployed via CLI):**
| Component | Name | Notes |
|---|---|---|
| External Credential | `JsonPlaceholder` | Auth protocol **Custom**, Named Principal `DefaultPrincipal`, no secrets (public API) |
| Named Credential | `JsonPlaceholder` | Type **Secured Endpoint**, URL `https://jsonplaceholder.typicode.com` |
| Permission Set | `NovaHome Integration` | Grants principal access `JsonPlaceholder-DefaultPrincipal`; assigned to Maroof |

**Code:** [scripts/apex/d05_callout.apex](../../scripts/apex/d05_callout.apex). It calls `callout:JsonPlaceholder/users/1`, with no hard-coded URL and no Remote Site Setting needed.

**Anonymous Apex output (2026-12-04, `sf apex run -o maroofdev`):**
```
Compiled successfully.
Executed successfully.
USER_DEBUG|[6]|DEBUG|STATUS: 200
USER_DEBUG|[8]|DEBUG|NAME: Leanne Graham | EMAIL: Sincere@april.biz | COMPANY: Romaguera-Crona
```

**Why Named + External Credentials:** the endpoint and the auth live in metadata, not in code. Admins can rotate secrets or switch environments without a deployment, and access is controlled per user through permission sets (principal access). Agent actions that call external APIs use the same pattern.

## Screenshots (you)
1. Setup → **Named Credentials** → *Named Credentials* tab → JsonPlaceholder → `D05_01_named_credential.png`
2. *External Credentials* tab → JsonPlaceholder (shows principal + permission set mapping) → `D05_02_external_credential.png`
3. Developer Console → Debug → **Open Execute Anonymous Window** → paste `scripts/apex/d05_callout.apex` → tick **Open Log** → Execute → tick **Debug Only** → `D05_03_callout_result.png`
