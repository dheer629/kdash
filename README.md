# kdash 4.40.1

[![ci](https://github.com/dheer629/kdash/actions/workflows/ci.yml/badge.svg)](https://github.com/dheer629/kdash/actions/workflows/ci.yml)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![platform: Linux / WSL](https://img.shields.io/badge/platform-Linux%20%2F%20WSL-informational.svg)](#install--upgrade-from-3x)
[![bash 4+](https://img.shields.io/badge/bash-4%2B-1f425f.svg)](kdash)
[![no dependencies](https://img.shields.io/badge/runtime-kubectl%20%2B%20awk-success.svg)](kdash)

**Author:** Dheeraj V

> **Disclaimer.** kdash is provided as is, without warranty of any kind. The person running
> this utility is solely responsible for its use, for having authorisation to access the
> clusters and namespaces it reads, and for any decision or action taken on its output.
> kdash reads the cluster by default. Explicit interactive mode enables container shells
> and file transfers with your permissions. **Every run is audited**: the user, host, origin,
> context, namespace, every action taken in the dashboard, every report written and every
> kubectl call are logged and stored (local audit log, central audit log, syslog).
> The disclaimer is accepted once per user (`yes` at the first interactive run, or
> `--accept-disclaimer` / `KDASH_ACCEPT_DISCLAIMER=1` for automation).

Live Kubernetes namespace operations dashboard for the terminal, built for DevOps teams
running platform namespaces on management hosts. One Bash file, no build step, no jq,
no mandatory Python. It reads `kubectl`, joins everything locally, and gives you
resource views, services, storage, Events, certificate and login expiry, runbooks,
instant checks, FMEA/access review and an inspector.
Press `?` in any view for an explanation of what is on screen.

| Key | View | What it answers |
|---|---|---|
| `1` | **PODS** | What is each pod and container using, against its requests and limits? |
| `2` | **NODE POOLS** | This namespace against the whole cluster, per pool and per node: every node (also the ones without pods of the namespace), what this namespace uses and requests, and what all namespaces request / use. |
| `3` | **WORKLOADS** | Every Deployment / StatefulSet / DaemonSet / CronJob: ready vs desired replicas, rollout, its pods (status, node, CPU, memory, IP), image, and a pods-per-node matrix that shows HA risk at a glance. |
| `4` | **IP POOL** | Which IPs does the namespace hold, per node, per subnet, per service? Any pod with no IP, a host-network IP or a duplicate IP? |
| `5` | **MEMORY** | Live memory dashboard: memory and CPU time charts (host clock, start / middle / end times, request and limit lines, event markers), session events, per-node bars, pods by memory, OOM risk, **memory growth forecast** (when does a pod hit its limit), OOMKilled history and memory by workload. |
| `6` | **NET & DISK IO** | Network in (ingress) / out (egress) and disk read / write / IOPS over time and per worker node and per pod, with the namespace share of each node. |
| `7` | **ALERTS** | One live page for DevOps: the verdict (CRITICAL / WARNING / HEALTHY), a health line per section and every critical and warning signal from all sections. Each alert shows its age, live value and trend, with the kubectl action to run under it. NEW and recently cleared alerts are marked, followed by the live top consumers (memory, CPU, traffic) and events. |
| `8` | **SERVICES** | Ingress -> Service -> EndpointSlice -> ready pods: selector mismatches, unready backends, missing named ports, unknown (not zero) when a read is denied. |
| `9` | **STORAGE** | Pod -> PVC -> PV -> StorageClass: unbound claims, claim/PV mismatches, mounts, storage events, and measured usage only when a metrics source exists. |
| `E` `!` | **EVENTS / EXPLAIN** | Real Kubernetes Events, then evidence-backed hypotheses with the next read-only check. `Enter`/`i` inspects a pod, `:` opens the command palette, `F` filters. |
| `C` | **CERTIFICATES** | What expires next and when: the API endpoint, kubeconfig client certificate and CA, node kubelets, webhook and API-service CAs, cert-manager Certificates, ingress hosts, RKE2 files on this host, and your login (bearer token, OIDC / kubelogin). Warning under 30 days, critical under 7. |
| `R` | **RUNBOOKS** | Which investigation and recovery steps apply to this cluster? Five procedures print real names; commands marked CHANGE remain instructions for the operator. |
| `K` | **CHECK NOW** | What needs attention now? Numbered findings include confirming read commands; Enter or `--check --run N` runs those guarded reads. |
| `M` | **FMEA** | Which catalogue failure modes need attention across the objects you can read? Severity, occurrence and detection scores produce HIGH / MEDIUM / LOW Action Priority, with access gaps and confirming read commands. |
| `: access` | **ACCESS** | Which permissions do the FMEA checks need, and which can this user exercise? Missing access remains visible; suggested read-only RBAC is printed for an administrator to review. |
| `Y` | **SECRETS MAP** | Every certificate in every Secret you can read: subject, SAN, issuer, expiry, key algorithm, who manages and uses it, the container and kubelet paths, and what needs a restart after a rotation. Never reads key/password/token values. |
| `L` | **LOGIN** | Has this context's login expired? Show its helper's sign-in URL, then resume reads after successful authentication. |

The dashboard is live, with a pinned header and footer and a scrolling body.
Table column labels stay visible while you scroll within their section. Views 1-6
export text, TSV, CSV and HTML; Alerts appear in the HTML Overview. The newer
diagnostics export text, CSV and TSV with `--once -o`, and raw diagnostic tables
with `--report`. A live run
records its model history, and `x` writes **one HTML file with the six detailed
resource tabs plus the history since kdash started**, with FMEA and Secrets tabs
included when their live collection is enabled and available.
FMEA also exports CSV, TSV and JSON to stdout; `--fmea -o html` writes a separate
self-contained worksheet and prints its path. The secrets map does the same with
`--secrets [-o csv|tsv|json|html] [--fail-on high|medium] [--run N]`.

## Releases and downloads

The current source version is **4.40.1**. The search box (`/`) now filters
rows: every table in every view keeps only the rows that match, with the rows
they belong to, until Esc clears it. The search ignores case, `e` opens the
Events view and the HTML menu is on Ctrl-E. 4.39.0 added pinned column labels,
tables in the pod inspector, coloured logs, paged help and batched audit
verification.

The live validation below was recorded with the installed 4.40.1: 327 live
checks, 31 Secrets checks, 33 browser checks and all 21 fixture suites pass.

Install the source checkout:

```bash
git clone https://github.com/dheer629/kdash.git
cd kdash
sha256sum -c SHA256SUMS
bash kdash-bundle.sh
exec bash -l
kdash --version                                    # kdash 4.40.1
```

Versioned releases retain their own downloads, documentation and screenshots.
Older releases remain available alongside the current source.
[All releases](https://github.com/dheer629/kdash/releases) |
[how they are built](RELEASES.md).
| Version | Date | Highlights | Download |
|---|---|---|---|
| **4.40.1** | 2026-12-16 | search box keeps only the matching rows of every view, case-insensitive search, `e` for Events and Ctrl-E for the HTML menu | [release](https://github.com/dheer629/kdash/releases/tag/v4.40.1) |
| **4.39.0** | 2026-11-26 | pinned table headers, structured pod detail, coloured logs and paged help, batched audit verification | [release](https://github.com/dheer629/kdash/releases/tag/v4.39.0) |
| **4.37.0** | 2026-11-19 | whole-view search, cross-container and rotated logs, quick exports, terminal performance and certificate coverage | [source commit](https://github.com/dheer629/kdash/tree/c739a9fe27ac6330fc1a4f6b46b05910ad4f78c3) · [source archive](https://github.com/dheer629/kdash/archive/c739a9fe27ac6330fc1a4f6b46b05910ad4f78c3.tar.gz) |
| **4.32.0** | 2026-11-13 | secrets map (`Y`, `--secrets`): certificates, keys, expiry, usage and rotation restart paths, never reads secrets | [source commit](https://github.com/dheer629/kdash/tree/195a0f107ab9f26400ef0ef064df99f571488efa) · [source archive](https://github.com/dheer629/kdash/archive/195a0f107ab9f26400ef0ef064df99f571488efa.tar.gz) |
| **4.28.1** | 2026-11-09 | FMEA worksheet, RBAC access review, S/O/D Action Priority, history, site overrides and structured exports | [source commit](https://github.com/dheer629/kdash/tree/0e61c539ae8827c12d5028bcf61b3e6c104d7a6d) · [source archive](https://github.com/dheer629/kdash/archive/0e61c539ae8827c12d5028bcf61b3e6c104d7a6d.tar.gz) |
| **4.27.4** | 2026-11-07 | scoped OIDC helper cleanup, protected active login, persistent continue-without-login pause, issuer discovery hints | [kdash](https://github.com/dheer629/kdash/releases/download/v4.27.4/kdash) · [bundle](https://github.com/dheer629/kdash/releases/download/v4.27.4/kdash-bundle.sh) · [tar.gz](https://github.com/dheer629/kdash/releases/download/v4.27.4/kdash-4.27.4.tar.gz) · [SHA256SUMS](https://github.com/dheer629/kdash/releases/download/v4.27.4/SHA256SUMS) |
| **4.27.3** | 2026-11-07 | source snapshot: runbooks (`R`, `--runbook`), instant check (`K`, `--check [--run N]`), OIDC login handling (`L`, exit 4), certificate and login expiry (`C`, `--certs`) | [commit](https://github.com/dheer629/kdash/tree/2834ee72eb431f3cebaf6d10f2196e86c234c3a3) · [source tar.gz](https://github.com/dheer629/kdash/archive/2834ee72eb431f3cebaf6d10f2196e86c234c3a3.tar.gz) |
| **4.24.1** | 2026-11-06 | source snapshot: certificate and login expiry (`C`, `-v certs`, `--certs`), header badge, scriptable exit codes | [commit](https://github.com/dheer629/kdash/tree/04767faef0946e3b06ddec3574162bb2f6cfda4c) · [source tar.gz](https://github.com/dheer629/kdash/archive/04767faef0946e3b06ddec3574162bb2f6cfda4c.tar.gz) |
| **4.23.2** | 2026-11-06 | source snapshot: interactive mode from pod details/logs, responsive `X` / `Q` during inspector reads, reliable line confirmation | [commit](https://github.com/dheer629/kdash/tree/396eda345e1b738de5972fb603dc0458c57decd0) · [source tar.gz](https://github.com/dheer629/kdash/archive/396eda345e1b738de5972fb603dc0458c57decd0.tar.gz) |
| **4.23.1** | 2026-11-06 | framed navigation and diagnostics, saved namespace defaults, expanded logs, verified transfers; real WSL validation and screenshots | [kdash](https://github.com/dheer629/kdash/releases/download/v4.23.1/kdash) · [bundle](https://github.com/dheer629/kdash/releases/download/v4.23.1/kdash-bundle.sh) · [tar.gz](https://github.com/dheer629/kdash/releases/download/v4.23.1/kdash-4.23.1.tar.gz) · [SHA256SUMS](https://github.com/dheer629/kdash/releases/download/v4.23.1/SHA256SUMS) |
| **4.14.0** | 2026-10-29 | opt-in shell in a container (`S`), file upload (`U`) and download (`D`), all audited as writes | [kdash](https://github.com/dheer629/kdash/releases/download/v4.14.0/kdash) · [bundle](https://github.com/dheer629/kdash/releases/download/v4.14.0/kdash-bundle.sh) · [tar.gz](https://github.com/dheer629/kdash/releases/download/v4.14.0/kdash-4.14.0.tar.gz) · [SHA256SUMS](https://github.com/dheer629/kdash/releases/download/v4.14.0/SHA256SUMS) |
| **4.13.1** | 2026-10-29 | installer summary lists every view and key | [kdash](https://github.com/dheer629/kdash/releases/download/v4.13.1/kdash) · [bundle](https://github.com/dheer629/kdash/releases/download/v4.13.1/kdash-bundle.sh) · [tar.gz](https://github.com/dheer629/kdash/releases/download/v4.13.1/kdash-4.13.1.tar.gz) · [SHA256SUMS](https://github.com/dheer629/kdash/releases/download/v4.13.1/SHA256SUMS) |
| **4.13.0** | 2026-10-29 | doctor, inspector (find, containers, export), services, storage, Events, `-A` fix | [kdash](https://github.com/dheer629/kdash/releases/download/v4.13.0/kdash) · [bundle](https://github.com/dheer629/kdash/releases/download/v4.13.0/kdash-bundle.sh) · [tar.gz](https://github.com/dheer629/kdash/releases/download/v4.13.0/kdash-4.13.0.tar.gz) · [SHA256SUMS](https://github.com/dheer629/kdash/releases/download/v4.13.0/SHA256SUMS) |
| 4.12.0 | 2026-10-18 | ALERTS view (the `-A` limitation applies) | [source archive](https://github.com/dheer629/kdash/archive/refs/tags/v4.12.0.tar.gz) · assets can be generated from that commit |

Download and install one exact historical release:

```bash
v=4.14.0
base=https://github.com/dheer629/kdash/releases/download/v$v
curl -fsSLO "$base/kdash-$v.tar.gz" -O "$base/SHA256SUMS"
sha256sum --ignore-missing -c SHA256SUMS          # must print: kdash-4.14.0.tar.gz: OK
tar -xzf "kdash-$v.tar.gz" && bash kdash-bundle.sh
kdash --version                                    # kdash 4.14.0
```

## Screenshots

<!-- CURRENT_LIVE_RESULT -->
Run `live-e2e-v4401` records **327 passed live checks**, **33 passed browser checks** and **137 CLI terminal screenshots**, with companion ANSI replays, from the installed kdash 4.40.1 in namespace `kdash-e2e`.
[Inspect the recorded checks](artifacts/live-e2e-v4401/checks.tsv).
<!-- END_CURRENT_LIVE_RESULT -->

The run covers 200 baseline checks plus 127 extension checks, 31 Secrets checks,
33 browser checks and all 21 fixture suites. The whole-log check read real
kubelet-rotated files alongside the current one.

The current gallery is [`samples/cli_4401/`](samples/cli_4401/README.md), captured
from the installed **kdash 4.40.1** against a single-node k3s cluster in the
release build workspace (context `kdash-local`). It shows the search box keeping
only the matching rows of every view, the dashboard and inspector layouts,
SECRETS MAP (`Y`), FMEA (`M`), ACCESS (`: access`), RUNBOOK, CHECK and
CERTIFICATES screens, the interactive-mode toggle (`X`) in the dashboard and pod
detail, and the full transfer and inspector flows. The cluster uses certificate
authentication and the OIDC flow tests use controlled helpers. The dedicated
`kdash-e2e` namespace supplies real running workloads, services, storage and
failure cases. The gallery publishes actual live xterm window screenshots
alongside faithful cell-by-cell ANSI replays. Replay images use
[`scripts/capture-terminal.py`](scripts/capture-terminal.py). Original
ANSI/plain-text screens, geometry and screenshot hashes are retained with the
run, and [its notes](artifacts/live-e2e-v4401/REDACTION.md) list the cluster
settings. The cluster context, workload names, namespace names, measured values
and timestamps are preserved.
The [evidence index](artifacts/README.md) explains the run results and coverage.
The [feature checklist](docs/VALIDATION-4.40.1.md) maps the release to
its checks, captures and any environmental limits.

| Search box: only matching rows | Find only (Tab): every row stays |
|---|---|
| <img src="samples/cli_4401/100-dashboard-search.png" width="450" alt="Dashboard search box keeping only the app-server rows, with the matching and hidden row counts"> | <img src="samples/cli_4401/103-search-find-mode.png" width="450" alt="Search box in find-only mode highlighting matches while every row stays"> |

| View | Live screen | View | Live screen |
|---|---|---|---|
| 1 PODS | [pods](samples/cli_4401/01-pods.png) | 2 NODE POOLS | [nodes](samples/cli_4401/02-nodes.png) |
| 3 WORKLOADS | [workloads](samples/cli_4401/03-workloads.png) | 4 IP POOL | [IP](samples/cli_4401/04-ip.png) |
| 5 MEMORY | [memory](samples/cli_4401/05-mem.png) | 6 NET & DISK IO | [IO](samples/cli_4401/06-io.png) |
| 7 ALERTS | [alerts](samples/cli_4401/07-alerts.png) | 8 SERVICES | [services](samples/cli_4401/08-services.png) |
| 9 STORAGE | [storage](samples/cli_4401/09-storage.png) | E / ! | [Events](samples/cli_4401/10-events.png) / [explanations](samples/cli_4401/11-explain.png) |

| Framed namespace selection | Framed pod selection |
|---|---|
| <img src="samples/cli_4401/12-namespace-picker.png" width="450" alt="Live namespace picker with access status, selected row and grouped key panel"> | <img src="samples/cli_4401/14-pod-picker.png" width="450" alt="Live pod picker with aligned resource columns, status counts and selected row"> |

| Inspector summary | Log search |
|---|---|
| <img src="samples/cli_4401/17-inspector-summary.png" width="450" alt="Pod inspector with aligned condition and container tables"> | <img src="samples/cli_4401/19-inspector-find.png" width="450" alt="Inspector showing highlighted matches from actual container logs"> |

| Container download browser | Local upload browser |
|---|---|
| <img src="samples/cli_4401/49-download-review.png" width="450" alt="Live container file browser with framed file listing and action panel"> | <img src="samples/cli_4401/27-upload-browser.png" width="450" alt="Local file browser used for a real upload to the Kubernetes pod"> |

See the [complete gallery and manifest](samples/cli_4401/README.md) for every
captured control, theme, narrow layout, report and transfer step, and
[`samples/html4401/`](samples/html4401/README.md) for the generated HTML reports.
Missing metrics and denied reads appear as unavailable.

| Generated HTML overview | Recorded memory and CPU |
|---|---|
| <img src="samples/html4401/screenshots/overview.png" width="450" alt="Browser screenshot of the live namespace report"> | <img src="samples/html4401/screenshots/mem.png" width="450" alt="Browser screenshot of measured memory and CPU history"> |

The release-time [4.27.4 terminal gallery](samples/cli_4274/README.md),
[HTML reports](samples/html4274/README.md) and
[original run](artifacts/live-e2e-20261107-083145/results.json) remain available
separately from this refreshed capture set.

Earlier galleries retain their capture versions.
[4.39.0 terminal](samples/cli_4390/README.md), [4.39.0 HTML](samples/html4390/README.md),
[4.37.0 terminal](samples/cli_4370/README.md), [4.37.0 HTML](samples/html4370/README.md),
[4.32.0 terminal](samples/cli_4320/README.md), [4.32.0 HTML](samples/html4320/README.md),
[4.27.3 terminal](samples/cli_4273/README.md), [4.27.3 HTML](samples/html4273/README.md),
[4.24.1 terminal](samples/cli_4241/README.md), [4.24.1 HTML](samples/html4241/README.md),
[4.23.1 terminal](samples/cli_423/README.md), [4.23.1 HTML](samples/html423/README.md),
[4.19.2 terminal](samples/cli_419/README.md), [4.19.2 HTML](samples/html419/README.md),
[4.14.0](samples/cli_414/README.md), [4.13.1](samples/cli_413/README.md), and
[4.12.0](samples/cli/). They document those earlier runs.

## Install / upgrade from 3.x

```bash
bash kdash-bundle.sh          # current user  -> ~/.local/bin   (recommended per account)
sudo bash kdash-bundle.sh     # all users     -> /usr/local/bin (+ /etc/kdash.conf)
exec bash -l                  # load it in the current terminal
bash kdash-bundle.sh --check  # which kdash does a fresh login shell run?
```

Re-running is safe and always leaves the CLI on v4:

- **Old binaries:** every older `kdash` (version < 4) found on the login-shell PATH or
  in the usual bin directories is moved to `~/.kdash-old/`. For a root-owned copy
  (for example an old `sudo` install in `/usr/local/bin`) the exact `sudo mv` command
  is printed.
- **Old shell definitions:** `kdash()` functions from a platform CLI or the 3.x block
  are replaced at login. Your aliases are kept, and other shortcut names are added only
  when they are free; `--check` reports skipped names. A `kdash` alias still takes
  precedence: use `command kdash` to reach the installed CLI, or remove the alias
  yourself. The integration lives in
  `~/.kdash-shell.bash`, sourced from a marker block at the **end** of both `~/.bashrc`
  and `~/.bash_profile`, so it loads after anything defined earlier. In it, `kdash`
  always calls the v4 binary, and that binary's directory is put first on PATH.
- **Self-check:** the installer finishes by starting a real login shell and checking
  that `kdash --version` reports 4.x. If it does not, it prints where to add the
  source line.
- **Namespace map:** when no `KDASH_NS_MAP` is configured, the built-in map
  (example-cl-1 -> 1152, example-cl-2 -> 1131, example-cl-3 -> 1131) is written to
  `~/.config/kdash.conf`, so plain `kdash` finds the right namespace even when the
  context binds none.

If your platform CLI regenerates `~/.bashrc` from a heredoc, add this as the last line of
that heredoc so a regeneration keeps v4:

```bash
[ -r "$HOME/.kdash-shell.bash" ] && . "$HOME/.kdash-shell.bash"
```

`kdx` and `kdsh` commands are installed beside `kdash`, so they work immediately if
that directory is already on PATH. Other shell shortcuts and completion load after
`exec bash -l`. Unrelated existing commands named `kdx` or `kdsh` are preserved.

Options: `--prefix DIR`, `--no-shell`, `--keep-old`, `--check`, `--uninstall`.

### Uninstall

The separate `kdash-uninstall.sh` works without the installer or a cluster connection:

```bash
bash kdash-uninstall.sh --dry-run          # preview removal
bash kdash-uninstall.sh                    # current user's installation
sudo bash kdash-uninstall.sh               # system installation
bash kdash-uninstall.sh --prefix /opt/bin   # same directory used for installation
```

It removes the selected `kdash` binary, its marked `kdx` / `kdsh` commands, completion and the current user's shell
integration. The kdash setup blocks in `~/.bashrc` and `~/.bash_profile` are removed
after backing up those files; unrelated content and startup-file symlinks are
preserved. Malformed setup blocks stop removal with an error. Re-running is safe.
`--no-shell` keeps the shell integration and startup blocks while removing the binary
and completion. If the shell integration points to another installation prefix, it
and its completion are kept.

Configuration, disclaimer acceptance, reports, sessions, audit logs, startup backups
and `~/.kdash-old` are retained. Running dashboards continue until you quit them.
Open a new terminal after uninstalling to clear loaded functions and command caches;
older aliases or installations that were previously overridden may become visible.
The root command uses its current `HOME` and does not edit other users' homes.

`bash kdash-bundle.sh --uninstall` uses the same removal logic and also accepts
`--prefix`, `--no-shell` and `--dry-run`. The bundle remains a self-contained file.

Run `bash tests/test-uninstall.sh` as a regular user to test installation and removal
inside temporary home directories. The tests use a stub `kubectl` and do not access
a cluster.

Shell shortcuts (namespace follows your shell via `_ns()`, `$KDASH_NS` or `$PLATFORM_NS`,
unless you pass `-n` or `-A`):

| Shortcut | Runs |
|---|---|
| `kdash` / `kdpods` | 1 pods view, live |
| `kdnodes` | 2 node pools view |
| `kdwl` | 3 workloads per worker node + HA spread |
| `kdip` | 4 namespace IP pool |
| `kdmemlive` | 5 live memory dashboard |
| `kdio` | 6 network and disk IO |
| `kdfmea` | FMEA worksheet (`kdash --fmea`); accepts `--access`, export and gate options |
| `kdx` | dashboard with interactive mode enabled (`kdash -X`) |
| `kdsh [FILTER]` | shell-mode pod list; one matching pod opens a shell directly |
| `kdsnap [sel]` | one HTML report per view: `all` (default), `2`, `25`, `nodes,mem` |
| `kdhist [latest\|DIR]` | namespace report with the recorded session history |
| `kdns` | namespace picker, then live dashboard |
| `kdreport` | combined HTML + TSV/CSV report bundle |
| `kdtop` `kdmem` `kdwatch` | sort by CPU % / memory % of limit, tight poll |
| `kd` | pods view, **only if `kd` is free** - platform shells use `kd` for `kubectl describe`, which is left alone |

View shortcuts accept the normal options, for example `kdnodes -i 5`,
`kdwl '^order-svc-1-' --once`, `kdmemlive -n demo-namespace-0001`.
Shell shortcut names you already use are kept rather than replaced.

**Requirements:** `kubectl`, `bash` 4+, any `awk` (tested identical on gawk, mawk,
one-true-awk and busybox awk), coreutils.

**Permissions:** the dashboard degrades view by view and says why on screen.

| Needs | Gives | Without it |
|---|---|---|
| get/list `pods`, `services` (namespace) | everything structural | kdash exits 1 (pods) / services section empty |
| get/list `pods.metrics.k8s.io` | live usage columns, trends | requests / limits still shown, usage `-` |
| get/list `nodes` (cluster) | pools, allocatable, podCIDR, node IP, NotReady / cordoned | nodes taken from pod placement, pool `(unknown)` |
| get/list `nodes.metrics.k8s.io` | whole-node memory, other-namespace share in the bars | bars show this namespace vs allocatable only |

## Usage

```bash
kdash                                   # pods, current namespace, live
kdash -v nodes                          # node pools, live
kdash -v workloads '^order-svc-1-'      # where those pods run + HA spread
kdash -v ip --once                      # IP pool snapshot
kdash -v mem -i 5                       # memory dashboard, 5 s poll
kdash -v all --once > snapshot.txt      # views 1-7 as plain text
kdash -v nodes --once -o csv            # node pool table as CSV
kdash --report                          # HTML + text + TSV + CSV bundle in ~/kdash_reports
kdash -A -v mem                         # every readable namespace
kdash -n                                # pick the namespace from a list first
kdash -v nodes --theme light            # darker colours for a white terminal
kdash -v io --prom-svc prometheus:9090        # network / disk IO from the namespace Prometheus
kdash -s mem --reverse                  # smallest memory first
```

### Options

| Flag | Meaning |
|---|---|
| `-v, --view VIEW` | `pods` `nodes` `workloads` `ip` `mem` `io` `alerts` `services` `storage` `events` `explain` `certs` `doctor` `all` |
| `-o, --output FMT` | with `--once`: `text` (default), `tsv`, `csv` - the view's tables with `# name` headers |
| `--report [DIR]` | write the evidence bundle and an HTML dashboard, then exit (default `~/kdash_reports`) |
| `--pool-label KEY` | node label that names the pool (default: auto-detect) |
| `--top N` | rows in "top pods" / workload memory lists (default 15) |
| `--no-node-metrics` | never call `kubectl top node` |
| `--no-cluster` | skip the all-namespaces pod read (cluster requests, pods per node) |
| `--hosting-nodes` / `--all-nodes` | NODE POOLS lists only nodes running the namespace / every node (default) |
| `--theme NAME` | `safe` (default), `dark`, `light`, `mono` |
| `--glyphs SET` | `safe` (default, PuTTY-friendly), `full`, `ascii` |
| `-s KEY` `--reverse` `--flat` | sort key (`cpu mem cpupct mempct restarts name`), lowest first, PODS without workload groups |
| `--prom-url URL` `--prom-svc SVC` `--io-wait SEC` `--no-io` | IO source, one-shot IO sampling, IO off |
| `--window DUR` | time-chart window: `15m` `1h` `6h` `24h` `all` (default all since start; key `z`) |
| `-n` (no value), `--pick-ns` | choose the namespace from a list |
| `-n` `-A` `-c` `-k` | namespace, all namespaces, context (unique substring accepted), kubeconfig |
| `-i` `-R` `-1` | usage poll seconds, spec re-read seconds, render once |
| `-s` `-P` `-C` `-D` | sort key, pods only, force containers, hide detail lines |
| `--ascii` `-N` `-S` | ASCII glyphs, no colour, no alternate screen |
| `--doctor` | read-only connection, TLS, RBAC, metrics and report diagnostics, then exit |
| `--events` `--explain [POD]` | Kubernetes Events / evidence-backed explanations, then exit |
| `--certs` | certificate and login expiry (API, nodes, kubelets, webhooks, cert-manager, ingress, RKE2, login), then exit; exit code 1 = warning, 2 = critical or expired |
| `--check` `[--run N]` | every finding right now (API, nodes, pods, services, storage, certificates, etcd snapshots) with the read commands that confirm each one, then exit; `--run N` runs finding N's read commands and prints their output; exit 0 / 1 / 2 |
| `--runbook [NAME]` | print a runbook with this cluster's own names filled in, then exit: `etcd-restore` (default), `cert-rotate`, `node-notready`, `api-unreachable`, `oidc-login` |
| `--inspect POD` `--container NAME` `--logs current\|previous` | pod summary; logs only when asked, bounded |
| `--selector` `--status` `--node` `--workload` `--unhealthy` | structured pod filters |
| `-X, --allow-interactive` | enable container shell, upload and download for this run |
| `--shell-picker` | enable interactive mode and start at the shell-mode pod list (`kdsh`) |
| `--request-timeout SEC` | read-request seconds (default 5); reads also have a `KDASH_CMD_TIMEOUT` cap (default 12). Interactive `exec` / `cp` streams are exempt from both. |

Structured filters are combined with the pod regex using AND. `--status` matches
the displayed effective status, including `NotReady`, `Terminating`, `Evicted` and
waiting reasons such as `CrashLoopBackOff`. `--node` is an exact node name (or
`(unscheduled)`). `--workload` matches an extended regex against the owner name or
`Kind/name`, resolving ReplicaSets to Deployments and timestamped Jobs to CronJobs.
`--unhealthy` excludes ready Running and successfully completed pods. Headers and
reports show the active filter set. Label changes trigger a new API read; other
structured filters reuse the retained inventory. With only a workload filter, a
matching workload scaled to zero remains visible.

### Keys

| Key | Action | Key | Action |
|---|---|---|---|
| `1`-`9`, `E` / `e`, `!`, `C`, `R`, `K`, `M`, `Y`, `Tab` | switch view; `: access` opens access review | `x` | HTML report: all tabs + history since start |
| `^E` (Ctrl-E) | HTML menu (all-tabs report, current view, views 1-6, all, bundle) | `>` | export screen and whole view/list/pane to a log |
| `j` `k`, arrows | scroll | `/` | only the matching rows of every view, until Esc; Tab in the box: find only, Tab again: pod regex filter |
| `h` `l`, arrows | pan left / right | `0` | back to column 1 |
| `space` `b` | page | `g` `G` | top / bottom |
| `d` | detail lines (pod names in WORKLOADS) | `p` | pods-only (PODS) |
| `s` | cycle resource sort key | `o` | reverse sort order |
| `w` | PODS grouped by workload / flat | `?` | help for the view on screen |
| `r` | re-read spec now | | |
| `8` `9` | services / storage | `E` `!` | Kubernetes Events / explanations |
| `C` | certificate and login expiry | `R` | runbook: etcd-restore, cert-rotate, node-notready, api-unreachable, oidc-login |
| `K` | instant check: every finding with its next commands | `L` | OIDC login for this context (URL shown, dashboard continues) |
| `Enter` `i` | inspect a pod: panes, find, containers, logs, export | `:` | command palette |
| ↳ inspector | `s` `d` `e` `!` `l` `p` panes · `/` find · `&` only matches · `n` `N` next/prev · `L` level · `f` follow · `F` search pod/workload/namespace logs · `W` wrap · `J` readable JSON · `c` container · `w` export · `>` quick export · `?` keys | | |
| `F` | structured filters (label, status, node, workload, unhealthy) | | |
| `n` / `N` | next / previous search match; `n` picks namespace when search is closed | `a` | NODE POOLS: every node / hosting nodes only |
| `T` | colour theme | `z` | time-chart window: all since start, 15m, 1h, 6h, 24h |
| `Z` | NODE POOLS auto zoom / true scale | `P` | pause / resume live refresh (data frozen) |
| `+` `-` | poll interval 1, 2, 3, 5, 10, 15, 30, 60 s | | |
| `S` `U` `D` | **opt-in:** shell in a container, upload a file, download a file | | |
| `X` | interactive mode on (`y` / `yes`, then Enter) / off; also in pod details and logs | | |
| `q` | quit dashboard / back from a picker | `Q` | quit kdash from dashboard, pod list, inspector or browser |

Navigation, scrolling, sort and theme changes use the local model. Namespace changes,
refreshes, inspectors and exports can read the cluster; attachment browsers also use
`exec` to list and preview files. `S`/`U`/`D` do nothing until
interactive mode is on - see [Shell and file copy](#shell-and-file-copy-opt-in).

## Search, logs and quick exports in 4.37.0

Press `/` in any dashboard view to search its complete rendered body, including
rows outside the visible window. Every pattern ignores case - `node`, `Node` and
`NODE` find the same lines, and expressions use extended regular-expression
syntax. Enter keeps the search, `n` / `N` move
through matching lines, and Esc clears it. While a search is active, `n` moves to
the next match; close it with Esc before using `n` for the namespace picker.

Since 4.40.1 the search box keeps only the matching rows. As you type, every
table in every view shows just the rows that match, and the filter stays while
you switch views and while data refreshes. A matching pod keeps its workload
line, its detail line and its containers, and a matching workload keeps all of
its pods. Titles, column headers, legends, charts and totals stay; the DATA
SOURCES tables are never filtered. A table without a match shows
`no row of this table matches /pattern`, and the box counts the matching and
hidden rows. An incomplete pattern, such as `a[`, hides nothing.

Tab inside the search box switches to find only: matches are highlighted and
every row stays. Tab again switches to **FILTER PODS BY NAME**; Enter applies
that filter to the pod views and reports. A third Tab returns to row filtering.
The CLI pod regex argument and structured `F` filters remain available.

In pod detail, `/` searches the pane and `&` keeps matching lines; Tab in its
search box also toggles only-matches. By default a log search loads the whole
available log first, subject to the byte/time caps. `F` opens **FIND IN LOGS**:
choose this pod (`p`), its workload (`w`) or the namespace (`n`), then enter the
expression. It reads each regular container's current log and the previous
instance of restarted containers, shows per-log coverage and failures, and
merges matches in timestamp order with `[pod/container]` labels. Esc stops the
search and retains completed results. `KDASH_FIND_PARALLEL` defaults to 4
(maximum 16); `KDASH_FIND_MAX_LINES` limits retained matches per log (default
5,000). These are explicit log reads and stay out of automatic HTML/history
reports.

`A` in a current/previous log pane requests every available line. With
`get nodes/proxy`, kdash also lists and reads older files retained by the
kubelet, including gzip files. `/` log search and `F` use that same access.
`KDASH_NODE_LOGS=0` disables node log reads. The status rule states which files
were read, the first timestamp and whether a byte cap, timeout, failure or
denied access left coverage incomplete. Deleted logs cannot be recovered.
`KDASH_LOG_TIMEOUT` defaults to 300 seconds; `KDASH_LOG_MAX_BYTES` defaults to
256 MiB. `W` toggles wrapping, `J` displays JSON log time/level/message, `+`
expands the tail fourfold, and `f` follows. `KDASH_SEARCH_ALL_LINES=0` keeps a
pane search within the already fetched tail.

Press `>` to save the screen and complete current view, pane or list as a plain
text `.log`, including rows and columns outside the window. It uses captured
data and performs no extra cluster read. Files go to `$KDASH_EXPORT_DIR`, or
`$KDASH_REPORT_DIR/exports` (default `~/kdash_reports/exports`), with mode 600.
`latest.log` points to the latest export and `kdash_session_<id>.log` collects
the session's exports. The operation is audited as `QUICK_EXPORT`. In a log
pane it deliberately saves log contents; review the file before sharing. `w`
still exports only the filtered inspector pane. Running a numbered check in
the dashboard also saves its command output to this export directory.

Search boxes in the pod, namespace, container and file lists show live match
counts. Prompts support Left/Right, Home/End, Delete, Backspace, Ctrl-A/E,
Ctrl-U/W and Up/Down history for that prompt in the current session. Esc cancels.

The default `safe` theme maps colour roles to fixed 256-colour shades; `dark`,
`light` and `mono` remain available with `T` or `--theme`. Set `KDASH_COLORS=16`
for a console limited to ANSI colours. Changed-line redraws and terminal scroll
regions reduce screen traffic; `KDASH_REDRAW=full` forces full frames and
`KDASH_REDRAW=noscroll` avoids scroll regions. Quiet dashboard ticks update the
status line; `KDASH_REDRAW_MAX=0` redraws every tick instead of the default
10-second maximum quiet interval. `KDASH_VIEW_CACHE=0`, `KDASH_BG_MODEL=0` and
`KDASH_PARALLEL_READS=0` disable the respective render cache, background model
builds and parallel inventory reads for troubleshooting.

Full certificate collection (`C`, `--certs`) now includes certificate expiry
and readable usage paths from the Secrets map. `KDASH_CERTS_FROM_SECRETS=0`
disables that addition. The Secrets scan excludes Helm release-history Secrets
and uses `KDASH_SECRETS_TIMEOUT` (default 120 seconds) for large or slow reads.
It keeps unavailable coverage visible; certificate timestamps in the Secrets
table and exports use UTC.

## The views

### 2 - NODE POOLS

Three blocks:

1. **Summary** - the namespace (pods, nodes it runs on, memory / CPU used, requested,
   limited), the whole cluster (nodes, pools, pods, namespaces, allocatable, requested
   and used by every namespace) and the namespace's share of the cluster. Lines starting
   with `!` say which data is missing and which RBAC right would provide it.
2. **NAMESPACE vs CLUSTER** - two graphs per pool, memory and CPU, both against the pool's
   allocatable: left = this namespace, right = every namespace. `█` used, `▒` requested
   but not used, `░` free. A totals row covers the whole cluster.
3. **WORKER NODES** - every node grouped by pool `[nodes running the namespace / nodes in
   pool]`. Nodes without pods of this namespace are grey; `a` hides / shows them
   (`--hosting-nodes` starts hidden). `PODS ns/all` = this namespace / every namespace on the
   node, `clReq%` = memory requested by all namespaces. The node bar shows this namespace
   (`█` green), other namespaces (`▓` blue = used, from node metrics; `▒` magenta =
   requested, when node metrics are not allowed) and free allocatable (`░` grey).

```
 namespace  14 pods on 4 of 6 nodes   mem used 18.1Gi  req 13.9Gi  lim 33.2Gi   cpu used 6141m  req 4850m  lim 20.8c
 cluster    6 nodes  4 pools  38 pods  5 namespaces   alloc mem 247.3Gi  cpu 66.8c   requested mem 95.1Gi (38.4%)  cpu 23.7c (35.5%)
            namespace share of cluster   mem used 7.3%  req 5.6%   cpu used 9.2%  req 7.3%   pool label example.com/nodepool
 ! node metrics forbidden - cluster "used" unavailable, the cluster graph shows requests (needs nodes.metrics.k8s.io)
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
▸ NAMESPACE vs CLUSTER  per pool, share of pool allocatable:   █ used   ▒ requested, not used   ░ free
POOL [ns nodes/all]                 ALLOC │ THIS NAMESPACE  demo-test                     used / req │ WHOLE CLUSTER  all namespaces                 used / req
pool-app [2/3]               mem   175.8Gi │ ███░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░   8.3% /  6.1% │ ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░░░░░░░░░░░░░░░░░░░░░░     -  / 44.8%
                            cpu     47.4c │ █████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  11.2% /  7.2% │ ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░░░░░░░░░░░░░░░░░░░░░░░     -  / 41.0%
pool-general [2/2]          mem    57.2Gi │ ███░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░   6.1% /  5.1% │ ▒▒▒▒▒▒▒▒▒▒░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░     -  / 23.3%
                            cpu     15.6c │ ██▒▒░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░   5.4% /  8.7% │ ▒▒▒▒▒▒▒▒▒░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░     -  / 22.8%
role:control-plane [0/1]    mem    14.3Gi │ ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░     -  /    -  │ ▒▒▒▒▒▒▒▒░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░     -  / 18.8%
                            cpu     3800m │ ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░     -  /    -  │ ▒▒▒▒▒▒░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░     -  / 15.8%
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
CLUSTER TOTAL               mem   247.3Gi │ ███░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░   7.3% /  5.6% │ ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░░░░░░░░░░░░░░░░░░░░░░░░     -  / 38.4%
                            cpu     66.8c │ ████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░   9.2% /  7.3% │ ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░░░░░░░░░░░░░░░░░░░░░░░░░     -  / 35.5%

▸ WORKER NODES  every node (a = hosting only)
                                                 │       CPU millicores       │                   MEMORY GiB                   │        node memory
POOL [ns nodes/all] / NODE STATUS    PODS ns/all │ nsUsed  nsReq  alloc   %al │  nsUsed   nsReq   nsLim   alloc   %al node% clReq% │ █ ns ▒ other ns requested ░ free
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
▸ pool-app [2/3]                             7/21 │   5298   3400  47400  11.2 │    14.6    10.8    25.2   175.8   8.3     -   44.8 │ ██▒▒▒▒▒▒▒▒▒▒░░░░░░░░░░░░░
  worker-a1                Ready             4/9 │   4740   2650  15800  30.0 │    12.6     9.2    20.1    58.6  21.5     -   47.6 │ █████▒▒▒▒▒▒▒▒░░░░░░░░░░░░
  worker-a2                Ready             3/4 │    558    750  15800   3.5 │     2.0     1.6     5.1    58.6   3.4     -    3.8 │ █▒░░░░░░░░░░░░░░░░░░░░░░░
  worker-a3                Cordoned          0/8 │      -      -  15800     - │       -       -       -    58.6     -     -   83.1 │ ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒░░░░

────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
NAMESPACE (4 nodes)                           14 │   6141   4850  47200  13.0 │    18.1    13.9    33.2   174.4  10.4     -      - │ ███░░░░░░░░░░░░░░░░░░░░░░
 legend nsUsed/nsReq/nsLim = this namespace.  alloc = allocatable.  %al = namespace share.  node% = whole node used.  clReq% = all namespaces requested.
```

Where the cluster numbers come from: allocatable from `get nodes`, usage from `kubectl
top node` (nodes.metrics.k8s.io), requests and pods per node from one
`get pods --all-namespaces` (node, phase and resources only, re-read every `-R` seconds).
Each is optional: when RBAC denies one, its columns show `-` and the header says so.
`--no-cluster` (`KDASH_CLUSTER=0`) skips the all-namespaces read.

Pool auto-detection tries `agentpool`, `cloud.google.com/gke-nodepool`,
`eks.amazonaws.com/nodegroup`, `karpenter.sh/nodepool`, `node.kubernetes.io/pool`,
`nodepool`, `node-pool`, `pool`, then any label containing `pool` (for example
`example.com/nodepool`), then node roles. Pin it with `--pool-label` or `KDASH_POOL_LABEL`.

### 3 - WORKLOADS

Pods per worker node grouped by owning workload (ReplicaSet hashes and CronJob job
suffixes are folded back to the Deployment / CronJob name), then the spread table.

```
▸ PODS PER WORKER NODE ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
    KIND        WORKLOAD                                      PODS READY  RST    CPUm   MEM Mi
▸ worker-a1  pool pool-app   pods 4 (ready 4)   cpu 4740m   mem 12.6Gi / req 9408Mi   21.5% of node
    DaemonSet   apps-log-shipper                                 1   1/1    0      30      180
    Deployment  order-svc-1-manager                              1   1/1    1    1710     3740
    StatefulSet order-svc-1-file-server-01-master                2   2/2    3    3000     9000
▸ worker-a2  pool pool-app   pods 3 (ready 3)   cpu 558m   mem 2038Mi / req 1600Mi   3.4% of node
    Deployment  order-svc-1-utility                              1   0/1    0       -        -

▸ WORKLOAD SPREAD / HIGH AVAILABILITY ───────────────────────────────────────────────────────────────────────────────────────────────────────────────
  KIND        WORKLOAD                                      PODS READY NODES MAX VERDICT                        MEM Mi  DISTRIBUTION (node:pods)
  CronJob     order-svc-1-housekeeping                         1     1     1   1 N/A                                 -  worker-a2:1
  DaemonSet   apps-log-shipper                                 2     2     2   1 PER_NODE                          350  worker-a1:1 worker-b1:1
  Deployment  order-svc-1-collector                            4     4     2   3 SKEWED                           2400  worker-a2:1 worker-b1:3
  Deployment  order-svc-1-dr-viewer                            1     0     1   1 SINGLE+NOT_READY                  280  worker-b2:1
  Deployment  order-svc-1-manager                              3     3     3   1 OK                               6517  worker-a1:1 worker-a2:1 worker-b1:1
  Deployment  order-svc-1-utility                              1     0     0   0 SINGLE+UNSCHEDULED+NOT_READY        -  -
```

| Verdict | Meaning |
|---|---|
| `OK` | replicas spread as evenly as the hosting nodes allow |
| `HA_RISK` | 2+ replicas, all on one node: one node failure takes the workload down |
| `SKEWED` | a node holds more replicas than an even spread would |
| `SINGLE` | one replica |
| `PER_NODE` / `N/A` | DaemonSet / Job, CronJob, bare Pod |
| `+UNSCHEDULED` `+NOT_READY` | pods pending placement / not ready |

### 4 - IP POOL

```
 IP POOL   namespace pod IPs, node IP blocks, subnets and service addresses
 pod IPs 11 in use   no IP 1   host-network 2   duplicate 0   subnets 4

▸ NODE IP BLOCKS (per worker node) ──────────────────────────────────────────────────────────────────────────────────────────────────────────────────
  NODE                           POOL           NODE IP          POD CIDR            CIDR# NSIPS  HOST CIDR USE    IP BLOCKS (observed /26)
  worker-a1                      pool-app        172.16.0.11      10.42.1.0/24          254     3     1 ░░░░░░░░░░  10.42.1.0/26
  worker-a2                      pool-app        172.16.0.12      10.42.2.0/24          254     3     0 ░░░░░░░░░░  10.42.2.0/26
  worker-b1                      pool-general   172.16.0.21      10.42.3.0/24          254     4     1 ░░░░░░░░░░  10.42.3.0/26
  worker-b2                      pool-general   172.16.0.22      10.42.4.0/24          254     1     0 ░░░░░░░░░░  10.42.4.0/26
```

It also lists the observed `/24` pod subnets, every service (ClusterIP, headless,
NodePort, LoadBalancer ingress, external IPs, ports) and every pod IP with a note:
`HOST_NETWORK`, `DUPLICATE`, `NO_IP`, or the pod status when it is not Running.
`CIDR#` is the node podCIDR size and `NSIPS` how many of those addresses this
namespace holds. IP blocks are derived from live pod IPs (Calico allocates /26 per node).

### 5 - MEMORY

```
 KDASH 4.4.0   1 PODS   2 NODE POOLS   3 WORKLOADS   4 IP POOL   5 MEMORY   6 NET & DISK IO    2026-10-16 06:43:58 IST
 ctx example-cluster-1   ns demo-test   match .*   poll 1s  spec 19s/30s  session 06:42:40 up 1m18s   sort mem ▼ high first
 MEMORY used   20.0Gi  req   13.9Gi  lim   33.2Gi   used/req  143.4%  used/lim   60.3%  ██████████████░░░░░░░░
 window 06:42:40 -> 06:43:58 IST (UTC+05:30)   1m18s, all since kdash started   samples 79 every 1s   z: 15m 1h 6h 24h all
► TIMELINE  06:42:40 -> 06:43:58 IST  (all since kdash started, host clock) ──────────────────────────────────
  MEMORY used - namespace                                                              zoomed: from 18.3Gi
  20.7Gi┤
        │                                                       ▄                         ▄
        │                                                 ▄     █       ▄  ▄        ▄█ ▄▄ ███▄ ██   ██    █  ▄
        │                ▄▄  ▄▄▄ █▄▄      █    ▄▄     ▄ ▄▄█     █       █▄▄█▄█   █▄▄██▄██ ████▄██▄▄ ██ █▄▄█▄ █
  19.5Gi┤     █     █   ███  ███▄███ █▄▄█▄█  ▄ ██▄▄██▄█ ███▄███▄█▄▄██  ▄██████▄▄▄█████████████████████████████
        │▄ ▄███   ███▄▄█████▄███████▄██████▄▄█▄████████ █████████████  ███████████████████████████████████████
        │█▄████▄██████████████████████████████████████████████████████████████████████████████████████████████
  18.3Gi└┴─────────────────────────────────────────────────┴─────────────────────────────────────────────────┴
         06:42:40                                      06:43:19                                       06:43:58
  events                                      !                                      ^
  now 20.0Gi  min 18.7Gi  avg 19.5Gi  max 20.2Gi @ 06:43:23
  request 13.9Gi (below)  limit 33.2Gi (above)  60% of limit
  EVENTS 3 in window   ! 1 critical   ^ 1 warning
  06:43:39       ^ STATUS           order-svc-1-manager-7d9f8c6b5-fghij      Running -> Pending on worker-a2
  06:43:09       ! OOMKILLED        order-svc-1-manager-7d9f8c6b5-abcde      restarts +2 (now 3), last exit OOMKilled
...
► MEMORY GROWTH FORECAST  (linear trend of the last 30m, a restart starts the trend again) ───────────────────
  POD                                  NODE         NOW    LIMIT   GROWTH/h  %LIM  LIMIT IN     REACHES LIMIT AT   TREND
  order-svc-1-file-server-01-master-1  worker-a1  3803Mi   8192Mi    +35.3Gi  46.4  7m17s        06:51:15           steady (r2 1.00, 79 samples)
```

- **Time charts** (memory and CPU, side by side on wide terminals): one bar per column, coloured
  by % of the limit (green < 50, blue < 75, magenta < 90, red >= 90). `=` is the limit and `-`
  the request when they fall inside the scale; a flat series is zoomed in so its movement shows
  (the axis says where the scale starts). Start, middle and end times on the axis, `!` critical
  and `^` warning events under it, then now / min / avg / max with the time of the peak.
- **Window**: `z` cycles all since kdash started, 15m, 1h, 6h, 24h (`--window`, `KDASH_WINDOW`).
  The charts read the session history (`KDASH_SAMPLE_EVERY`, default 15 s) and end at the clock.
- **Events**: the newest session events in the window with their time.
- **Forecast**: per pod, a least-squares trend over the last `KDASH_FORECAST_WINDOW` seconds
  (default 1800) of samples; a restart starts it again and noisy series are left out. It shows
  growth per hour, time left and the clock time the pod reaches its limit (red under 1 h).
  A linear estimate - caches and batch peaks level off, leaks do not.
- Below: per-node bars, top pods by memory, OOM risk (>= 90% of limit), pods whose last
  container exit was `OOMKilled`, pods without a memory limit, and memory by workload.

## Time: host clock everywhere

Every time kdash prints - header clock, session start and uptime, chart axes, peaks, events,
forecasts, and every time in the HTML reports - is the clock and time zone of the host running
kdash (`date`), written as `2026-10-16 06:43:58 IST`. `TZ=UTC kdash` shows UTC. awk has no date
functions on every system (mawk, busybox), so kdash converts epochs itself; the result is
checked against the C library on all three awks.

The HTML report starts in host time and has a switch for **browser time** and **UTC** (kept per
browser). Every chart shows its window `start -> end`, the duration and the number of samples,
per-series now / min / avg / max with the time of the peak, and red / orange markers for
critical / warning events (hover for the event). The range bar (15m / 1h / 6h / 24h / all) and
**drag-to-zoom** apply to all charts at once; double-click resets.

## Sorting, grouping, help

`s` cycles the sort key (`cpu`, `mem`, `cpupct`, `mempct`, `restarts`, `name`) and `o`
reverses it; the header shows the active order. It applies to resource lists: pods and their
workload groups, nodes inside each pool and the pools, workloads, the memory lists (CPU keys
map to memory there), namespaces, and the IO lists (cpu = network, mem = disk, restarts =
IOPS). Flags: `-s KEY`, `--reverse`. PODS groups pods under their workload (`w` or `--flat`
for one list). `?` explains the view on screen and lists every key.

## Without cluster-wide rights

Everything works with namespace-level roles; kdash tells you what each missing right costs:

| Missing right | What you still get |
|---|---|
| list pods in all namespaces | The cluster graph compares with every namespace **you can read** (current, recently used, kubeconfig contexts, `KDASH_NS_MAP`, the namespace list when allowed - up to `KDASH_NS_SCAN`, default 12), and a YOUR NAMESPACES table lists them namespace by namespace. With none readable, NODE POOLS shows this namespace only and folds empty pools into one line. |
| nodes.metrics.k8s.io | Other-namespace usage is replaced by other-namespace requests. |
| get deployments / statefulsets / daemonsets | WORKLOADS derives workloads from pod owners; desired replicas and rollout show `-`. |
| services/proxy, nodes/proxy | No IO view (see below). |

## Network and disk IO (view 6)

metrics-server has CPU and memory only, so kdash reads IO counters from the first source that
works, in the background every `KDASH_IO_EVERY` seconds (default 15), and shows rates between two
samples:

1. Prometheus `/federate` (plain text, cAdvisor series): `--prom-url URL` (read with curl from the
   management host), `--prom-svc [ns/]service:port` (through the API service proxy, needs
   `services/proxy`), or auto-detected in the namespace (`prometheus`,
   `victoria-metrics`, `thanos-query` services).
2. The kubelet cAdvisor endpoint of the nodes that run the namespace (needs `nodes/proxy`).

Per worker node: whole-node in / out / disk read / write / IOPS and this namespace's part of it;
per pod: in / out / disk / IOPS and share of the namespace traffic. The node detail lines in
NODE POOLS show the network numbers too, the session history records namespace in / out / disk,
and the HTML report has a NET & DISK IO tab and history charts. One-shot modes need two samples:
`--io-wait 20`. `--no-io` turns it off. Shortcut after install: `kdio`.

## Certificates and logins (view C)

`C`, `-v certs` or `--certs` answers one question: what expires next, and when.
It is read-only. TLS endpoints are checked with an `openssl` handshake and nothing
is sent after it; kubeconfig fields are read locally; CA bundles and cert-manager
status come from ordinary API reads. Tokens and keys are never printed or written
to disk - only their expiry, issuer and subject are kept.

| Group | What is checked |
|---|---|
| `KUBECONFIG` | cluster CA and client certificate from the kubeconfig (inline data or file) |
| `API` | the API endpoint `kubectl` connects to, plus webhook and API-service CAs |
| `NODES` | each node's kubelet endpoint (`:10250`) and its serving certificate |
| `INGRESS` | ingress hosts that terminate TLS |
| `CERT-MANAGER` | every `Certificate` object: ready state, renewal time and secret |
| `THIS HOST` | RKE2 certificate files under `KDASH_RKE2_DATA_DIR` (default `/var/lib/rancher/rke2`), when present and readable |
| `LOGIN` | bearer token (JWT `exp`), OIDC / kubelogin cached `id_token` and `refresh_token` |

Thresholds are `KDASH_CERT_WARN_DAYS` (default 30) and `KDASH_CERT_CRIT_DAYS`
(default 7). A certificate is `OK`, `WARNING`, `CRITICAL` or `EXPIRED`; a login is
`OK`, `WARNING` (under an hour) or `LOGIN NEEDED`. Rows that could not be read are
listed under **NOT CHECKED** with the reason (`unreachable`, `no-tls`,
`unreadable`, `keyring`, `skip verify`, `no expiry`), so a gap is never mistaken
for a pass. **FINDINGS** repeats everything inside the window, critical first, and
also surfaces `x509` errors found in Kubernetes events. **NEXT STEPS** prints the
read-only command to run; kdash never renews or changes a certificate.

A quick check (kubeconfig, API endpoint, CA bundles) runs in the background at
start and then hourly. When something is due it flashes once and adds a badge to
the header status line, for example `(2 critical, 3 expiring)`. `KDASH_CERT_CHECK=0`
turns the background check off.

For scripting, `--certs` exits `0` when nothing is inside the warning window, `1`
for a warning or a login that needs renewing, and `2` for anything critical or
expired:

```bash
kdash --certs >/tmp/certs.txt 2>&1 || echo "certificates need attention (exit $?)"
KDASH_CERT_WARN_DAYS=90 kdash --certs          # a wider window for a change freeze
```

## Namespace picker

`n` opens a framed namespace table with access status, pod counts when available,
the current/recent namespace and a reverse-video selected row. `j`/`k` or arrows
move, PgUp/PgDn page, `g`/`G` jump to the ends, and digits jump to a row. `/` enters
name filtering; Enter keeps the filter and Esc clears it. `t` accepts a namespace
name that is absent from the list, `r` rechecks access and `A` selects all namespaces.
Enter opens the selected namespace; `q`/Esc returns and `Q` quits kdash.

`d` opens the selected namespace and saves it as this context's default in
`$XDG_CONFIG_HOME/kdash.conf` (normally `~/.config/kdash.conf`), retaining other
settings. Future starts can use that mapping without reopening the picker. `x`
forgets the saved default for this context. This changes kdash's configuration,
not the kubeconfig's current context or namespace.

The namespace list comes from `get namespaces`. If that read is denied, kdash
offers names inferred from readable pod inventory, kubeconfig contexts, configured
mappings and recent selections; a typed name remains available. Switching rereads
the inventory and starts a new history session. Failed access retains the previous
namespace. `kdash -n`, `--pick-ns` and the installed `kdns` shortcut open this picker
at startup; it also opens when the context supplies no namespace or saved mapping.

## Colours

Glyphs: by default kdash uses only characters every common terminal font has (full and
shaded blocks, box lines, triangles), so PuTTY / MobaXterm with Courier New or Lucida Console
show bars and trends correctly; trends are drawn as a shade strip (light = low, solid = high).
`--glyphs full` uses the finer eighth-block sparklines, `--glyphs ascii` plain ASCII.

No yellow anywhere. The default theme `safe` reads on black and white terminals
(MobaXterm, PuTTY, xterm): green = ok / this namespace, blue = info / other namespaces,
magenta = warning / requested, bold red = critical, grey = secondary / free.
`--theme dark` (brighter, for black backgrounds), `--theme light` (darker blues, for
white), `--theme mono` (bold / reverse only), or `KDASH_THEME=...`; `T` cycles while running.

## Namespace report: every tab in one HTML, with history

While kdash runs live it records the namespace into a session folder
(`~/kdash_reports/sessions/kdash_<context>_<namespace>_<start>/`, newest 30 kept):

| File | Every | Holds |
|---|---|---|
| `ns.tsv` | 15 s | pods, healthy, restarts, CPU and memory used / request / limit, OOM risk, OOMKilled, no-limit, HA risk, skewed, nodes, pod IPs |
| `nodes.tsv` | 15 s | per worker node: namespace pods / CPU / memory, whole-node CPU / memory, allocatable |
| `pods.tsv` | 15 s | per pod: node, status, ready, restarts, CPU, memory, memory limit, workload |
| `events.tsv` | every poll | POD_ADDED, POD_REMOVED, STATUS, READY, RESTART, OOMKILLED, RESCHEDULED, OOM_RISK (>= 90% of limit) / OOM_RISK_CLEARED (< 85%), NODE state, FILTER, SESSION start / stop |

Press `x` (or `e` then Enter) at any time to write
`kdash_namespace_report_<context>_<namespace>_<stamp>.html`. One file, tabs switched
in the page (click, or keys `0`-`9`, `/` to search, link with `#nodes`, `#history`...):

| Tab | Content |
|---|---|
| `0` OVERVIEW | executive summary (verdict + plain-sentence findings), health cards for the whole namespace, Action Required across every table (critical first, with a copyable kubectl next step), memory and pod charts for the session, latest 15 events |
| `1`-`6` | Pods, Node Pools, Workloads, IP, Memory and Net/Disk IO: cards, searchable tables, CSV and original text; the MEMORY trend covers the whole session |
| `7` HISTORY | charts since kdash started: namespace memory and CPU (used / request / limit), memory per worker node, top 10 pods by peak memory, pods / healthy / restarts, risk counters; pod history table (min / avg / max / last memory, peak % of limit, CPU, restarts during the session, trend) - click a pod to chart it against its limit; full event timeline with severity filter and CSV |
| `8` FMEA | Action Priority summary and worksheet with scores, current evidence, access and effects; searchable/sortable tables and CSV |
| `9` SECRETS | certificate expiry, usage and rotation paths, Secret key metadata and findings; unavailable Secret reads remain visible |

HTML tab `7` is History; CLI key `7` is Alerts, represented by the Overview's summary
and action table. Services, storage, Kubernetes Events and explanations are included
as text/diagnostic data in `--report`, rather than additional namespace HTML tabs.
FMEA and Secrets collection for the combined report reuses results newer than
five minutes or performs fresh guarded reads. `KDASH_REPORT_EXTRAS=0` disables
these additions; an offline `--session-report` rebuild uses only saved resource
history and does not recreate live FMEA/Secrets tabs.

Charts have hover read-outs and click-to-hide legends; the file is self-contained
(no internet needed), works in dark / light and prints every tab.
The Overview ends with a *Data sources and coverage* panel (what was read and what your
rights did not allow); the **JSON** button exports every table plus the history.

```bash
kdash                              # leave it running ... press x whenever you need the report
kdash --session-report latest      # after quitting: rebuild from the last recorded session
kdash --session-report <DIR|NAME>  # any recorded session (no cluster access needed)
kdash --snapshot                   # one-shot all-tabs report; includes history if kdash is
                                   # running live on the same namespace elsewhere
kdhist / kdsnap                    # installer shortcuts for the two above
```

`KDASH_SAMPLE_EVERY=5` samples more often; `KDASH_SESSION_KEEP=60` keeps more sessions.
A long run stays bounded: when `pods.tsv` passes `KDASH_SESSION_MAX_MB` (default 64,
roughly 19 h for 200 pods at 15 s) every second older sample is dropped from the pod and
node history, keeping the newest hour at full resolution (logged as a COMPACT event).
Sessions are written with mode 700; quitting prints the session folder. A report from
a 300-pod, 8-hour session builds in about 3-13 s (mawk / gawk / busybox) and opens instantly.

## HTML snapshots (one report per view)

Each of views 1-6 can be saved as its own HTML report, in the same layout as the
HTML reports: header with context / namespace / result / signals,
meta chips (generated, output lines, tables, rows, operator, SHA256), clickable
metric cards that filter the main table, an **Action Required** table that collects
every critical / warning row, one section per table with search, sort and CSV
export, collection notes when a permission is missing, and the original text view
in a collapsible block.

| While running | |
|---|---|
| `^E` (Ctrl-E) | HTML menu: Enter (namespace report), `c` (current supported view), `2`, `25`, `135`... (one HTML per view), `a` (all six), `b` (combined bundle) |

```bash
kdash -v nodes --snapshot current  # node pools only
kdash --snapshot all               # six separate reports, plus index.html
kdash --snapshot 25                # node pools + memory
kdash --snapshot nodes,mem,ip      # by name
kdsnap all                         # shortcut: six separate reports
```

Files are written to `~/kdash_reports` (or `$KDASH_REPORT_DIR`), named like the
other reports, and `index.html` in the same folder lists them newest first:

```
kdash_pod_container_resources_<context>_<namespace>_<YYYYmmdd_HHMMSS>.html
kdash_node_pools_worker_nodes_<context>_<namespace>_<YYYYmmdd_HHMMSS>.html
kdash_workloads_per_worker_node_<context>_<namespace>_<YYYYmmdd_HHMMSS>.html
kdash_namespace_ip_pool_<context>_<namespace>_<YYYYmmdd_HHMMSS>.html
kdash_memory_dashboard_<context>_<namespace>_<YYYYmmdd_HHMMSS>.html
kdash_network_disk_io_<context>_<namespace>_<YYYYmmdd_HHMMSS>.html
```

| Report | Cards | Tables |
|---|---|---|
| Pods | total, healthy, with restarts, memory used, one card per pod STATUS | Pods, Containers |
| Node pools | pools, nodes hosting, namespace memory, share of node memory, node STATUS | Worker Nodes, Node Pools |
| Workloads | workloads, nodes hosting, one card per VERDICT (HA_RISK, SKEWED, ...) | Workload Spread and HA, Pods per Worker Node |
| IP pool | pod IPs, no IP, host network, duplicates, subnets, services | Pod IP Assignments, Node IP Blocks, Pod Subnets, Services |
| Memory | used vs limit, OOM risk, OOMKilled before, no limit, over request | Memory and OOM Risk, Memory by Worker Node, Memory by Workload |
| Net & Disk IO | source, availability and measured traffic / disk rates | Worker Nodes, Pod Network and Disk IO |

Tip: `KDASH_REPORT_DIR=$HOME/shared_reports` puts them next to your other reports.

## Reports

`kdash --report` (or `e` while running) writes:

```
~/kdash_reports/kdash_<context>_<namespace>_<YYYYmmdd_HHMMSS>.html     # dashboard
~/kdash_reports/kdash_<context>_<namespace>_<YYYYmmdd_HHMMSS>/
    pods.txt nodes.txt workloads.txt ip.txt mem.txt io.txt alerts.txt
    services.txt storage.txt events.txt explain.txt  # diagnostics
    fmea.txt fmea.csv                                # when report extras are enabled
    secrets.txt secrets.csv secrets.json             # same Secrets data as the HTML tab
    diagnostics/                                     # raw diagnostic TSV and read status
    tsv/  csv/                                        # every model table
    report.html  SHA256SUMS
```

The HTML is self-contained (no network): summary cards, then node pools, worker nodes,
workload spread, pods per node, memory risk, IP pool, subnets, IP blocks, services,
pods and containers. Every table has a live filter, click-to-sort headers and a CSV
button; percentage columns carry bars; risk values are colour-badged. Light and dark mode.

TSV / CSV tables: `pods`, `containers`, `nodes`, `pools`, `wl_node`, `workloads`,
`memory`, `ip`, `subnets`, `ipblocks`, `services`, `cluster_ns`, `io_pods`, `io_nodes`,
`meta`. Unknown values are `-` in
TSV and empty in CSV. CPU is millicores, memory MiB.
The combined namespace report also includes FMEA and Secrets tabs when collected;
their files above accompany the bundle. `KDASH_REPORT_EXTRAS=0` skips the extra
assessment and export work. Separate `--fmea -o json|html` and
`--secrets -o json|html` exports remain available.

## Shell and file copy (opt-in)

kdash reads the cluster by default. Interactive mode allows `kubectl exec` and `cp`
with your permissions: `S` opens a shell, `U` uploads and `D` downloads files or
directories. Enable it for the run, or press `X` in the dashboard, pod list,
inspector summary or log pane and type `y` or `yes`, then press Enter; `X` again turns
it off. The header shows the mode, and switches are audited as `INTERACTIVE_ON` /
`INTERACTIVE_OFF`.

```bash
kdx -n default                      # kdash -X: dashboard, with S / U / D enabled
kdsh -n default                     # kdash -X --shell-picker: Enter opens a shell
kdsh api -n default                 # one matching pod opens directly; otherwise a filtered list
kdsh api --container app -n default # choose a named container explicitly
kdash --allow-interactive            # same as -X
KDASH_ALLOW_INTERACTIVE=1 kdash      # or KDASH_ALLOW_INTERACTIVE=1 in ~/.config/kdash.conf
```

| Where | Action | What happens |
|---|---|---|
| Any dashboard view | `S` / `U` / `D` | select a pod in the live list, then a container when needed |
| Inspector / container picker | `S` / `U` / `D` | act on that pod, preselecting its remembered container |
| Command palette (`:`) | `shell [FILTER]` | shell-mode list; one matching pod opens directly |

The pod list refreshes while idle. Use arrows or `j`/`k`, digits to jump to a row,
`/` to match every typed word against pod/status/node, `u` for pods needing attention,
`s` to sort, `F` for structured filters and `?` for all keys. Plain words supplied to
`kdsh` filter this list; an extended regex retains the dashboard's pod filter.
Container selection is fetched for each pod. With multiple attachable containers,
the remembered choice is highlighted for confirmation; `--container NAME` skips that
choice when the named container exists.

The shell prefers Bash, falling back to `sh`. In Bash it pins a five-row identity
panel above the terminal, showing context, namespace, pod, container, node and the
resource values observed when attaching; those values are not a live metrics stream.
`exit` / Ctrl-D returns to the list or inspector, `kdswitch` returns to related pods
of the same workload, and `kdquit` quits kdash. The last two helpers and pinned panel
are Bash features; the `sh` fallback prints the connection information once.

Uploads start in the launch directory. Mark files or directories with Space,
press `u`, choose the container destination and review the route, selected items
and checks before confirming. The preflight checks required tools, readability,
destination writability, available space when it can be measured, and existing
destination names. Blocked checks prevent starting the transfer.

Downloads keep the original filenames by default and use the launch directory
(`KDASH_LAUNCH_DIR` overrides it). In the review screen, `f` cycles plain files,
ZIP when available, and tar.gz; `l` chooses another local directory and `n` renames
an archive. Existing names prompt for **replace** or **keep both**, which allocates
a name such as `report (2).txt`. ZIP uses optional host `zip` or `python3`.

The framed file browser supports `/` filtering, Enter/right to open a directory,
`h`/Backspace to go up, `p` to enter a path and `v` to preview the first 64 KiB.
Changing directories clears marks. Transfers show a progress bar, bytes and rate;
completed copies show 100% before the separate verification step. `q` cancels
copying or verification. Cancelled downloads remove temporary transfer files; already uploaded
files can remain in the container.

After copying, verification compares file counts, bytes and fingerprints on both
sides: SHA-256 when available, MD5 as a labelled fallback, or counts and bytes
when no checksum tool exists. Directory fingerprints include sorted file hashes,
paths, empty directories and symlink targets. Hardlinked contents are hashed once
while every filename is checked. Failed or incomplete verification returns a
failure status; downloads keep existing destinations until verification succeeds.
The result screen reports
verified, differing or unverified items and the method used. Archive downloads
also show the archive's local SHA-256 and its integrity check. A size-only check
does not prove matching contents.

Browsed transfers stream `tar` through `kubectl exec`; listings, previews and size
checks also use `exec` and count as writes under the guard. If browsing is unavailable,
kdash offers the typed-path `kubectl cp` flow. Both routes need `tar` in the image;
the browser also needs a usable `sh`. Names and paths are passed as arguments rather
than evaluated as host shell commands.

The [4.40.1 gallery](samples/cli_4401/README.md) shows the
[shell pod list](samples/cli_4401/25-shell-picker.png),
[shell inside the container](samples/cli_4401/26-shell-inside.png),
[download browser](samples/cli_4401/49-download-review.png) and
[upload browser](samples/cli_4401/27-upload-browser.png). The gallery's manifest
pairs each image with its raw live screen. Earlier typed-path and browser flows
remain in the [4.14.0](samples/cli_414/README.md) and
[4.19.2](samples/cli_419/README.md) historical galleries.

Worth knowing:

- **Permissions.** Both need `pods/exec` (`create`) under your own identity:
  `kubectl auth can-i create pods/exec`.
- **Transfers need `tar` inside the image.** Images without the required tools cannot
  use these flows. Reading logs in the inspector remains available when permitted.
- **The shell prefers `bash`** and falls back to `sh`. An image with no shell at all
  needs `kubectl debug -it <pod> --image=busybox:1.36 --target=<container>`.
- **Nothing enters the reports.** A shell's output and any copied file stay out of the
  model, the HTML report, the bundle, the session files and the exports. Only the fact
  that it happened is audited - `EXEC` `EXEC_END` `CP_UP` `CP_DOWN` `CP_END` with pod,
  container, direction, paths (credential-looking ones masked), bytes and exit code.
- **It is a write action** for Kubernetes: it runs with your RBAC, it is outside kdash's
  read-only guarantee, and it is not cut off by the read-request timeout or 12 s command cap.
- **The terminal is handed over cleanly:** kdash leaves the alternate screen, gives the
  real terminal to kubectl (so `-it` works, inside tmux too), and repaints afterwards.
  `exit` or Ctrl-D returns you to the list or inspector you came from.
- **Still refused while it is off.** The keys explain how to enable interactive mode;
  the kubectl guard refuses `exec` and `cp` with exit 126.

## Configuration

Later sources override earlier: `/etc/kdash.conf` -> `$XDG_CONFIG_HOME/kdash.conf` ->
environment -> flags.

```bash
KDASH_INTERVAL=2  KDASH_SPEC_TTL=30
KDASH_VIEW=nodes  KDASH_POOL_LABEL=example.com/nodepool  KDASH_TOPN=20  KDASH_HISTORY=120
KDASH_NODE_METRICS=0  KDASH_REPORT_DIR=/shared/kdash_reports
KDASH_NS_MAP="example-cluster-1=demo-namespace-0001 example-cluster-3=demo-namespace-0002"
KDASH_KUBECTL="kubectl --kubeconfig /etc/rancher/rke2/rke2.yaml"
```

Also honoured: `KDASH_NS`, `KDASH_CONTEXT`, `KDASH_KUBECONFIG`, `KDASH_FILTER`,
`KDASH_COLUMNS`, `KDASH_LINES`, `KDASH_WINDOW` (chart window), `KDASH_FORECAST_WINDOW`
(seconds of samples behind the memory forecast, default 1800), `KDASH_SAMPLE_EVERY`,
`KDASH_ALLOW_INTERACTIVE` (enables `S`/`U`/`D`; the same as `--allow-interactive`),
`KDASH_LAUNCH_DIR` (local starting directory for uploads and default download destination),
`TZ` (time zone of every clock), `NO_COLOR`, `KDASH_BELL=1` (bell on new critical events, same as `--bell`), `KDASH_ALERT_MEM` / `KDASH_ALERT_NET_MBPS` / `KDASH_ALERT_IOPS` (ALERTS view thresholds),
`KDASH_CERT_WARN_DAYS` (default 30) / `KDASH_CERT_CRIT_DAYS` (default 7) (CERTIFICATES thresholds),
`KDASH_CERT_CHECK=0` (no background certificate check or header badge),
`KDASH_RKE2_DATA_DIR` (RKE2 data directory read for local certificates, default `/var/lib/rancher/rke2`).

## Design notes

- **API cost.** Per poll: `top pod` (+ `top node` when permitted; a Forbidden answer
  stops further attempts). Pods, nodes and services are re-read every `-R` seconds.
  Everything else is local.
- **One model, many outputs.** Each fetch is joined once into TSV tables; the resource views,
  `-o tsv/csv`, the text bundle and the HTML all read the same tables, so numbers agree.
- **Safe joins.** Pipe-delimited jsonpath keeps a missing request / limit as an empty
  field, so values never shift onto the wrong container.
- **No flicker, no wrap.** Frames are rendered off-screen, clipped to the terminal width
  (colour codes and UTF-8 kept intact) and painted with cursor-home; `h` / `l` pan.
- **Safe failure.** A failed spec read keeps the last good copy; errors raised while the
  alternate screen is up are replayed after it is restored.

## Audit trail

Every run is audited. Nothing to enable, and no option switches it off.

| What is logged | Event |
|---|---|
| Start / end of every run: user, sudo user, uid, host, SSH client address, tty, context, namespace, mode, arguments (secrets masked), duration, exit code, signal | `START` `END` |
| Disclaimer shown / accepted / declined | `DISCLAIMER_*` |
| Every action in the live dashboard: view, sort, group, filter, detail, pause, poll interval, chart window, zoom, graphs, theme, help, quit. Scrolling and panning are not logged. | `VIEW` `SORT` `FILTER` ... `QUIT` |
| Namespace switches and picks, allowed or denied (with the API reason) | `NS_SWITCH` `NS_SWITCH_DENIED` `NS_PICK*` |
| Critical alerts raised while live | `ALERT` |
| Every HTML report / bundle / audit export written, with path, size and sha256 | `REPORT_HTML` `REPORT_BUNDLE` `AUDIT_EXPORT` |
| kubectl calls: total, failed, refused, writes, and the most used command shapes (templates shortened) | `KUBECTL` |
| Usage errors and runtime failures | `USAGE_ERROR` `FAIL` |
| Reading or verifying the audit log | `AUDIT_VIEW` `AUDIT_VERIFY` |
| **Interactive attachments** (opt-in): a shell, an upload, a download - pod, container, direction, paths (credential-looking paths masked), result | `EXEC` `EXEC_END` `CP_UP` `CP_DOWN` `CP_END` |
| An attachment refused or blocked while interactive mode is off | `INTERACTIVE_BLOCKED` |
| Interactive mode switched with `X`; transfer cancelled before copying | `INTERACTIVE_ON` `INTERACTIVE_OFF` `CP_CANCEL` |
| A certificate check run, and the background check that found something due (counts only, never a token) | `CERTS` `CERTS_WARNING` |
| FMEA assessment, access checks, site overrides, view changes and worksheet exports | `FMEA` `FMEA_ACCESS` `FMEA_SITE_OVERRIDE` `FMEA_VIEW` `FMEA_EXPORT` |

**Read-only guard.** Every kubectl call goes through a wrapper that allows only reads:
`get`, `top`, `describe`, `logs`, `version`, `api-resources`, `auth can-i` / `auth whoami`, and the
read-only `config` subcommands. Any other verb (`delete`, `apply`, `patch`,
`config set-context` ...) is refused with exit 126 and recorded as refused.

`exec` and `cp` are the only exceptions, and only when interactive mode is on
(`-X` / `--allow-interactive` / `--shell-picker` / the `X` key / `KDASH_ALLOW_INTERACTIVE=1`): while it is off they are refused
like any other verb, and the refusal says how to enable it. When it is on, the two of
them run without the 12 s command cap (an interactive session cannot live inside a
request timeout), every use is counted as a write in the audit summary, and reads stay
capped. Nothing else changes: no other verb is ever allowed, and kdash itself never runs
`edit`, `apply`, `delete` or `patch`.

**Where it is stored**

| Target | Default | Notes |
|---|---|---|
| Local | `~/kdash_reports/audit/audit_YYYYMM.log` (`KDASH_AUDIT_DIR`) | Mode 600 in a 700 directory. If it cannot be written, kdash falls back to `$TMPDIR/kdash_audit_<uid>` and warns. |
| Central | `/var/log/kdash/audit_YYYYMM_<user>.log` (`KDASH_AUDIT_CENTRAL`) | Used when the directory exists. A root install creates it with mode 1733, so every user can append their own file but nobody can list or read the others. For append-only files: `chattr +a /var/log/kdash/*.log`. |
| syslog | `logger -t kdash` | One line per event (`journalctl -t kdash`). `KDASH_AUDIT_SYSLOG=0` turns it off. |

Each line is tab-separated: TIME, EPOCH, SESSION, USER, REAL_USER, UID, HOST, FROM, TTY, PID, VERSION, CONTEXT, NAMESPACE, EVENT, DETAIL, CHAIN.

`CHAIN` is the first 16 hex digits of sha256(previous CHAIN + this line). Editing,
inserting or deleting a line breaks the chain from that point, and
`kdash --audit-verify` reports where. Removing whole lines from the end of a file is not
detectable from that file alone; the central and syslog copies cover it. Concurrent runs
are serialised with `flock`.

`KDASH_AUDIT_REQUIRED=1` (e.g. in `/etc/kdash.conf`) makes kdash refuse to run (exit 6)
when no audit file can be written.

```bash
kdash --about                     # author, disclaimer, where this run is audited
kdash --audit                     # last 40 events (--audit 200 for more)
kdash --audit-grep 'NS_SWITCH|REPORT'   # only matching events
kdash --audit-all                 # include the central log (root / auditors)
kdash --audit-verify              # check every chain - rc 1 when a file was tampered with
kdash --audit-report              # HTML (sessions, users, every event, chain status) + CSV
journalctl -t kdash --since today # syslog copy
```

## Exit codes

| Code | Meaning |
|---|---|
| 0 | success |
| 1 | runtime error (no kubectl, unreadable kubeconfig, a context that cannot be resolved, pod read failed, report or install directory not writable) |
| 2 | usage error (unknown option / view / format / theme / window, invalid regex, option missing its value) |
| 3 | no pods matched the filter |
| 4 | an OIDC login was due and kdash ran without a terminal (`KDASH_LOGIN_CHECK=0` skips the check) |
| 5 | disclaimer not accepted |
| 6 | `KDASH_AUDIT_REQUIRED=1` and no audit file writable |
| 126 | (kubectl wrapper) a verb that could change the cluster was refused |

`--certs` and `--check` reuse `1` and `2` for their own verdict, so a script can
gate on them: `0` nothing inside the warning window, `1` a warning or a login
that needs renewing, `2` something critical or expired. A usage error still exits
`2`, so check stderr when the distinction matters.

## FMEA and access review

Press `M`, or run `kdash --fmea`, to assess the built-in failure-mode catalogue
against the Kubernetes objects and signals available in the selected scope. It
covers pods, workloads, jobs, storage, services, ingress, networking, configuration,
autoscaling, disruption budgets, quotas, nodes, control-plane components,
certificates, admission webhooks and access. A row includes the failure mode,
current evidence, effect, possible cause and any confirming read commands.

`S` is severity, `O` occurrence and `D` difficulty of detection, each scored 1–10.
These scores and priority categories are project heuristics for operational triage.
The default ordering uses HIGH / MEDIUM / LOW Action Priority, then severity and
RPN (`S × O × D`). In the view, `s` cycles AP / RPN / severity sort, `t` cycles
resource kinds and `r` requests a fresh assessment. These scores guide review;
confirm a finding and its operational impact before acting.

```bash
kdash -n team --fmea                       # worksheet with evidence and next reads
kdash -n team --access                     # current user, permissions and coverage
kdash -n team --fmea --run 3                # run row 3's confirming read commands
kdash -n team --fmea -o csv > fmea.csv       # also tsv and json
kdash -n team --fmea -o html                # write a worksheet; print its local path
kdash -n team --fmea --fail-on medium       # exit 2 HIGH, 1 MEDIUM, otherwise 0
kdash -n team --fmea --since 30d            # daily summaries from locally saved runs
```

`--access` maps `kubectl auth whoami` / `auth can-i` results to catalogue checks.
Missing permissions, partial coverage and unavailable signals remain visible;
they do not establish a healthy object. CPU near its limit indicates throttling
risk; it does not measure throttling events. Missing volume metrics leave usage
unknown. Suggested Role / ClusterRole YAML is
printed for administrator review and is never applied by kdash.

FMEA saves local history under `$KDASH_REPORT_DIR/fmea/runs/`, scoped by context
and namespace. Occurrence is marked estimated when fewer than seven days of runs
are available. The default lookback is 30 days and retention is 90 days;
`KDASH_FMEA_SAVE=0` disables saving. Site files at `/etc/kdash-fmea.tsv` and
`${XDG_CONFIG_HOME:-$HOME/.config}/kdash-fmea.tsv` override catalogue fields or add
manual rows. The `kdash.io/criticality` label and site criticality entries adjust
severity. See the [operating guide](DEVOPS_USER_GUIDE.md#review-failure-modes-and-access)
for configuration and exact gate exit codes.

## Changes in 4.40.1

- The search box (`/`) keeps only the matching rows of every table in every
  view, with the workload, pod and container rows they belong to, until Esc.
  Tab switches to find only, then to the pod-name filter.
- The search ignores case for every pattern. `e` opens the Events view, and
  Ctrl-E opens the HTML menu (the status bar shows `^E menu`).

## Changes in 4.39.0

- Table headers stay visible while scrolling within a section. Section titles,
  chart labels, the data status strip and picker headers are easier to distinguish.
- The pod inspector groups conditions, container requests and limits, and
  container states into tables. Describe, Events, Why and cross-container search
  use structured headings. Log colours distinguish timestamps, source labels and
  severity. Empty panes explain the result and suggest the next key.
- Help highlights keys and pages on short terminals. Press Space to advance
  or `b` to go back when the pager is shown.
- Audit verification batches SHA-256 work. Kubelet I/O detection retries once
  node inventory is available.

## Changes in 4.37.0

- Dashboard search with matching-line navigation and a separate pod-name filter.
- Cross-container, workload and namespace log searches; older kubelet log files
  when readable; explicit coverage, timeout and cap indicators.
- Quick screen/full-content log exports, session export history and editable
  prompts with session history.
- Fixed terminal colour roles, changed-line redraws, cached views, background
  model builds and parallel inventory reads.
- Secret certificates in the Certificates view, longer configurable Secrets
  reads, Helm-history exclusion and UTC expiry formatting.
- FMEA and Secrets tabs in the live combined HTML report, with corresponding
  worksheet files in report bundles; offline session rebuilds retain saved
  resource history without recollecting these live additions.
- Earlier versioned downloads, screenshots and report evidence remain available.

## Changes in 4.28.1

- Added FMEA (`M`, `--fmea`, `kdfmea`) with catalogue checks, severity / occurrence /
  detection scores, Action Priority, current evidence and confirming reads.
- Added `--access` and `: access` to show the current user's read permissions and
  coverage gaps, with suggested read-only RBAC printed for review.
- Added CSV, TSV, JSON and separate HTML worksheets, `--fail-on` pipeline gates,
  saved-run trends (`--since`), site overrides and criticality adjustments.
- Earlier version downloads, report galleries and raw validation evidence remain
  available under their recorded versions.

## Changes in 4.27.4

- Cleanup checks the exact helper command, UID, run tag and process birth time
  before signalling stale helpers. A separate attempt tag protects the active
  login, including detached helpers, while completion checks run. This cleanup
  uses Linux procfs and is best effort; helpers that discard the tag can remain.
- Choosing `c` to continue without login pauses background reads and automatic
  retries until `L`. Failed issuer discovery adds a DNS, TLS or network hint.
- kdash reads helper metadata and cache expiry without exporting cached tokens
  or private keys. The login helper's own stderr is displayed, including sign-in
  URLs and device codes; arbitrary plugin output is not sanitized by kdash.
- Existing runbooks, instant checks, certificate expiry, inspector mode switching,
  file transfers and reports remain available. Earlier galleries retain the
  version recorded when they were captured.

## Changes in 4.27.3

- New **RUNBOOK** view (`R`, `-v runbook`, `--runbook [NAME]`): step-by-step
  procedures printed with this cluster's own names filled in - control-plane
  nodes, namespace, pods, etcd snapshot files and the login issuer are read from
  the cluster and substituted into the commands. Topics: `etcd-restore`,
  `cert-rotate`, `node-notready`, `api-unreachable`, `oidc-login`.
- New **CHECK** view (`K`, `-v check`, `--check`): one page with every finding
  right now - API health, nodes, pods, services and routes, storage,
  certificates, etcd snapshots - each numbered and paired with the read commands
  that confirm it. `--check --run N` runs finding `N`'s read commands and prints
  their output. Every command is printed with its scope, and step 1 always
  captures current state before anything else.
- New **OIDC login handling** (`L`, and automatically at start when a login is
  due): the issuer, client id and cached-token state are read from the kubeconfig,
  the login URL is shown, the device-code flow is driven with stand-in browsers
  so the URL is never lost, and API reads resume when the login completes. Without
  a terminal kdash exits `4` rather than blocking. `KDASH_LOGIN_CHECK=0` skips the
  start-up check, `KDASH_LOGIN_AUTO=0` requires the `L` key.
- `R` and `K` also appear as workbooks of readings inside `--check`, so a single
  findings list can drive a repair without switching views.
- `-v runbook` accepts `R`, `rb`, `runbook`, `runbooks`; `-v check` accepts `K`,
  `check`, `triage`, `now`.
- Every finding carries a stable hint key, so the same object is not given the
  same command twice inside one list. Read-only commands are marked `read`,
  anything that changes the cluster or a node is marked `CHANGE` and is only
  printed, never run.

## Changes in 4.24.1

- New **CERTIFICATES** view (`C`, `-v certs`, `--certs`): what expires next and
  when, across the API endpoint, kubeconfig client certificate and CA, node
  kubelets, webhook and API-service CAs, cert-manager `Certificate` objects,
  ingress hosts, RKE2 files on this host, and your login (bearer token, OIDC /
  kubelogin). Read-only: TLS handshakes only, and tokens are never printed or
  written to disk.
- Thresholds `KDASH_CERT_WARN_DAYS` (30) and `KDASH_CERT_CRIT_DAYS` (7) grade
  every row `OK` / `WARNING` / `CRITICAL` / `EXPIRED`, with `LOGIN NEEDED` for a
  login. Rows that could not be read are listed under **NOT CHECKED** with the
  reason, so a gap is never mistaken for a pass.
- A background quick check (kubeconfig, API endpoint, CA bundles) runs at start
  and hourly, flashes once and adds a header badge such as
  `(2 critical, 3 expiring)`. `KDASH_CERT_CHECK=0` disables it.
- `--certs` exits `0` / `1` / `2` for nothing due / warning or login / critical or
  expired, so it can gate a pipeline. Every run is audited as `CERTS`.
- `-v certs` accepts the aliases `C`, `cert`, `certificates`, `tls` and `expiry`;
  tab completion lists the new view and flag.

## Changes in 4.23.2

- `X` enables or disables interactive mode from inspector summary and log panes.
  The header shows read-only or interactive mode, and the key panel shows the
  actions available in that mode. Help includes the toggle and shell/file keys.
- `X` and `Q` remain responsive while inspector data or logs are being fetched.
- Enabling mode accepts a complete `y`, `Y`, `yes` or `YES` line followed by Enter.
  Esc, `q`, Ctrl-C and Ctrl-D cancel. Confirmation consumes the whole line so its
  Enter key cannot open a pod or shell after the prompt closes. The prompt fits
  an 80-column terminal. Disabling mode remains immediate and audited.
- Fresh 4.23.2 evidence uses separate terminal and HTML galleries; the 4.23.1
  captures, raw evidence and versioned downloads remain available.

## Changes in 4.23.1

- Framed namespace, pod, container, inspector and file screens with column
  borders, reverse-video selection, grouped key panels and width-aware clipping.
  Unicode and ASCII frames follow the selected glyph mode; themes retain the
  terminal's own background. Doctor, Services, Storage, Events and explanations
  also use bordered diagnostic tables.
- Namespace navigation uses arrows, pages, row jumps and explicit `/` filtering;
  `d` saves a per-context default and `x` clears it.
- Inspector context, pod/container identity, status and resource data are grouped
  into a framed header. Pane/read/move hints wrap as whole key-label pairs.
  `+` expands the fetched log tail fourfold and `A` requests all retained logs,
  both still bounded by the configured byte cap. Logs wrap long lines by default;
  `W` toggles wrapping. The initial tail is 5,000 lines (`KDASH_LOG_TAIL`, up to
  1,000,000) and the byte cap is 8 MiB (`KDASH_LOG_LIMIT_BYTES`, up to 256 MiB).
  `/`, `n`/`N`, `&`, log levels, follow and explicit `w` export remain available.
- Transfers add tool/permission/space checks, boxed reviews and results, progress
  bars, SHA-256/MD5 or size-only verification, and plain-file downloads by default.
  Downloads resolve existing names with replace or keep-both choices; archive
  formats remain optional.
- Printed investigation commands retain the selected context and kubeconfig.
  Installer reruns retain their own managed shortcut names and explain when a
  fresh shell or PATH update is needed.
- The synchronized standalone CLI, five source modules, embedded installer and
  uninstaller share this version. Fresh WSL live evidence and current screenshots
  are indexed in [artifacts](artifacts/README.md) and [samples](samples/README.md).

## Changes in 4.19.2

- `kdx` enables interactive mode; `kdsh [FILTER]` starts the live shell-mode pod list.
  One matching pod opens directly, and `: shell FILTER` uses the same flow.
- The live pod list supports word search, attention filtering, sorting, row jumps and
  direct inspector actions. Container choices are refreshed and remembered per pod.
- `X` switches interactive mode during a run; `Q` quits from navigation screens.
  Container Bash sessions show a pinned identity panel and provide `kdswitch` / `kdquit`.
- Upload/download browsers select multiple files or directories, preview files,
  review destinations and overwrite cases, show progress and expose cancellation.
  Downloads support ZIP, tar.gz and plain files; uploads show a size comparison.
- Structured filters follow the effective pod status and resolved workload names.
  Filter changes update the retained model, active filters appear in exports, and a
  workload-only filter retains matching workloads with zero pods.
- Shared title bars and width-aware diagnostic tables cover the dashboard, pickers,
  Events, explanations, doctor, services and storage. Session exit shows context,
  namespace, duration and the retained report location.
- Installer shortcuts preserve occupied shell names and user aliases. The guard runs
  through Bash on hosts with a `noexec` temporary directory; interactive streams drop
  read-request timeouts, and worker shutdown terminates child processes.

See [CHANGELOG.md](CHANGELOG.md) for the source update and [RELEASES.md](RELEASES.md)
for publishing it as a versioned release. Existing galleries remain historical evidence.

## Changes in 4.14.0

New: **opt-in interactive attachments.** `S` opens a shell in a container, `U` uploads a
file into one, `D` downloads a file out of one - from the pod list (pick the pod, then
its container), from the inspector (the pod and container on screen) and from the
container picker. They are off by default and enabled with `--allow-interactive` (`-X`)
or `KDASH_ALLOW_INTERACTIVE=1`; while they are off the guard still refuses `exec` and
`cp` with exit 126 and a hint. See [Shell and file copy](#shell-and-file-copy-opt-in).

Everything about the mode is written down: the guard's only two exceptions, the missing
12 s cap for an attachment, the `writes` counter in the `KUBECTL` audit summary, and the
new `EXEC` `EXEC_END` `CP_UP` `CP_DOWN` `CP_END` events with pod, container, direction,
paths (credential-looking ones masked) and exit code. `INTERACTIVE_BLOCKED` records an
attempt made while the mode was off. Shell output and copied files never enter the model,
a report, a bundle, a session or an export.

## Changes in 4.13.0

From an alert to evidence to the next read-only check, without leaving kdash.

- **Doctor** (`kdash --doctor`, `: doctor`): kubeconfig, context, endpoint (user info and query
  strings are never printed), pods, nodes, services, EndpointSlices, PVCs, Events and the Metrics
  API are probed separately. A missing Metrics API is reported as a capability gap, not as a
  failure: requests, limits and object health remain available. Failures are classified as RBAC
  denied, authentication, TLS, unreachable endpoint or timeout, each with a next read-only check.
  Exit status 1 when pods or the local report directory cannot be used.
- **Resilient refresh:** collection runs in a background worker and a complete snapshot is adopted
  only when the worker finishes, so slow API calls never block the keyboard. A failed read keeps
  the last good inventory, backs off (2, 4, 8 ... 32 s) and recovers on its own. The header shows
  `Data pods=fresh|STALE age=Ns metrics=available|unavailable`. A read that succeeds with no pods
  now replaces the old pods; a failed or partial read never does.
- **Inspector:** `Enter` / `i` opens a pod picker, then summary, containers, events, `describe` and
  current / previous logs, and `q` returns to the same row. `kdash --inspect POD -n NS` prints the
  same summary. Logs are opt-in (`--container NAME --logs current|previous`), bounded by
  `KDASH_LOG_TAIL` (200, max 2000) and `KDASH_LOG_LIMIT_BYTES` (64 KiB, max 1 MiB), and are never
  written to reports or session files.
- **Inspector: find, containers and follow.** `/` finds in the pane you are in (context kept,
  matches highlighted, count in the header), `n`/`N` jump between matches, `&` shows only the
  matching lines, `L` filters by log level (ERROR, WARN, INFO, DEBUG), `f` follows a log pane
  (reload every `KDASH_INSPECT_FOLLOW`, default 5 s), and `w` exports exactly what you see to
  `$KDASH_REPORT_DIR/inspector/` for a ticket. `c` opens the container picker: every container
  of the pod, including init and debug containers, with readiness, restarts, current state, last
  exit reason and image; `1`-`9` opens one directly and `l`/`p` go straight to its logs. A
  lowercase pattern ignores case (`/error` finds `ERROR` and `error`); anything with an uppercase
  letter or a regex character is used exactly as written.
- **Command palette and structured filters:** `:` opens a palette of fixed handlers (it never runs
  shell text). `F` or `--selector`, `--status`, `--node`, `--workload`, `--unhealthy` filter pods.
- **Events and explanations:** `E` / `--events` list real Kubernetes Events (reason, object, count,
  first / last seen, deduplicated, never merged across resources). `!` / `--explain [POD]` groups
  warnings into scheduling, storage, probe, image, restart and memory hypotheses. Each one shows
  the observed fact, a *possible* explanation, and the next read-only command. Timing alone is
  never presented as a cause, and denied Events access shows unknown coverage, not "no events".
- **Services (`8`):** Ingress -> Service -> EndpointSlice -> ready pods, with selector mismatch,
  selected-but-unready, missing named target port, selectorless, ExternalName and headless cases.
  Denied EndpointSlice access is reported as unknown, never as zero backends.
- **Storage (`9`):** PVC -> PV -> StorageClass with bound / pending claims, `claimRef` mismatches,
  `WaitForFirstConsumer`, declared mounts (including init containers), PVC conditions and recent
  storage Events. Measured usage appears only when a configured Prometheus (`--prom-url`,
  `--prom-svc`) or the existing IO source supplies `kubelet_volume_stats_*`; otherwise it is
  `unknown`, never zero. Allocation and usage are always labelled separately.
- **Fixed:** `-A` / `--all-namespaces` was placed before the verb, so kubectl rejected it. It now
  follows the resource (`get pods --all-namespaces`).
- **One dashboard, one header.** Views 8, 9, `E`, `!` and doctor now draw the same header and
  status bar as views 1-7: the tab bar, the host clock, the context / namespace / poll line, the
  health line and the `AUDITED` marker. The tab bar lists every view when the terminal has room
  (`8 SVCS 9 STOR E EVENTS ! WHY` at 170 columns, full names from 200), keeps the previous
  seven-tab bar when it does not, and the author credit gives way instead of wrapping the line.
  `?` still explains the view on screen.
- Requires nothing new: Bash 4+, `kubectl`, `awk`. Still read-only; the wrapper refuses any verb
  that could change the cluster.

Download an exact version (older versions stay available) from
[Releases](https://github.com/dheer629/kdash/releases) - see [RELEASES.md](RELEASES.md).

## Changes in 4.12.0

New view **7 ALERTS** (`7`, `-v alerts`): a live critical summary of every section on one page.

- **Verdict line:** CRITICAL / WARNING / HEALTHY, critical and warning counts, NEW alerts (first seen in the last 30 s), alerts cleared in the last 5 minutes, and the thresholds in use.
- **Sections:** one line each for PODS, MEMORY, NODES, WORKLOADS, IP and TRAFFIC, with a red / magenta / green dot and the key live numbers (memory and traffic with trend sparklines).
- **Active alerts:** critical first, then new first. Each row shows the age, section, object, signal, the live value that fired the rule and the pod trend, with the **kubectl action** on the line under it.
  - Pods: CrashLoop / image errors / Pending / not ready / restarts or OOMKilled in the last 5 min / CPU >= 90% of limit.
  - Memory: >= 90% of limit (critical), >= 80% (warning), limit reached within 6 h (forecast), no limit, namespace >= 90% of its limits.
  - Nodes: NotReady, cordoned, memory >= 90 / 80%, CPU >= 90%.
  - Workloads: degraded, unscheduled, HA risk, rollout running.
  - IP: duplicate IP, no IP, pod CIDR >= 90% used.
  - **Live traffic:** node NIC >= 100 MiB/s, node IOPS >= 3000, a pod carrying >= 50% of the namespace traffic, a pod traffic spike (3x the previous sample).
- **Hysteresis:** an active alert clears only when the value falls 3 to 5 points under its threshold, so alerts do not flap.
- **Cleared:** alerts that stopped in the last 5 minutes, with how long they lasted.
- **Live top consumers:** top 5 pods by memory % of limit, CPU % of limit and traffic (with share bars).
- `-v alerts --once` prints the page; `-o tsv|csv` gives the alert table (SEVERITY, SECTION, OBJECT, SIGNAL, VALUE, FIRST_SEEN, ACTION) for scripts and tickets. `--snapshot 7` writes the namespace report, whose overview holds the same summary and action table.
- Thresholds: `KDASH_ALERT_MEM`, `KDASH_ALERT_NET_MBPS`, `KDASH_ALERT_IOPS`.

## Changes in 4.11.0

Author, disclaimer and audit.

- **Author:** Dheeraj V. Shown in `--help`, `--about`, the live header (160+ columns), the help screen, every HTML report footer, the installer and the README.
- **Disclaimer:**
  - The first interactive run asks to type `yes`. Acceptance is stored per user and audited.
  - Non-interactive runs print it on stderr until it is accepted (`--accept-disclaimer` / `KDASH_ACCEPT_DISCLAIMER=1`).
  - Every HTML report ends with a disclaimer panel naming the user who generated it and the audit session.
- **Audit trail:** start/end, every dashboard action, namespace switches (allowed/denied), alerts, reports with sha256, kubectl call summary, failures. Stored in the local, central (`/var/log/kdash`) and syslog logs, hash-chained. Viewed with `--audit`, `--audit-verify` and `--audit-report` (HTML + CSV).
- **Read-only guard:** every kubectl call goes through a wrapper that refuses mutating verbs.
- **Live dashboard:**
  - The status bar shows `AUDITED`.
  - A start notice names the audit session.
  - The help screen explains the audit.
- **Installer:**
  - As root, it creates `/var/log/kdash` (mode 1733).
  - `/etc/kdash.conf` lists the audit settings.
  - It prints the author and the disclaimer.
- New exit codes: 5 (disclaimer declined), 6 (audit required but not writable).

## Changes in 4.10.0

Graphs wherever the data allows.

- **PODS view (live).**
  - A TIMELINE at the top charts namespace CPU and memory over the session: request/limit lines, event markers, now/min/avg/max. The `z` key sets the window; the new `c` key hides or shows the graphs.
  - Every pod detail line starts with a **CPU and memory sparkline**: the last 40 session samples plus the live value. Memory is coloured by % of the pod's limit, and `pk` is the peak.
- **WORKLOADS view (live).** Each workload gets a CPU and memory sparkline, summed over its pods.
- **HTML Pods tab.**
  - Namespace CPU and memory charts.
  - A **selected pod** chart pair (CPU and memory against request and limit). It opens on the pod closest to its memory limit; click any pod row to switch.
  - An inline CPU/memory sparkline next to every pod name.
- **HTML tabs.** Every tab now opens with time charts:
  - NODE POOLS: memory per worker node, namespace vs cluster
  - WORKLOADS: CPU and memory per workload (top 8, summed over pods)
  - IP POOL: pods/health/restarts and risk counters
  - MEMORY: namespace memory, top pods, pod memory heatmap
  - NET & DISK IO: network and disk rates

  The charts hide automatically when the report has no session history (single `--snapshot` without a live run).

## Changes in 4.9.0

Live dashboards hardened for production terminals (80 to 200+ columns).

- **Responsive header.** Tabs, context line and health line wrap by segment and never cut mid-word. Under 130 columns the tabs shorten (`PODS NODES WLOADS IP MEM IO`). Under 110 columns the header goes compact: no poll/session fields (they are in the status bar), short health labels (`rst oom oomk nolim wl ev15m`) and no mini bars.
- **Status bar by priority.** In order: alert, live clock + data age, view/rows, then key hints, which drop whole entries to fit. It now spans the full width, and a heartbeat dot replaces the `| / - \` spinner.
- **Edge markers.** A dim `›` at the right edge means the line continues (pan with `l`); `‹` at the left means the view is panned (`>` / `<` with `--ascii`).
- **Pinned header and footer while panning.** `h`/`l` move only the body; switching view resets the pan.
- **Critical alerts.** A new critical session event (OOMKilled, OOM risk, CrashLoop, NotReady node ...) turns the status bar red for 30 s: `ALERT 22:54:58 OOMKILLED <pod> (+N more critical)`. `--bell` / `KDASH_BELL=1` also rings the terminal bell.
- **Small terminals.** Below 60x12, kdash shows a "terminal too small" screen with clock and namespace instead of a broken frame; it recovers on resize.
- The memory heatmap no longer overflows its right edge (restart counts stay visible).

## Changes in 4.8.0

HTML reports: clearer data, easier hand-off.

- **Executive summary** at the top of the Overview tab: a verdict bar, gauges for memory, CPU and share, and finding tiles (count + affected pods/nodes as chips; hover shows full name and status). It covers not ready, pods at 90% or more of the memory limit, OOMKilled, forecast ETA, degraded workloads, NotReady nodes, HA risk, missing limits, restarts and the last critical event.
- **Action table, critical first.** Every action row now has a **Next step** column. It gives the kubectl command for that status (the reason shows on hover), for example `logs --previous` for CrashLoopBackOff, `describe pod` for OOMKilled or Pending, `top pod --containers` for OOM risk, and `describe node` for NotReady. Clicking a command copies it.
- **Readable details.** Action rows show `restarts 5 · node worker-b2 · pod ip …` instead of raw column names.
- **Data coverage** chips (bottom of the Overview: green = read, orange = denied or missing, hover for detail, full table folded underneath). They record what each source returned: pods, pod metrics, nodes, node metrics, other namespaces (all / readable / selected, plus the names you cannot read), their usage, workloads, services, IO, session history and clock. A reader can tell at a glance whether a "-" means *zero* or *not allowed*.
- **JSON export** button. Downloads every table on every tab (typed numbers, readable column names) plus the session history and time zone, ready for tickets, scripts or `jq`.
- Succeeded / Completed pods are shown neutral instead of red; the header pill reads `critical N  warning N`.

## Changes in 4.7.0

- Namespace rights only: NODE POOLS compares this namespace with **every namespace you can
  read** - found with `kubectl auth can-i list pods` (no failed reads), read in parallel, up to
  `KDASH_NS_SCAN` (30). Their pod metrics (`kubectl top pod -n`) give the "used" side of the
  comparison graph, the node bars (other readable namespaces used) and the namespace table, so
  the right graph moves even without node metrics.
- Header line "namespace share of all N namespaces you can read": memory / CPU used and
  requested and pods of this namespace against all of them.
- NAMESPACES / YOUR NAMESPACES table: CPU used, MEM used, % of the memory used by all of them,
  bar = share of the memory used (this namespace green).
- With cluster-wide rights, `kubectl top pod --all-namespaces` adds usage per namespace to the
  table (skipped silently when forbidden).
- `--compare ns1,ns2` / `KDASH_COMPARE_NS`: compare with exactly these namespaces.
- Session history and HTML: "your namespaces used" / "selected namespaces used" series, HTML
  namespace table with usage, comparison panel with the readable namespaces' usage.

## Changes in 4.6.0

- Live status bar with timers: spinning LIVE clock (host time), seconds to the next refresh, age
  of the metrics, spec age, last fetch duration and poll interval. The bar turns red when
  metrics fail or the data is older than 3 polls + 10 s, magenta while paused.
- `P` pauses the live refresh (data frozen, every view / sort / scroll / report still works);
  `+` / `-` change the poll interval (1 to 60 s) while running.
- MEMORY: pod memory heatmap - one row per pod, one column per time slice of the chart window,
  shade + colour = % of the memory limit, `!` = restart in that slice, start / middle / end times.
- Time charts: faint time guides at 1/4, 1/2 and 3/4 of the window, ticks on the axis.
- HTML: pod memory heatmap on the HISTORY tab (follows the time window and zoom, hover for
  values, click a row to chart the pod); "x ago" next to the generation time; every event shows
  how long before the report it happened.

## Changes in 4.5.0

- Namespace picker: every listed namespace is checked with `kubectl auth can-i list pods`
  (parallel, cached); namespaces you can open come first, the others are marked `x` and refused
  inside the picker with the reason. A namespace that fails to open (startup `-n` picker or `n`)
  returns to the picker with the error instead of exiting. Only namespaces that opened are added
  to the recent list. `KDASH_NS_PROBE=0` turns the check off, `KDASH_NS_PROBE_MAX` (80) bounds it.
- Namespace switch resets the IO source, rates and IO history (they used to carry over from the
  previous namespace; a Prometheus service is looked up per namespace).
- NODE POOLS without cluster-wide rights: the right graph shows this namespace against its own
  limits (memory and CPU, new pools.tsv column `NS_CPU_LIM_m`) instead of staying empty.
- Auto zoom: small shares (a namespace using 1% of a big pool) are magnified x2..x100 so the bars
  move; % values stay true; `Z` / `--no-zoom` / `KDASH_ZOOM=0` for true scale. Node memory bars are
  zoomed when other-namespace usage is not readable. Same in the HTML report.
- Partial node metrics: a NotReady node without metrics no longer blanks cluster / pool "used";
  the measured nodes are summed and the header says `node metrics for X of Y nodes`.
- Sorting: MEMORY view worker nodes follow the sort key (pools, nodes, workloads, pods, namespaces,
  IO tables already did).
- Health line under every view header: ready pods, restarts, OOM risk, OOMKilled, pods without a
  memory limit, CPU / memory against limits with bars, degraded / rolling workloads, events of the
  last 15 minutes.

## Changes in 4.4.0

- Host clock everywhere: header date / time / zone, session start and uptime; HTML reports in
  host time with a host / browser / UTC switch (before, the HTML used the browser zone).
- MEMORY: memory and CPU time charts with start / middle / end times, window line, request and
  limit lines, auto-zoom, event markers and peak time; session events list; memory growth
  forecast with the time each pod reaches its limit. `z` / `--window` chart window.
- NET & DISK IO: network in / out and disk read / write time charts.
- HTML: chart header with window and sample count, per-series statistics, event markers with
  hover details, shared range buttons and drag-to-zoom, forecast table in MEMORY, growth and
  limit time in the pod history table.
- Fix: two reports written in the same second with a seconds stamp starting with 0 (e.g.
  `_011931`) failed with "value too great for base".

## Changes in 4.3.0

- Sorting fixed and extended: `name` sorts A-Z, keys apply to every view (they used to change
  only the PODS list), new key `restarts`, `o` / `--reverse`, active order in the header.
- PODS grouped by workload (`w` / `--flat`), wider pod-name column (no more `~` cut-offs),
  container names no longer white (invisible on white terminals).
- WORKLOADS redesigned: workload objects read (desired / ready / updated replicas, rollout,
  images, cron schedule), pods listed under each workload, pods-per-node matrix, new verdicts
  DEGRADED, ROLLING, SCALED_TO_0, SUSPENDED.
- Namespace-level mode: readable namespaces stand in for the cluster when cluster-wide reads are
  forbidden; YOUR NAMESPACES / NAMESPACES table; NODE POOLS lists nodes without this namespace in a
  compact OTHER NODES table and folds empty pools; cluster graph hidden when nothing compares.
- New view 6 NET & DISK IO (Prometheus federate or kubelet cAdvisor), `--prom-url`, `--prom-svc`,
  `--io-wait`, `--no-io`; IO in node detail lines, session history and the HTML report.
- Glyphs safe for PuTTY / MobaXterm fonts by default (`--glyphs full|ascii`); `?` help screen.

## Changes in 4.2.0

- NODE POOLS redesigned: namespace and cluster summary, two comparison graphs per pool
  (this namespace vs all namespaces, memory and CPU), every node listed (key `a`),
  `PODS ns/all` and `clReq%` columns, wider node names, distinct bar colours and glyphs
  for this namespace / other namespaces used / other namespaces requested / free.
- Cluster-wide data: one `get pods --all-namespaces` read (requests per node, pool and
  namespace), node allocatable and node metrics combined; new `cluster_ns.tsv` table and
  `CL_*` columns in nodes.tsv / pools.tsv; `--no-cluster`.
- Namespace picker: `n` key, `kdash -n` / `--pick-ns`, automatic when the context has no
  namespace, recently used namespaces remembered per context; live switching restarts the
  session history for the new namespace.
- Colour themes `safe` (default) / `dark` / `light` / `mono`, `--theme`, `T` key; yellow removed
  from the terminal and from the HTML report.
- HTML report: Namespace vs cluster panel and cluster cards on NODE POOLS, every node listed
  (grey when empty), namespace vs cluster charts (memory and CPU) on OVERVIEW / HISTORY.
- Session history also records cluster requested / used / allocatable.

## Changes in 4.1.0

- Session recorder: a live run keeps namespace totals, per-node and per-pod samples and change events
  (added / removed / status / restarts / OOMKilled / rescheduled / OOM risk / node state) on disk.
- Namespace report: one HTML with OVERVIEW, the five views and HISTORY (interactive charts, pod
  history, event timeline). `x` writes it live; `--snapshot` with no selection writes it one-shot;
  `--session-report [latest|DIR]` rebuilds it after kdash exits. New shortcut `kdhist`.
- `x` now writes the all-tabs report (`e` then `c` still saves only the view on screen);
  `--snapshot current` replaces the old no-argument behaviour.
- Live piped mode (`kdash | head`, a closed pager) now exits instead of looping.
- Fixed: IP POOL showed a file name as POD_CIDR under gawk when nodes are not readable;
  a no-match filter rendered an empty table instead of the message under busybox awk.
- Installer creates `~/.bash_profile` (loading `~/.bashrc`) when a home has no login profile at all.

## Changes in 4.0.0

- New views: NODE POOLS, WORKLOADS (per-node placement + HA spread), IP POOL, MEMORY (live).
- `-v/--view`, `-o tsv|csv`, `--report`, `--pool-label`, `--top`, `--no-node-metrics`.
- Live keys: `1`-`5`/`Tab`, `x` HTML snapshot of the view, `e` snapshot menu, `/` filter, `h`/`l` pan, `0`.
- `--snapshot [all|1-6|names]`: one self-contained HTML report per view, plus `index.html`.
- HTML dashboard export with filter / sort / CSV per table; text + TSV + CSV bundle with SHA256SUMS.
- Pod detail line shows pool, pod IP, owning workload and last termination reason;
  container rows show waiting reason (CrashLoopBackOff, ...) and last exit (OOMKilled, ...).
- Option values are validated (view, format, sort key, numbers, regex) with exit 2.
- Works on busybox awk (3.x used `%*s`, which busybox does not support).
- Installer replaces every older kdash (binaries moved aside, shell functions / aliases overridden), puts v4 first
  on PATH, verifies a real login shell runs v4 (`--check`), adds `kdpods`, `kdnodes`, `kdwl`, `kdip`, `kdmemlive`,
  `kdreport`, no longer takes over `kd` when it is already `kubectl describe`, and writes the namespace map.

## Project

| | |
|---|---|
| Documentation | [DevOps user guide](DEVOPS_USER_GUIDE.md) - install, run, capture, export, troubleshoot · [Explainer](KDASH_EXPLAINER.txt) - how to read each view and its evidence |
| Screenshots and samples | [samples/](samples/README.md) - every view, the HTML reports, and how they were produced |
| Raw evidence | [artifacts/](artifacts/README.md) - the recorded run: logs, captures, sessions, reports and audit trail |
| Changes | [CHANGELOG.md](CHANGELOG.md) |
| Contributing | [CONTRIBUTING.md](CONTRIBUTING.md) - issues and pull requests are welcome; `main` is protected and only the maintainer merges |
| Security | [SECURITY.md](SECURITY.md) - default read-only guard and explicit interactive exceptions; report problems privately |
| Code of conduct | [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) |
| Ownership | [.github/CODEOWNERS](.github/CODEOWNERS) - every path is owned by [@dheer629](https://github.com/dheer629) |
| Continuous integration | [.github/workflows/ci.yml](.github/workflows/ci.yml) - Bash syntax, installer payload, uninstall tests, checksums, no credentials, README links |

### Repository layout

```text
kdash                 the whole CLI (one Bash file)
kdash-bundle.sh       installer (embeds kdash byte for byte) + the uninstaller
kdash-uninstall.sh    standalone uninstaller
src/                  source modules built into kdash (runtime, events, health, inspector, interactive)
tests/                fixture tests for the installer and runtime features
RELEASES.md           how versions are published and downloaded
scripts/              capture, render, redact, validate and checksum helpers
                       (scripts/validate-all.sh checks everything in one go)
samples/              published screenshots and HTML samples
artifacts/            the recorded validation run: logs, captures, reports, audit
DEVOPS_USER_GUIDE.md  how to install, run, capture, export and troubleshoot
KDASH_EXPLAINER.txt   how to read each view and its evidence
.github/              CI, issue and pull-request templates, CODEOWNERS
```

Free to use, free to fork, free to change your own copy: MIT (see below). This
repository itself stays under the maintainer's control - see
[CONTRIBUTING.md](CONTRIBUTING.md).

## License

MIT.

## Author

**Dheeraj V** - *Dheeraj Vishwakarma* - GitHub: [@dheer629](https://github.com/dheer629)

- Author of kdash: one Bash file, nine resource views plus diagnostics, read-only by default through `kubectl`, and every
  run audited. The dashboard header (`by Dheeraj V`), `kdash --about`, the installer
  and the HTML reports all name the same author.
- Repository: <https://github.com/dheer629/kdash> - issues and pull requests:
  <https://github.com/dheer629/kdash/issues>
- The screenshots in this README come from the recorded runs published in
  [`artifacts/`](artifacts/README.md); how they were captured, and what was redacted
  before publication, is documented in [`samples/README.md`](samples/README.md) and
  [`artifacts/README.md`](artifacts/README.md).
- Licence: MIT (see above).
