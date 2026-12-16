# kdash DevOps user guide

This guide describes the kdash 4.40.1 source in this repository. kdash is a Bash terminal dashboard that reads Kubernetes objects and metrics through `kubectl`. Its reports preserve observations so an operator can investigate and decide what to do next. Container shells and file transfers are explicit exceptions to the default read-only guard (`-X` / `--allow-interactive`, `--shell-picker`, or the `X` key). They run with your permissions, are counted as writes and keep their output out of automatic reports. They can change files and application state inside a container.

The current source can be installed with `git clone https://github.com/dheer629/kdash.git`,
`cd kdash`, `sha256sum -c SHA256SUMS`, then `bash kdash-bundle.sh`.
Run `exec bash -l` to load shell shortcuts and completion. Versioned downloads in
[RELEASES.md](RELEASES.md) describe already published releases; committing source
does not itself publish new release assets.

## What the recorded run actually produced

The captured validation run below used 4.12.0. See the
[4.40.1 feature checklist](docs/VALIDATION-4.40.1.md) for the current results.

The following evidence table describes the exercise on 2026-10-18 in the WSL Ubuntu distribution as user `demo`, against the local vcluster context `devops-admin@local-cluster` (one visible node, `dev`, v1.30.4), with kdash 4.12.0 whose sha256 is `2213bf63f5a6c9c21be49e084fea1cce77e5b9e223acfed6b1e85c7972bd7dc0` both installed and in the repository. The recorded run is `artifacts/wsl-validation-20261018-134816/`; `artifacts/latest-run.txt` names it.

| Step | Measured result | Evidence |
|---|---|---|
| Inventory | Ubuntu 24.04 on WSL2, bash 5.2.21, tmux 3.4, kubectl client v1.30.4, gawk 5.2.1, 15 namespaces | `logs/01-preinstall.log` |
| Uninstall | `.bashrc` block removed (backup written), completion, shell integration and `~/.local/bin/kdash` removed; a login shell no longer finds kdash | `logs/02-uninstall-preview.log`, `logs/03-uninstall.log`, `logs/04-uninstall-verification.log` |
| Data kept by the uninstall | configuration, disclaimer acceptance, reports, sessions, audit log (`28469` bytes, 101 events, chain intact), startup backups | `logs/04-uninstall-verification.log` |
| Reinstall | installer self-check passed, `--check` OK, a fresh login shell runs 4.12.0, installed sha256 equals the repository file's | `logs/05-install.log`, `logs/06-install-verification.log` |
| Live run | `orders-service-e2e` (27 pods), `ml-service-prod` (4 pods), `gitops-core` (7 pods) each ran live for 329 measured seconds and exited 0 | `run-metadata.json`, `RUN_INVENTORY.md` |
| CLI evidence | views 1-7 captured for every namespace (21 screens, 50x170 each) as ANSI plus plain text | `<namespace>/cli/0N-*.ansi` and `.txt` |
| HTML evidence | 10 HTML reports per namespace: the live all-tabs namespace report, six one-shot view snapshots plus index, the combined report, and the audit report with CSV | `<namespace>/reports/`, `<namespace>/audit/` |
| Session records | one recorded session per namespace with 5-second history samples and the model tables | `<namespace>/reports/sessions/` |

`artifacts/` holds that raw evidence, `samples/cli_419/` holds the 55 screens of the **historical 4.19.2 interface and what it does** (screens 01-31: all nine views, `E` events, `!` explanations, the command palette, the doctor, the inspector with find and only-matches, the `?` help, two 100-column layouts and the opt-in interactive mode; screens 32-55: the dashboard controls, the HTML/report/bundle/audit exports and the one-shot modes) with their raw captures in `artifacts/view-screens-20261031-051739/` and `artifacts/operation-screens-20261031-062953/`, `samples/html419/` holds the HTML those runs produced with browser screenshots of its pages, `samples/cli/` holds rendered screenshots of the seven 4.12.0 CLI views per namespace, `samples/cli_413/` holds the 22 screens of the 4.13.1 views and inspector (services, storage, events, explanations, doctor, find, container picker) with their raw captures in `artifacts/feature-screens-*`, and `samples/html/` holds the HTML reports with checksums. `samples/cli_4281/` records 4.28.1 and includes the runbook, check and certificates screens; the 4.24.1, 4.23.2 and older galleries support historical observations.

## Current 4.40.1 validation and visual changes

<!-- CURRENT_LIVE_RESULT -->
Run `live-e2e-v4401` records **327 passed live checks**, **33 passed browser checks** and **137 CLI terminal screenshots**, with companion ANSI replays, from the installed kdash 4.40.1 in namespace `kdash-e2e`.
[Inspect the recorded checks](artifacts/live-e2e-v4401/checks.tsv).
<!-- END_CURRENT_LIVE_RESULT -->

The run covers 200 baseline checks plus 127 extension checks, 31 Secrets checks,
33 browser checks and all 21 fixture suites; 137 terminal screenshots are
published with native grabs and ANSI replays. The extension checks include the
search box keeping only the matching rows, its find-only mode and the row
filter recorded in quick exports.

The 4.40.1 run used a single-node k3s cluster in the release build workspace
(context `kdash-local`); its [notes](artifacts/live-e2e-v4401/REDACTION.md) list
the cluster settings, including the small kubelet log size that makes logs rotate
within the run. Current screenshots include native xterm windows captured live
on an isolated Xvfb display, plus separately labelled ANSI replays. They preserve
actual namespace names and values. The test runner uses its own kubeconfig and
tmux socket; it does not rewrite the user's default Kubernetes context.

The local cluster has one node, so this run validates displayed placement and
capacity data without proving behavior across multiple nodes. CPU/memory comes
from metrics-server and I/O rates from two real kubelet cAdvisor samples. Bound
and Pending PVCs exercise storage joins; volume usage remains unknown when the
local provisioner supplies no volume-usage metric. Prometheus-source and denied
read behavior also have deterministic regression coverage.

The local cluster uses certificate authentication. OIDC flow tests use controlled
credential helpers and process fixtures; they do not establish
that a real identity provider completed authentication.

