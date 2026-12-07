# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

This formula installs and configures the Redis Insight desktop application from its GitHub release RPM (RedHat-family Linux) or installer EXE (Windows). The `redis-insight` state includes `redis-insight.package` and `redis-insight.config`. `redis-insight.clean`, `redis-insight.package.clean`, and `redis-insight.config.clean` undo them. Each state picks the Linux or Windows implementation (`lin_*.sls` or `win_*.sls`) from `grains.kernel`. When `pkg:download_uri` is empty, the install state asks the GitHub API for the latest release. Other `lookup` keys are `pkg:name`, `config:app_dir`, `config:browser_policies` (Windows registry values and Linux policy JSON), `config:eula_accepted`, `config:telemetry`, and `config:target_version` (Windows). The Linux install has a separate path for FIPS mode. CI tests Linux on AlmaLinux 8 and 9, and Windows on `windows-2019`, `windows-2022`, and `windows-2025`.

### Formula-specific files

- `redis-insight/files/default/`: templates for the launcher scripts (`Launch-RedisInsight.ps1.jinja`, `redis-insight.sh.jinja`), `config.json.jinja`, `browser_policy.json.jinja`, and `redis-insight.desktop.jinja`.
- `redis-insight/_mapdata/`: the template-formula state that dumps `mapdata` to a YAML file for debugging.
- `tests/pillar/redis-insight/`: the only test pillar (`top.sls` and `main.sls`). `main.sls` is a Jinja file that sets `pkg` keys only on RedHat-family minions. Both CI jobs use this directory.
- `redis-insight/parameters/`: only `defaults.yaml`, `os_family/RedHat.yaml`, and `os_family/Windows.yaml` exist.
