# windows-env-drift-auditor

A blunt little PowerShell repo for snapshotting a Windows environment and spotting what drifted later.

Author: TABARC-Code  
Plugin URI: https://github.com/TABARC-Code/

This exists because machines slowly rot and nobody remembers what changed.

## What it does

- captures environment snapshots (PATH, env vars, installed apps, services, tasks)
- saves them as timestamped JSON
- compares snapshots and reports drift

No agents. No services. Run it when you care.

## Scripts

- Snapshot-Env.ps1
- Diff-Env.ps1

## Typical flow

```powershell
.\Snapshot-Env.ps1
# weeks pass, things break
.\Snapshot-Env.ps1
.\Diff-Env.ps1
```

## Licence

MIT.