The current live run is named by [`artifacts/latest-e2e.txt`](artifacts/latest-e2e.txt).
Its `results.json`, `checks.tsv`, `inventory.json` and `captures.tsv` record the
installed version, real Kubernetes inventory, checks and every screen.
[`samples/cli_4401/`](samples/cli_4401/README.md) contains the corresponding terminal
screenshots and [`samples/html4401/`](samples/html4401/README.md) contains report output.
See the [feature checklist](docs/VALIDATION-4.40.1.md) for coverage and results.
The [4.39.0 terminal gallery](samples/cli_4390/README.md),
[4.39.0 HTML reports](samples/html4390/README.md),
[4.37.0 terminal gallery](samples/cli_4370/README.md) and
[HTML reports](samples/html4370/README.md) record that earlier version.
The release-time [4.27.4 terminal gallery](samples/cli_4274/README.md),
[HTML reports](samples/html4274/README.md) and
[original run](artifacts/live-e2e-20261107-083145/results.json) remain available
with their original captures and checksums.
The [4.27.3 terminal](samples/cli_4273/README.md),
[4.27.3 HTML](samples/html4273/README.md),
[4.24.1 terminal](samples/cli_4241/README.md),
[4.23.1 terminal](samples/cli_423/README.md) and
[HTML](samples/html423/README.md) galleries remain available. The older five-minute
exercise below remains labelled 4.12.0; the 4.19.2 galleries also retain their
recorded version.

In 4.39.0, the active dashboard table keeps its column labels visible below the
main header while you scroll. As you move to the next table, its labels take over.
The `?` help screen highlights keys. When the pager is visible, Space advances,
`b` goes back, and other keys return to the calling screen. The command palette
opened with `:` lists available commands and descriptions.

In pod detail, `s` shows aligned condition, resource and state tables. `d`, `e`
and `!` use section headings to highlight Describe, Events and Why information.
`l` and `p` show log timestamps and severity colours. The `F` search results also
use colour to distinguish source labels and per-log outcomes. The empty-pane
message identifies possible next keys. Exports produced with `w` or `>` use plain
text.

4.23.1 introduced boxed tables and reverse-video selection to namespace, pod, container,
inspector and file screens. Titles, table borders, aligned columns and grouped key
panels share one width-aware layout. Whole key-label pairs wrap together. ASCII
glyph mode and monochrome/light/dark themes remain selectable.

In the namespace picker, arrows or `j`/`k` move, PgUp/PgDn page, `g`/`G` jump,
digits select a row, `/` filters and `t` accepts an unlisted name. Enter opens it;
`d` opens it and saves this context's default in kdash.conf; `x` forgets the default;
`r` refreshes access checks and `A` opens all namespaces. `q`/Esc cancels and `Q`
quits. Saved defaults do not edit kubeconfig.

In 4.23.2, `X` also works directly in the inspector summary and log panes.
The header shows read-only or interactive mode and the key panel/help lists the
available actions. Type `y`, `Y`, `yes` or `YES`, then Enter, to enable mode;
Esc, `q`, Ctrl-C and Ctrl-D cancel. `X` disables immediately. The entire response
is consumed by the prompt, so Enter cannot open a pod or shell after it closes.
`X` and `Q` also respond while an inspector object/log read is pending.

## Search, logs and quick exports in 4.37.0

Press `/` in any dashboard view to search its complete rendered body, including
rows outside the visible window. Every pattern ignores case - `node`, `Node` and
`NODE` find the same lines - and expressions use extended regular-expression
syntax. Enter keeps the search, `n` / `N` move
through matching lines, and Esc clears it. While a search is active, `n` moves to
the next match; close it with Esc before using `n` for the namespace picker.

Since 4.40.1 the search box keeps only the matching rows. As you type, every
table in every view shows just the rows that match, and the filter stays while
you switch views and while data refreshes, until Esc. A matching pod keeps its
workload line, its detail line and its containers, and a matching workload keeps
all of its pods. Titles, column headers, legends, charts and totals stay; the
DATA SOURCES tables are never filtered. A table without a match shows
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

## 1. Open the correct environment

In PowerShell:

```powershell
wsl --list --verbose
wsl -d Ubuntu
```

In Ubuntu WSL, enter this checkout:

```bash
cd '/workspace/kdash'
```

The runtime needs Bash 4 or newer, `kubectl`, `awk`, and coreutils. The dashboard itself does not require Python or `jq`. A direct Prometheus URL additionally needs `curl`. Metrics, network counters, and cluster-wide comparisons depend on APIs and permissions, not just installed commands.

```bash
bash --version | head -n 1
command -v kubectl awk sha256sum
kubectl version --client
kubectl config get-contexts
```

Inspect context names without dumping credentials or the full kubeconfig. Use an explicit context in commands instead of relying on whichever context another tool last selected:

```bash
ctx='devops-admin@local-cluster'
ns='orders-service-e2e'
kubectl --context "$ctx" get namespaces
kubectl --context "$ctx" -n "$ns" get pods -o wide
kubectl --context "$ctx" -n "$ns" top pods
```

A vcluster only exposes the nodes, objects, metrics, and proxy endpoints configured for that virtual cluster. Its node and capacity views should be interpreted within that visibility; they are not automatically a complete account of the underlying host cluster.

## 2. Uninstall an existing copy, preserve evidence, then install

Find how the current shell resolves the command and preview the selected installation:

```bash
type -a kdash || true
bash kdash-uninstall.sh --dry-run
```

The default non-root prefix is `~/.local/bin`. For an installation in a different prefix, pass the same `--prefix DIR` to both removal and installation. A separate system installation in `/usr/local/bin` belongs to the root install path and is not removed by the default user uninstall.

For a normal user reinstall, save the command output and preserve the exit status of commands piped through `tee`:

```bash
set -o pipefail
mkdir -p artifacts/reinstall-logs
bash kdash-uninstall.sh --dry-run 2>&1 | tee artifacts/reinstall-logs/uninstall-preview.log
bash kdash-uninstall.sh 2>&1 | tee artifacts/reinstall-logs/uninstall.log
bash kdash-bundle.sh 2>&1 | tee artifacts/reinstall-logs/install.log
bash kdash-bundle.sh --check 2>&1 | tee artifacts/reinstall-logs/install-check.log
bash -lc 'type -a kdash; kdash --version'
```

Run the installer only after the uninstall exits successfully. The uninstaller removes the selected binary, its completion, and matching shell integration. It backs up shell startup files before removing setup blocks. It retains configuration, disclaimer acceptance, reports, recorded sessions, audit logs, old-binary backups, and startup backups. Existing dashboard processes continue until they exit. Keep those prior records in their original location when collecting evidence; copy only the relevant records into the run artifacts.

Open a fresh Ubuntu terminal, or run `exec bash -l`, after reinstalling. A previously loaded function, alias, or command cache can otherwise make the shell report an old command. The installer check uses a fresh login shell to verify resolution. `--no-shell` installs or removes the binary without replacing the current user's shell setup; it is useful for managed environments that maintain their own startup files.

The separate test suite exercises uninstall behavior in temporary home directories and uses a stub `kubectl`:

```bash
bash tests/test-uninstall.sh
```

### Run the whole cycle automatically (what produced artifacts/)

`scripts/wsl-validation.sh` performs steps 1-5 of this guide in one command on WSL Ubuntu: it inventories the host and cluster, previews and runs the uninstall, verifies that the binary is gone and the data survived, reinstalls and verifies, then runs kdash live in one tmux session per namespace for the requested number of minutes while capturing views 1-7, exporting the all-tabs HTML with `x`, quitting with `q`, and finally writing the session rebuild, the one-shot snapshots, the evidence bundle and the audit report for each namespace.

```bash
cd '/workspace/kdash'
bash scripts/wsl-env-probe.sh                    # read-only inventory, nothing changes
bash scripts/wsl-validation.sh --minutes 5 \
  --namespaces "orders-service-e2e ml-service-prod gitops-core"
```

It writes `artifacts/wsl-validation-<timestamp>/` with `logs/` (one log per step), `run.log`, `<namespace>/{launch.sh,terminal.raw.log,cli/,reports/,audit/}`, `controller-actions.json`, `run-metadata.json`, `RUN_INVENTORY.md` and `status.txt` (`RUNNING`, `DONE`, `DONE_WITH_FAILURES` or `ABORTED`). It is safe to re-run and never modifies the checkout. Long runs should be detached, because a terminal that closes stops a foreground process:

```bash
setsid nohup timeout 2700 bash scripts/wsl-validation.sh >/tmp/kdash-validation.log 2>&1 </dev/null &
```

Two behaviours of this version are worth knowing before you script it yourself:

* `--accept-disclaimer` only records the acceptance and then continues into the live dashboard, so it does not exit on its own. For unattended runs, accept through `KDASH_ACCEPT_DISCLAIMER=1` together with a mode that terminates (`--once`, `--snapshot`, `--report`), or accept once interactively.
* a detached tmux server keeps the geometry and configuration it was started with, so a run that needs 170x50 panes must start its own server. The script ends a leftover server and waits for it to disappear first; otherwise captures include a status line and the wrong height.

On the Windows side, two helper scripts turn the saved evidence into the published samples:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/render-cli-samples.ps1  -RunDirectory artifacts/<run-id>
powershell -ExecutionPolicy Bypass -File scripts/collect-html-samples.ps1 -RunDirectory artifacts/<run-id> -Screenshot
```

The first replays every saved ANSI capture into a PNG under `samples/cli/<namespace>/` (it needs Python with `pyte` and `Pillow`; the images are renders of the captured screen, not operating-system window screenshots). The second copies the HTML reports byte for byte into `samples/html/<namespace>/`, writes `samples/html/SHA256SUMS`, and optionally takes real browser screenshots of the main pages with Microsoft Edge in headless mode.

### Publishing a run without your environment names

`scripts/redact-run.sh` replaces environment-specific names - the kubeconfig
context, the namespaces and the pod prefixes derived from them - across a run, its
samples and the documentation, using a private mapping file that stays outside the
repository:

```bash
printf 'old-context\tnew-context\nold-namespace\tnew-namespace\n' > /tmp/map.tsv
bash scripts/redact-run.sh --check --map /tmp/map.tsv artifacts samples README.md
bash scripts/redact-run.sh         --map /tmp/map.tsv artifacts samples README.md
```

It rewrites text files, gzip-compressed captures, and the names of files and
directories. Images carry names as pixels, so re-render them afterwards
(`render-cli-samples.ps1`, `collect-html-samples.ps1`, `make-sample-gallery.ps1`),
refresh the raw-capture hash manifest and regenerate the checksums.

Two things to state when publishing a redacted run:

* an audit hash chain no longer verifies once its bytes change, so record the
  verification result **before** redacting (the run's own `logs/13-audit-*.log`
  does that) and say that the published copies are redacted;
* the script rewrites text files, gzip captures and file and directory names, but
  it cannot rewrite an image: re-render the screenshots from the redacted captures
  afterwards. Anything not in your mapping stays as it is - the standard cluster
  namespaces, the node name, addresses and measured values - so decide explicitly
  whether those may be published.

## 3. Start a namespace session

From a fresh Ubuntu shell:

```bash
ctx='devops-admin@local-cluster'
ns='orders-service-e2e'
export TZ=Asia/Calcutta
export KDASH_REPORT_DIR="$PWD/samples/$ns"
export KDASH_SAMPLE_EVERY=5
mkdir -p "$KDASH_REPORT_DIR"
kdash -c "$ctx" -n "$ns" -i 5 -R 30
```

Read and accept the disclaimer on the first interactive run. For an unattended run after accepting its terms, `--accept-disclaimer` supplies that acceptance explicitly. `-i 5` polls usage every five seconds; `-R 30` reloads object specifications every thirty seconds. `KDASH_SAMPLE_EVERY=5` records history at approximately five-second intervals. API latency and collection work can make the actual cadence longer.

Keep the session running for at least five minutes of recorded observations. Visit views `1` through `7`; press `x` near the end to export history, then `q` to exit cleanly. Confirm the first and last sample timestamps in the saved session rather than assuming a five-minute process timeout guarantees five minutes of samples.

Repeat with `ns='ml-service-prod'` and `ns='gitops-core'`, or run them in separate terminals using a separate `KDASH_REPORT_DIR` for each. Separate sessions make the histories easy to attribute. Pressing `n` changes namespace interactively and begins a new history session for the selected namespace.

**Version note:** kdash 4.12.0 had a kubectl argument-order defect on the all-namespaces `-A` route, so use `-n NAME` there. It is fixed in 4.13.0 (`kdash -A` now runs `get pods --all-namespaces`). On any version, do not interpret a failed `-A` command as evidence that every namespace is empty or inaccessible; run `kdash --doctor` first. Some older README/help examples also say that `--snapshot all` generates five files; the implementation now generates six standalone view reports.

## 4. Read the CLI views

| Key / `-v` name | What to inspect | How to interpret it |
|---|---|---|
| `1` / `pods` | Pod/container status, readiness, restarts, measured CPU and memory, requests and limits | Use container rows to identify which part of a pod is consuming resources. A pod total can hide one container near its limit. A restart count is cumulative; compare successive observations and events for recent change. |
| `2` / `nodes` | Namespace usage/request share per pool and node, allocatable capacity, other namespace usage, node state | Namespace usage and whole-node usage have different denominators. Read the legend and data-coverage notes. Auto zoom can enlarge a small bar visually while its percentage remains unchanged; `Z` selects true scale. |
| `3` / `workloads` | Desired/ready replicas, rollout state, pod placement and spread | `HA_RISK` flags two or more replicas concentrated on one node. `SKEWED` marks uneven placement. These signals need context about node count, scheduling constraints, and intended topology. A local single-node cluster cannot demonstrate multi-node resilience. |
| `4` / `ip` | Pod IPs, service addresses, per-node/subnet distribution, no-IP, host-network and duplicate signals | Pending pods may legitimately have no IP yet. Host-network pods can share a node address. Investigate duplicates in context before concluding that the network is broken. |
| `5` / `mem` | Namespace CPU/memory charts, request/limit lines, pod risk, memory by node/workload, OOMKilled history, growth forecast | A past OOMKilled observation is historical evidence, not proof of a current OOM. Forecasts extrapolate recent samples; they are not a guarantee that a pod will hit its limit. Five minutes is a short diagnostic window. |
| `6` / `io` | Network ingress/egress, disk read/write and IOPS, node totals and namespace/pod shares | Rates need two counter samples. The source is Prometheus/cAdvisor, not metrics-server. A missing source or denied proxy is unavailable data, not zero traffic. A pod's large share of very small traffic may be operationally harmless. |
| `7` / `alerts` | Overall verdict, section health, active/cleared alerts, age, trend and suggested investigation commands | Start here for triage, then use the detailed views. Warnings include missing limits and topology concentration. `HEALTHY` means no rule fired on visible data; it is not a complete service health test. Suggested commands are displayed for an operator to inspect and run. |
| `8` / `services` | Ingress, Service, EndpointSlice and pod relationships | Selectors and readiness are configuration evidence; they do not prove DNS or end-to-end connectivity. Denied reads give unknown coverage. |
| `9` / `storage` | PVC, PV, StorageClass, mounts and storage Events | Declared capacity is allocation. Measured usage is available only when the metrics source supplies it. |
| `E` / `events`, `!` / `explain` | Kubernetes Events and possible explanations with next checks | Events can expire or be incomplete; a hypothesis is not a proven cause. |
| `M` / `fmea`, `: access` | Catalogue failure modes, project S/O/D priority heuristics and the user's read coverage | Confirm findings against their evidence. Missing permissions or signals remain unknown; CPU near a limit is a risk signal rather than measured throttling. |

Use `kdash --doctor` for read-only connection and capability checks. Services,
storage, Events, explanations and doctor use tables fitted to the terminal width.
Their status colours distinguish failures, warnings, unknown coverage and healthy
observations. The shared title bar shows context, namespace and the current mode.

Structured filters (`F` or `--selector`, `--status`, `--node`, `--workload`,
`--unhealthy`) are AND-combined with the pod regex. Status uses the effective value
shown in the table: `Terminating`, `Evicted`, waiting reasons and `NotReady` all
match. Node is exact, including `(unscheduled)`. Workload accepts an extended regex
against a name or `Kind/name`, with Deployment/CronJob ownership resolved from pod
owners. A workload-only filter can still show a matching workload scaled to zero.
`--unhealthy` excludes ready Running and successfully completed pods. Labels require
a fresh API read; other filter changes reuse the retained inventory and rebuild the
model. Active filter descriptions appear in headers and generated reports.

### Requests, limits, usage, and missing values

Requests are declared resources used for scheduling. Limits are configured caps. Usage is a measurement obtained through the metrics API. They answer different questions and can legitimately differ.

CPU values such as `250m` mean 250 millicores, or 0.25 of a CPU core. Memory uses binary units such as MiB and GiB; exported numeric memory tables use MiB. A percentage labelled `%LIM` divides usage by the configured limit. A percentage labelled `%al` divides namespace usage by node or pool allocatable capacity. Compare matching labels and units.

`-`, an empty exported field, or a coverage warning can mean unknown, unset, not sampled, or not permitted. Do not replace these with zero. A missing memory limit means that this limit-based risk calculation is unavailable; it does not mean unlimited physical memory is available. High CPU relative to its limit indicates potential throttling pressure; it does not measure throttling events directly. Memory near its limit signals risk, while OOMKilled status or events provide stronger evidence of a kill.

## 5. Keyboard reference

| Key | Action |
|---|---|
| `1`-`9`, `E` / `e`, `!`, `C`, `R`, `K`, `M`, `Y`, `Tab` | Choose or cycle the CLI view (certificates, runbook, instant check, FMEA, Secrets) |
| `: access` | Show the current user's read permissions and the FMEA checks they enable |
| `L` | OIDC login for the current context: shows the URL and continues afterwards |
| `?` | Explain the current view |
| `j` / `k`, arrows; `space` / `b`; `g` / `G` | Scroll, page down/up, jump to top/bottom |
| `h` / `l`, left/right arrows; `0` | Pan horizontally; return to the first column |
| `s`, `o` | Cycle sort key; reverse sort order |
| `/` | Keep only the matching rows of every view until Esc; Tab in the box: find only, Tab again: pod-name regex filter |
| `n`, `N` | Next / previous match while searching; Esc closes search |
| `>` | Save the screen and complete view, pane or list to a plain log |
| `F`, `:` | Structured filters; fixed-command palette (`shell [FILTER]` opens shell mode) |
| `Enter`, `i` | Live pod list and inspector: summary, containers, Events, describe, bounded logs |
| `p`, `d`, `w` | Pod totals only, detail lines, grouped/flat pod listing |
| `r`, `n` | Re-read specifications; choose another namespace when search is closed |
| `a`, `Z` | In Node Pools: all/hosting nodes; auto zoom/true scale |
| `P`, `+`, `-` | Pause/resume data refresh; adjust the poll interval |
| `T`, `z` | Cycle theme; select chart time window |
| `x`, Ctrl-E | Export an all-tabs namespace report; open the export menu |
| `X` | Enable interactive mode with `y` / `yes` then Enter, or disable immediately; also in inspector summary/log panes |
| `S`, `U`, `D` | In interactive mode: shell, upload, download |
| `q`, `Q` | `q` quits the dashboard or returns from a picker; `Q` quits kdash from navigation screens and finalizes session/audit records |

Screenshots capture only the visible viewport. For long tables, scroll for extra captures or use the complete text/HTML export. The report and raw tables provide the evidence beyond the terminal frame.

## 6. Export HTML, text, tables, and history

Use the same `ctx`, `ns`, `KDASH_REPORT_DIR`, and time zone as the live session. One namespace per report directory prevents `latest` from selecting a different namespace's newest session.

```bash
# Six standalone HTML reports: Pods, Nodes, Workloads, IP, Memory, IO.
kdash -c "$ctx" -n "$ns" --io-wait 20 --snapshot all

# CLI view 7 is represented by the namespace HTML overview/action table.
kdash -c "$ctx" -n "$ns" --snapshot 7

# All-tabs namespace HTML. During a live run it can include its history.
kdash -c "$ctx" -n "$ns" --snapshot

# Rebuild from the most recent recorded session after the live run exits.
kdash --session-report latest

# For reproducible selection, substitute the exact recorded session path.
kdash --session-report /absolute/path/to/recorded/session

# Combined HTML and text/TSV/CSV evidence bundle.
kdash -c "$ctx" -n "$ns" --io-wait 20 --report "$KDASH_REPORT_DIR/bundle"

# A plain text frame or an alert table suitable for a ticket.
kdash -c "$ctx" -n "$ns" -v pods --once -N > "$KDASH_REPORT_DIR/pods.txt"
kdash -c "$ctx" -n "$ns" -v alerts --once -o csv > "$KDASH_REPORT_DIR/alerts.csv"
```

`--snapshot all` writes views 1-6 plus an index; it does not create a seventh
standalone Alerts page. `--snapshot 7` writes the namespace report whose
Overview contains the summary and action table. In the all-tabs HTML, the
numbering is **0 Overview, 1-6 detailed views, 7 History, 8 FMEA, 9 Secrets**.
HTML tab 7 is therefore different from CLI key 7. The FMEA and Secrets tabs use
readable current data, reusing assessments newer than five minutes when possible.
`KDASH_REPORT_EXTRAS=0` skips their collection and export. The report bundle
also includes `fmea.txt`, `fmea.csv`, `secrets.txt`, `secrets.csv` and
`secrets.json` when those data were collected. Separate worksheet exports remain
available. The all-tabs report is self-contained and can be opened locally;
tables offer search, sorting, CSV downloads, JSON export, theme and time-zone
controls. An offline `--session-report` rebuild uses saved resource history and
does not recreate the live FMEA/Secrets additions.

A one-shot export without a recorded session cannot create a five-minute history. Prefer the exact session directory when rebuilding evidence after multiple runs. A session report loads saved `meta.env` and model files; treat session folders as trusted input from this utility, and do not execute reports from unknown session folders.

Live sessions are stored beneath `$KDASH_REPORT_DIR/sessions/`. The main files are `ns.tsv` (namespace totals), `nodes.tsv`, `pods.tsv`, `events.tsv`, and the latest saved model. The default history sample period is 15 seconds and the default retention is 30 sessions. This exercise uses five-second sampling. Retained histories can be compacted when the configured size limit is exceeded.

### Where each output belongs

```text
artifacts/wsl-validation-<run-id>/
  logs/01-preinstall.log ... 14-audit-report-<ns>.log   one log per step, exit status included
  run.log  status.txt  run-metadata.json  controller-actions.json  RUN_INVENTORY.md
  <namespace>/
    launch.sh              the exact command and environment that ran kdash
    terminal.raw.log       raw tmux pane output of the whole live run
    started.iso/ended.iso  wall-clock start and end
    started.epoch/ended.epoch/exit-status.txt   measured duration and kdash exit code
    cli/01-pods.{ansi,txt} ... 07-alerts.{ansi,txt}   views 1-7 as saved screens and text
    reports/               namespace report, snapshots, evidence bundle, sessions/
    audit/                 audit_YYYYMM.log (+ CSV and HTML audit export)
samples/
  cli/<namespace>/01-pods.png ... 07-alerts.png   rendered screenshots of views 1-7 (4.12.0 run)
  cli_419/01-pods.png ... 31-upload-prompt.png    the historical 4.19.2 interface: every view,
                                                  the palette, doctor, the inspector, the
                                                  help, narrow layouts and the opt-in
                                                  interactive mode, from
                                                  artifacts/view-screens-*/raw/*.ansi
  cli_413/01-pods.png ... 22-services-100col.png  the 4.13.1 views and the inspector, from
                                                  artifacts/feature-screens-*/raw/*.ansi
  html/<namespace>/       the HTML reports, byte for byte, plus screenshots/ and SHA256SUMS
  <historical images>     earlier samples kept from the repository history
```

Use `artifacts/` for the raw evidence and `samples/` for what you publish. Pair every screenshot with its context, namespace, view number, capture time and the underlying text or session file. These are operational samples from one observation window, not fixed benchmark results.

## 7. Follow a read-only triage workflow

Check view `7`, then inspect the relevant detailed view. Confirm the observation using an explicit context and namespace:

```bash
kubectl --context "$ctx" -n "$ns" get pods -o wide
kubectl --context "$ctx" -n "$ns" get events --sort-by=.metadata.creationTimestamp
kubectl --context "$ctx" -n "$ns" get deployment,statefulset,daemonset
kubectl --context "$ctx" -n "$ns" top pods --containers
```

For a specific affected pod, replace the example name and inspect the evidence:

```bash
pod='replace-with-pod-name'
kubectl --context "$ctx" -n "$ns" describe pod "$pod"
kubectl --context "$ctx" -n "$ns" logs "$pod" --all-containers --tail=100
kubectl --context "$ctx" -n "$ns" logs "$pod" --all-containers --previous --tail=100
```

Previous-container logs may not exist. Application logs may contain sensitive data; inspect locally and include only relevant reviewed excerpts in tickets or shared artifacts. Compare restart changes, readiness, events, measured usage, and rollout state before deciding whether an alert requires a change. Save the report before making any separately approved operational changes.

### OIDC login and helper cleanup

Press `L` to open the current context's login. When a login is due, the start-up
check opens it before collecting cluster data; without a terminal it exits `4`.
The login screen shows the sign-in URL and any device code, then resumes reads
after authentication completes. `KDASH_LOGIN_CHECK=0` skips the start-up check;
`KDASH_LOGIN_AUTO=0` requires `L` instead of opening login automatically.

Choosing `c` to continue without login pauses background reads and automatic
login retries until you press `L`. The dashboard retains its last data while
paused. Failed issuer discovery shows a DNS, TLS or network hint and a discovery
URL to check from the management host.

In 4.27.4, cleanup checks the exact helper command, UID, run tag and process birth
time before signalling owned helpers left behind by probes, background reads or
completed attempts. A separate attempt tag protects the active login, including
detached helpers, while completion checks run. Cleanup is best effort on Linux
procfs, without a broad process-name fallback; helpers that discard inherited
tags can remain running.

kdash reads helper metadata and cached expiry without exporting cached tokens or
private keys. The credential helper controls its own stderr, which kdash displays
during login, including sign-in URLs and device codes. kdash does not sanitize
arbitrary plugin output.

### Let kdash list the findings and the commands

`--check` performs the same collection the CHECK view (`K`) uses and prints every
finding it can currently see - API reachability, node state, pods, services and
routes, storage, certificates and etcd snapshots - numbered, each followed by the
read commands that confirm it. Read-only commands are marked `read`; anything that
changes the cluster or a node is marked `CHANGE` and is printed only, never run.

```bash
kdash --check                     # 0 clean, 1 warning, 2 critical (for a pipeline)
kdash --check --run 3             # run finding 3's read commands, print their output
kdash --runbook node-notready     # the procedure, with this cluster's names filled in
kdash --runbook                   # etcd-restore is the default topic
```

`--runbook` reads the control-plane nodes, the namespace, the etcd snapshot files
and the login issuer from the cluster, then substitutes them into the steps, so the
printed commands can be pasted without editing names. Use `check` (or `--check`)
before a change and again after it: the finding numbers are stable within a run, so
the same list can be compared before and after.

### Review failure modes and access

`M` or `--fmea` applies a built-in failure-mode catalogue to the readable objects
and available signals in the selected context and namespace. It combines
pod/workload health, services and storage, jobs and schedules, configuration,
networking, HPA/PDB/quota state, nodes, control-plane checks, certificates,
webhooks and access. Rows distinguish current failures, risks, missing access,
unavailable signals and checks without a current finding.

Severity (`S`), occurrence (`O`) and detection difficulty (`D`) use 1–10 scores.
The scores and priority categories are project heuristics for operational triage.
The default order uses HIGH / MEDIUM / LOW Action Priority, then severity and
RPN (`S × O × D`). Higher `D` means the signal is harder to detect. A denied check
has `D=10`; partial coverage raises the catalogue detection score. Scores depend
on the catalogue, current signals, local history and site overrides, so review
the evidence and applicability before treating a row as an operational risk.

```bash
kdash -c CONTEXT -n NAMESPACE --fmea
kdash -c CONTEXT -n NAMESPACE --access
kdash -c CONTEXT -n NAMESPACE --fmea --run 3
kdash -c CONTEXT -n NAMESPACE --fmea -o json > fmea.json
kdash -c CONTEXT -n NAMESPACE --fmea -o csv > fmea.csv
kdash -c CONTEXT -n NAMESPACE --fmea -o html
kdash -c CONTEXT -n NAMESPACE --fmea --fail-on medium
kdash -c CONTEXT -n NAMESPACE --fmea --since 30d
```

CSV, TSV and JSON go to stdout. HTML writes a self-contained worksheet under
`$KDASH_REPORT_DIR/fmea/` and prints its path. `--run N` runs that row's confirming
read commands and returns their result. In the FMEA view, `s` changes AP / RPN /
severity order, `t` cycles resource kinds, `r` requests a new assessment and
`: access` opens the access screen.

`--access` checks the current identity and permissions with `auth whoami` and
`auth can-i`. It maps missing permissions to catalogue checks and prints suggested
read-only Role / ClusterRole YAML. kdash does not apply that YAML, grant access or
impersonate another user. Missing access and unavailable sources are coverage
gaps; they must not be interpreted as healthy resources.

The default `--fmea` command exits `0` without imposing a priority gate. With a
gate, these are the current return rules:

| Option | Exit status |
|---|---|
| `--fail-on high` | `2` when any HIGH row exists, otherwise `0` |
| `--fail-on medium` | `2` for HIGH, otherwise `1` for MEDIUM, otherwise `0` |
| `--fail-on low` | `1` when any row has a status other than `ok`, otherwise `0` |

A zero gate result does not prove complete access or application health. Usage
errors also exit `2`; retain stderr and the worksheet with a pipeline result.

Every assessment can save local history in
`$KDASH_REPORT_DIR/fmea/runs/<context>_<namespace>/`. `--since 30d` reads that saved
history and shows the last assessment of each day; it does not reconstruct
observations from before kdash ran. Occurrence is marked estimated with fewer
than seven days of saved runs. Defaults are a 30-day occurrence lookback, 90-day
retention and at most one saved interactive assessment every 600 seconds.
`KDASH_FMEA_SAVE=0` disables saving; `KDASH_FMEA_O_DAYS`, `KDASH_FMEA_KEEP_DAYS`
and `KDASH_FMEA_SAVE_EVERY` adjust these periods.

Site configuration is tab-separated data in `/etc/kdash-fmea.tsv` and
`${XDG_CONFIG_HOME:-$HOME/.config}/kdash-fmea.tsv`. Its catalogue fields are
`id kind mode effect cause signal requires S D owner status [O]`. A known ID
overrides its non-empty fields; a new ID adds a manual site row. A separate
`criticality<TAB>NAMESPACE[/KIND/NAME]<TAB>low|normal|critical` row, or the object's
`kdash.io/criticality` label, adjusts severity. Keep manual rows distinct from
findings supported by collected signals. Review local history and exported
object/user metadata before sharing worksheets.

CPU near its limit is a throttling-risk signal, not a measured throttling counter.
Absent volume-usage metrics leave usage unknown. A coverage percentage describes
the signals actually readable by this user; it does not prove that every mode
was observable or that an application was healthy.

### Review Secrets and certificate consumers

`Y` opens the Secrets map. Use `kdash -c "$ctx" -n "$ns" --secrets` for a
one-shot worksheet, `-o csv|tsv|json` for structured stdout, or `-o html` for a
self-contained HTML file whose path is printed. `--fail-on high|medium` supplies
pipeline gates and `--run N` runs a finding's confirming reads. The worksheet
maps certificate subject, SAN, issuer, expiry and key metadata to workload,
Service, mount, environment and ingress references, with restart guidance.
It filters non-certificate values from the normal API response. The optional
`KDASH_SECRETS_KEYCHECK=1` comparison checks whether `tls.key` matches `tls.crt`.
Use `C` / `--certs` for the combined cluster/login/Secret certificate expiry
view. Missing permission or a timed-out scan remains a coverage gap.

## 8. Audit evidence

The utility audits run start/end, the operator and context, namespace changes, view and export actions, alerts, failures, and a summary of kubectl calls. Its kubectl wrapper refuses mutation verbs, with `exec` / `cp` allowed only in explicit interactive mode and counted as writes. This is utility activity logging; it is not a replacement for Kubernetes API server auditing or application logs.

```bash
kdash --about
kdash --audit 100
kdash --audit-grep 'NS_SWITCH|REPORT|END'
kdash --audit-verify
kdash --audit-report "$KDASH_REPORT_DIR/audit-export"
journalctl -t kdash --since today
```

By default the local log is `$KDASH_REPORT_DIR/audit/audit_YYYYMM.log`, unless `KDASH_AUDIT_DIR` is set separately. The central copy uses `/var/log/kdash` only if available and writable. Syslog uses `logger -t kdash`; successful emission does not guarantee a persistent journal exists in every WSL distribution. Record unavailable sources as unavailable.

Logs are hash-chained. `--audit-verify` batches SHA-256 work and reports the first broken link in each available file. It returns an error if it cannot read the records or compute their hashes. Detecting removal of trailing records requires a trusted copy. Verify original files before preparing redacted copies. Redaction changes bytes and invalidates the original chain, so label such copies and retain the original verification result with the private source. Exported reports have hashes recorded in the audit trail.

## 9. Troubleshooting

| Symptom | Next check |
|---|---|
| Wrong version after reinstall | Run `type -a kdash`, open a new login shell, then run `bash kdash-bundle.sh --check`. Look for another prefix or a shell alias. |
| Cannot connect to the vcluster | Run `kubectl --context "$ctx" get namespaces`. Check that the existing local vcluster connection and credentials are valid. kdash does not create or reconnect a vcluster. |
| Usage is `-` | Try `kubectl --context "$ctx" -n "$ns" top pods`. Check metrics-server availability and permissions. Structural requests/limits can remain visible without usage. |
| Nodes or whole-cluster comparison missing | Inspect coverage notes and `kubectl --context "$ctx" auth can-i list nodes`. `--no-cluster` can skip cluster-wide pod reads when deliberately limiting scope. |
| IO is missing | Wait for two samples; use `--io-wait 20` for one-shot reports. Check the stated source and proxy permission. `--prom-svc namespace/service:port` or `--prom-url URL` selects an existing source. Do not invent traffic values. |
| `-A` fails | On 4.12.0 use explicit `-n NAME` runs (known argument-order defect, fixed in 4.13.0). On the current source run `kdash --doctor`: check cluster-wide list RBAC and the reported connection failures. |
| Nothing loads, or the header says `STALE` | Run `kdash --doctor`. It separates an unreachable endpoint, TLS, expired credentials, RBAC and a missing Metrics API, and prints the next read-only check for each. kdash keeps the last good pods on screen and retries by itself. |
| CPU / memory show `-` | The Metrics API is not answering. This is a capability gap, not an outage: requests, limits, readiness, services, storage and Events are still read. `--doctor` reports it as `INFO metrics`. |
| A pod is failing and you want evidence | Select it with `Enter` / `i` (summary, containers, Events, describe, opt-in logs), or `kdash --explain POD -n NS`. Inside the inspector: `/` finds in the pane (`n`/`N` jump between matches, `&` shows only matching lines), `L` filters by log level, `f` follows a log pane, `c` switches container, `w` exports what you see for a ticket. Explanations are hypotheses with their supporting Event; they do not prove a cause. |
| Service has no backends, or a claim is Pending | View `8` (selector mismatch / unready / missing named port) and view `9` (claim, PV, StorageClass, mounts, storage Events). A denied read is shown as unknown, never as zero. |
| Session report has no trend | Check the selected session path and sample count. A new one-shot invocation or the wrong `latest` directory may not contain the intended history. |
| Terminal is narrow or glyphs look broken | Enlarge the terminal, pan with `h`/`l`, or use `--ascii`. Use `--theme light` for light terminals and `-N` for plain text. |
| Export fails | Verify the selected report directory is writable and has space. Preserve stderr and the exit code. |
| Audit verification fails | Retain the original file, identify the reported line/session, and compare available central/syslog evidence. Do not edit it merely to make validation pass. |
| You need a shell or a file out of a pod | Use `kdx`, `kdash -X`, or press `X` and confirm. `kdsh [FILTER]` opens the shell-mode pod list. `S` / `U` / `D` open shell / upload / download flows; the kubectl guard refuses `exec` / `cp` until interactive mode is enabled. |

Exit codes: `0` success, `1` runtime failure, `2` usage error, `3` no pods matched, `5` disclaimer not accepted, `6` required audit file not writable. The kubectl read-only wrapper returns `126` for refused verbs. A supervising `timeout` normally returns `124` when its deadline expires, even when kdash handles the signal and finalizes its own logs; distinguish the supervisor status from the dashboard's audit `END` record.

## Shell in a container and file copy (opt-in, audited writes)

kdash reads the cluster by default. Shells and file transfers require explicit
interactive mode. Use `X` in the dashboard, pod list or inspector, type `y` or
`yes` and press Enter to enable it during a run, or start with:

```bash
kdx -k /path/kubeconfig -c my-context -n default     # dashboard, interactive mode on
kdsh api --container app -n default                # shell list; one matching pod attaches
kdash --allow-interactive -n default                # same as -X
KDASH_ALLOW_INTERACTIVE=1 kdash            # or KDASH_ALLOW_INTERACTIVE=1 in kdash.conf
```

`S` selects a pod and opens a shell; `U` / `D` select the same pod/container and
open the file browser. Container inventory is refreshed for each pod. A remembered
container belongs to that pod, and is highlighted for confirmation when several are
available. An explicit `--container NAME` skips that list if the name exists.

The pod list refreshes when idle. `/` matches all typed words against pod, status or
node; `u` keeps pods needing attention, `s` sorts, digits jump to rows and `?` shows
the keys. `kdsh` and `: shell FILTER` use shell mode: Enter attaches and a single
match opens directly. Leaving the shell returns to this list or the inspector.

In a container with Bash, a pinned identity panel shows context, namespace, pod,
container, node and the metrics observed at attachment time. It is not refreshed
cluster telemetry. `exit` / Ctrl-D returns to kdash, `kdswitch` returns to related
pods of the same workload, and `kdquit` leaves kdash. Without Bash the `sh` fallback
prints a one-time header and has no `kdswitch` / `kdquit` helpers.

For an upload, browse local files and directories from the launch directory, mark
with Space, press `u`, select the container destination and review. Preflight checks
show required tools, source readability, destination writability, free space when
known, and existing names. A blocked check prevents the copy. Uploads confirm
existing destination names before overwriting.

Downloads keep original names by default. In the review, `f` cycles plain files,
ZIP when available, and tar.gz; `l` selects another local directory; `n` changes an
archive name. Name conflicts offer `r` replace or `k` keep both (`name (2).ext`).
Output starts in the launch directory unless `KDASH_LAUNCH_DIR` overrides it.
ZIP uses optional host `zip` or `python3`. `/` filters names, Enter opens a directory,
`h`/Backspace goes up, `p` accepts a path and `v` previews the first 64 KiB. Marks
belong to one directory. The review lets you return or cancel before copying.

Browsed copies stream `tar` through `kubectl exec`; remote listing, preview and
verification reads also use `exec`. If browsing is unavailable, kdash offers the
typed-path `kubectl cp` dialog. Progress shows bytes/rate and accepts `q` to cancel.
Cancelled downloads remove temporary transfer files; already uploaded files can
remain in the container.

Results compare counts, bytes and fingerprints at source and destination. SHA-256
is preferred, MD5 is a labelled fallback, and missing checksum tools leave a
labelled counts/bytes check. Directory fingerprints include sorted file hashes and
paths; symlinks compare target text. The result distinguishes verified, differing
and unverified items. Archive downloads also show local SHA-256 and archive
integrity checks. Size-only verification does not establish byte identity.

What to expect, and what to record:

1. **Permission first.** `kubectl auth can-i create pods/exec` must say yes; `cp` also
   needs a `tar` inside the image. The browser also needs `sh`. Images without those
   tools cannot use these flows; reading permitted logs in the inspector remains an option.
2. **The terminal is handed over.** kdash leaves its screen, kubectl gets the real
   terminal (so `-it` and job control work, inside tmux as well), and the dashboard
   repaints when you leave the shell with `exit` or Ctrl-D. Interactive streams run
   without the read-request timeout or the 12-second read-command cap.
3. **It is your identity, not kdash's read-only path.** Everything you do in that shell
   happens with your RBAC and is not covered by the read-only guarantee. Treat it like
   any other `kubectl exec` session and record it in the change/incident notes.
4. **The audit log is the record.** `EXEC` and `EXEC_END` (pod, container), `CP_UP` and
   `CP_DOWN` (pod, container, direction, both paths, with credential-looking paths masked)
   and `CP_END` (bytes, exit code) are written to the local log, the central log when
   configured, and syslog. The `KUBECTL` summary line counts every `exec` / `cp`
   invocation as a write, including browser reads. Mode switches record
   `INTERACTIVE_ON` / `INTERACTIVE_OFF`; cancelling in a transfer summary records
   `CP_CANCEL`. Verify with `kdash --audit-grep 'EXEC|CP_|INTERACTIVE_'`.
5. **Nothing else is kept.** No shell output, no copied file, no command history of the
   session enters the model, a report, a bundle, a session directory or an export. The
   automatic evidence bundle still contains no logs.
6. **You can turn it off again.** `X` disables interactive mode immediately and records
   the change. The keys and the flag remain visible, and the guard
   refuses `exec` and `cp` with exit 126 and a hint, and a refusal is audited. Do not
   enable the mode for a run that must stay provably read-only.

## 10. Share and commit the evidence

Reports contain context and namespace names, pod/workload names, IPs, image names, operators, and timestamps. Review the artifacts intended for publication. Keep kubeconfig files, tokens, client keys, authentication files, credential-store exports, and unrelated shell/application logs out of Git. Do not place credentials in dashboard arguments or report commands. Use the existing credential manager or approved WSL authentication for Git operations without printing its contents.

Preserve filenames and relative links when sharing an HTML set. Include an inventory, the exact utility version, context/namespace scope, observation window and zone, exit statuses, known missing sources, audit verification outcome, and checksums. Distinguish raw records from rendered screenshots and from any redacted publication copy. Stage only the reviewed documentation and artifact paths, inspect `git diff --cached --stat`, and commit them with a description of what was actually observed and validated.
