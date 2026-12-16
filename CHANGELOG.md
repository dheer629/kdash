# Changelog

All notable changes to kdash are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), the project uses
[Semantic Versioning](https://semver.org/spec/v2.0.0.html), and the README keeps
the detailed per-release notes.

## [Unreleased]

## [4.40.1] - 2026-12-16

### Changed

- The dashboard search box (`/`) filters rows. As you type, every table in
  every view keeps only its matching rows, and the filter stays while you switch
  views and while data refreshes, until Esc clears it. A matching pod keeps its
  workload line, detail line and containers, and a matching workload keeps all
  of its pods. Titles, column headers, legends, charts and totals stay, and the
  DATA SOURCES tables are never filtered. A table with no matching row says so,
  and the box counts matching and hidden rows. Tab switches to find only
  (highlight matches and keep every row); Tab again switches to the pod-name
  filter.
- The status bar names the HTML menu as `^E menu`.

### Fixed

- Carry the changes made after 4.39.0 into the row filter: the search ignores
  case for every pattern, `e` opens the Events view and the HTML menu is on
  Ctrl-E.
- An incomplete pattern, such as `a[`, hides no rows. The box says the pattern
  is not valid yet.

## [4.39.0] - 2026-11-26

### Changed

- Keep column headers visible while scrolling dashboard and diagnostic tables.
  Add header bands to tables, charts, pickers and the command palette.
- Format pod conditions, container requests and limits, and container states
  as tables. Structure Describe, Events, Why and cross-container log search
  panes. Highlight log timestamps, source labels, warnings and errors.
- Explain empty inspector panes and apply layout and colours on screen while
  keeping exports plain text.
- Highlight shortcuts in help and paginate on short terminals.
- Batch SHA-256 calculations for `--audit-verify`.

### Fixed

- Retry kubelet I/O source detection after node inventory loads on startup.
- Keep UTF-8 characters intact when wrapping or clipping inspector text.
- Return a verification error when audit records or their hashes cannot be read.
- Open the Events view with `e` as well as `E`. The HTML export menu moved to
  Ctrl-E, so typing `e` no longer leaves a prompt that swallows the next key.
- Make the dashboard search (`/`) ignore case for every pattern, so capitalised
  resource names (`Node`, `App-server`, `APP-SERVER`) find the same lines as
  lowercase ones. The log and pane searches keep exact case for uppercase
  patterns.

## [4.37.0] - 2026-11-19

### Added
- Whole-view dashboard search with highlighted matches, `n`/`N` navigation and
  a separate pod-name filter selected with Tab in the search box.
- In-place search boxes, a shared cursor-aware prompt editor and session-only
  prompt history across dashboard, inspector and file operations.
- `F` in pod detail searches every regular container of the pod, its workload
  or namespace, including previous instances of restarted containers, with
  parallel reads, coverage/results per log and matches merged in time order.
- Older kubelet-rotated log files, including gzip files, are included by `A`
  and full log searches when `get nodes/proxy` permits access. Dedicated log
  timeout and byte limits remain explicit in the coverage rule.
- `>` exports the screen and whole view/pane/list to a private plain-text log,
  appends a session log and updates `latest.log`; each export is audited.
- Fixed 256-colour theme roles with a 16-colour fallback, changed-line redraws,
  terminal scroll regions, quiet ticks, view caching, background model builds
  and parallel inventory reads, with configuration fallbacks.
- The Certificates view includes certificate expiry and usage from Secrets.
  Secrets scans exclude Helm release-history Secrets, have their own timeout
  and format expiry dates in UTC.
- Live combined namespace HTML includes FMEA and Secrets tabs with sortable,
  searchable tables and CSV downloads; report bundles include their worksheet
  files. `KDASH_REPORT_EXTRAS=0` disables the additions. Offline session
  regeneration keeps saved resource history without new diagnostic reads.

### Retained regression repairs from 4.32.0
- Downloads of BusyBox directories reuse checksums for hardlinked files and batch
  metadata reads, avoiding repeated hashing in CPU-limited containers.
- Completed copies show 100%; checksum verification has its own cancellable view.
- Download and upload verification includes nested symlinks and empty directories,
  rejects missing checksums and command errors, and returns failure on mismatches.
  Failed download verification preserves existing destinations.
- Uploads propagate errors from every stage of the tar stream, including `tee`.
- Saving a namespace default shell-quotes the context mapping, so unusual context
  names cannot inject syntax into `kdash.conf` or change its other settings. A
  saved default again takes precedence over the kubeconfig context's namespace.
- Login cleanup matches the exact helper and login-attempt tag, rechecks process
  identity before stopping it, and preserves active sign-in process trees.
- FMEA keeps missing usage measurements and incomplete read coverage unknown,
  bounds manual scores, and safely escapes JSON context text.
- Direct Events/explanation CSV and TSV options use the diagnostic exporter;
  asynchronous I/O discovery retries when the first inventory becomes available.
- Health runbook rendering initializes its command list, and terminal frames
  preserve UTF-8 glyph widths in both C and UTF-8 locales.

### Validation
- `live-e2e-v4370` on the local WSL cluster passed 303 live checks (200 baseline
  plus 103 search/log/export extensions), 30 Secrets checks, 33 browser checks
  and all 19 fixture suites. It published 125 CLI screenshots and read a real
  kubelet-rotated log (103,840 lines, 11.1 MiB) alongside the current file.
  Source and installed SHA-256 matched. See `docs/VALIDATION-4.37.0.md`.

### Historical 4.32.0 validation
- The previous 4.32.0 run recorded all 18 fixture suites passing and 199 live checks,
  96 published CLI replay screenshots (91 dashboard flows plus 5 Secrets-map
  screens) and all 23 browser report checks. Native xterm grabs remain in the
  private workspace; the public screenshots are re-rendered from redacted ANSI.

## [4.32.0] - 2026-11-13

### Added
- **SECRETS MAP** (`Y`, `--secrets`, `kdfsecrets`): every certificate in every
  Secret you can read - subject, SAN, issuer, days left, expiry, key algorithm,
  and whether the matching private key sits beside it. Private keys, passwords
  and tokens are never read: kubectl templates drop every value that is not a
  PEM certificate before kdash ever receives it.
- **WHERE USED** mapping: the workload, the Services in front of it, how each
  certificate is consumed (volume, projected, env, envFrom, imagePull, ingress
  TLS), the container path, the kubelet path on the node, and what needs a
  restart after a rotation.
- **THIS HOST** comparison on nodes: the kubelet's on-disk certificate file is
  compared with the Secret and reported in sync or STALE.
- **FINDINGS**: expired / expiring certificates, Secrets that do not exist but
  are needed, a missing `tls.key`, weak keys, pods still running the previous
  certificate, and the same certificate repeated across several Secrets.
  `Enter` runs a finding's read commands.
- CSV, TSV, JSON and self-contained HTML secret-map worksheets with
  `--fail-on high|medium` pipeline gates; `KDASH_SECRETS_KEYCHECK=1` also
  verifies that `tls.key` belongs to `tls.crt`.
- FMEA and certificate badges on the status strip make findings visible from
  every view, not just the dedicated screens.
- Completion and installed shell integration include the new secrets view,
  flags, export formats and `kdfsecrets` shortcut.

### Fixed
- The interactive-mode toggle (`X`) works again in the dashboard and in the pod
  detail view. The confirmation is a full-screen modal that drains buffered keys
  before reading the answer, so a double press or a stray byte no longer cancels
  it; `y` confirms at once and `n`, Esc or Ctrl-C cancels.
- The pod detail frame shows the mode again (`READ-ONLY` / `INTERACTIVE` /
  `audited`), so the current state is visible without opening the toggle.
- `-o csv` / `-o tsv` export works for the services, storage, events and explain
  views again (the toolkit renderers honour `TK_FORMAT`), instead of falling back
  to the boxed text view.

## [4.28.1] - 2026-11-09

### Added
- **FMEA** (`M`, `--fmea`, `kdfmea`): a built-in catalogue assesses failure modes
  across readable Kubernetes objects and available signals, with severity,
  occurrence and detection scores, project HIGH / MEDIUM / LOW priority heuristics, RPN,
  current evidence and confirming read commands. The view supports kind filters
  and AP / RPN / severity sorting; `--fmea --run N` runs a row's confirming reads.
- **ACCESS** (`--access`, `: access`): current identity and read permissions are
  checked with `auth whoami` / `auth can-i` and mapped to catalogue checks.
  Missing permissions and unavailable signals remain visible; suggested
  read-only Role / ClusterRole YAML is printed for administrator review.
- CSV, TSV, JSON and separate self-contained HTML FMEA worksheets, plus
  `--fail-on high|medium|low` pipeline gates and `--since 30d` daily summaries
  from locally saved assessments.
- Site TSV overrides and manual rows, `kdash.io/criticality` adjustments, local
  occurrence history and configurable assessment/access refresh and retention.
  Occurrence is marked estimated with fewer than seven days of saved runs.
- Completion and installed shell integration include the new FMEA/access views,
  flags, export formats and `kdfmea` shortcut.

## [4.27.4] - 2026-11-07

### Fixed
- Each run tags its login helpers. Cleanup checks the exact helper command, UID,
  tag and process birth time before signalling helpers left behind by probes,
  background reads and completed attempts. A separate attempt tag protects the
  active login, including detached helpers, during completion checks.
- Cleanup is best effort on Linux procfs, with no broad process-name fallback.
  Helpers that discard inherited environment tags can remain running.
- Choosing `c` to continue without login pauses background reads and automatic
  retries until `L`. Issuer discovery failures show a DNS, TLS or network hint.
- kdash reads helper metadata and cache expiry without exporting cached tokens
  or private keys. Login-helper stderr remains visible, including sign-in URLs
  and device codes; kdash does not sanitize arbitrary plugin output.
- Added 27 isolated process-cleanup checks and 35 login-flow PTY checks; retained
  the 198 mode-switch checks. Live validation now explicitly covers certificate
  expiry, all five runbooks, numbered read commands and the C/R/K views.
- The mode-switch terminal tests wait for the prompt's input mode before sending
  confirmation keys, avoiding a race that could lose Ctrl-D in CI.

## [4.27.3] - 2026-11-06

### Added
- **RUNBOOK** view (`R`, `-v runbook`, `--runbook [NAME]`): step-by-step
  procedures with this cluster's own names substituted into the commands.
  Topics: `etcd-restore`, `cert-rotate`, `node-notready`, `api-unreachable`,
  `oidc-login`. Read-only commands are marked `read`; anything that changes the
  cluster or a node is marked `CHANGE` and is only printed, never run.
- **CHECK** view (`K`, `-v check`, `--check`): every finding right now - API
  health, nodes, pods, services and routes, storage, certificates and etcd
  snapshots - numbered, each paired with the read commands that confirm it.
  `--check --run N` runs finding `N`'s read commands and prints their output.
  Exits `0` / `1` / `2` like `--certs` so it can gate a pipeline.
- **OIDC login handling** (`L`, and automatically at start when a login is due):
  the issuer, client id and cached-token state come from the kubeconfig, the
  login URL is shown, the device-code flow is driven through stand-in browsers so
  the URL is never lost, and API reads resume once the login completes. Without a
  terminal kdash exits `4` instead of blocking.
- Environment switches `KDASH_LOGIN_CHECK=0` (skip the start-up login check) and
  `KDASH_LOGIN_AUTO=0` (require the `L` key).
- View aliases: `-v runbook` accepts `R`, `rb`, `runbook`, `runbooks`; `-v check`
  accepts `K`, `check`, `triage`, `now`.

### Fixed
- `rb_next_list` now creates the hint-keys file before reading it. `awk` exits
  `2` on a missing input, so under `set -e` the findings table could abort the
  whole render; the error message was already suppressed, which hid the status.
- Modules are sourceable on their own again: calls into the runbook, check,
  certificate and login subsystems are guarded with `declare -F` where the
  subsystem is optional for that module, and the health and Events tests load the
  module that provides the findings renderer.
- The OIDC stand-in browser comment no longer contains a phrase from the
  publication blocklist.

### Notes
- The dashboard keys `C` (certificates), `R` (runbook), `K` (check) and `L`
  (login) all work from the running dashboard, and `R` / `K` are also views for
  `--once`, `--report` and `--snapshot`.
- Findings carry a stable hint key, so the same object is not handed the same
  command twice inside one list.

## [4.24.1] - 2026-11-06

### Added
- Certificate and login expiry view: `C`, `-v certs` (aliases `C`, `cert`,
  `certificates`, `tls`, `expiry`) and `--certs`. It reports what expires next
  across the API endpoint, the kubeconfig client certificate and cluster CA,
  node kubelets, webhook and API-service CAs, cert-manager `Certificate`
  objects, ingress hosts, RKE2 certificate files on this host, and the login
  (bearer token, OIDC / kubelogin cached tokens).
- Thresholds `KDASH_CERT_WARN_DAYS` (default 30) and `KDASH_CERT_CRIT_DAYS`
  (default 7) grade every row `OK` / `WARNING` / `CRITICAL` / `EXPIRED`, with
  `LOGIN NEEDED` for a login. Rows that could not be read are listed under
  NOT CHECKED with the reason, so a gap is never mistaken for a pass.
- A background quick check (kubeconfig, API endpoint, CA bundles) runs at start
  and hourly, flashes once and adds a header badge such as
  `(2 critical, 3 expiring)`. `KDASH_CERT_CHECK=0` disables it.
- `--certs` exits `0` (nothing inside the window), `1` (warning or login) or `2`
  (critical or expired) so it can gate a pipeline. Runs are audited as `CERTS`,
  and a background check that finds something due is audited as `CERTS_WARNING`.
- `KDASH_RKE2_DATA_DIR` selects the RKE2 data directory read for local
  certificates (default `/var/lib/rancher/rke2`).

### Notes
- The view is read-only: TLS endpoints are checked with an `openssl` handshake
  and nothing is sent after it, kubeconfig fields are read locally, and tokens
  and keys are never printed or written to disk - only expiry, issuer and
  subject are kept.

## [4.23.2] - 2026-11-06

### Fixed
- `X` now enables or disables interactive mode directly from pod inspector
  summary and log panes. The header displays the mode and the key panel/help
  show the toggle and available shell/file actions.
- Inspector `X` and `Q` respond while object or log reads are pending.
- Enabling interactive mode accepts `y`, `Y`, `yes` or `YES` followed by Enter;
  Esc, `q`, Ctrl-C or Ctrl-D cancel. The prompt consumes the full response so
  Enter cannot leak into the caller and open a pod or shell. It fits 80 columns.

### Changed
- Current publication helpers derive gallery paths from the selected run rather
  than overwriting the 4.23.1 gallery. New 4.23.2 captures and report samples keep
  the earlier release's raw evidence and screenshots available.

## [4.23.1] - 2026-11-06

### Added
- Shared boxed-table primitives: Unicode/ASCII borders, aligned columns, selected
  rows, status chips, progress bars and width-aware key panels across namespace,
  pod, container, inspector and file screens.
- Namespace picker navigation, filtering, typed unlisted names and access refresh;
  `d` saves a default per context and `x` removes it from kdash.conf.
- Inspector framed identity/status summary, wrapped key hints, fourfold log-tail
  expansion with `+` and all-retained-log requests with `A`, both byte-bounded;
  long-line wrapping with `W`, a 5,000-line/8 MiB default and configurable caps.
- Transfer preflight checks for tools, readability, destination writability,
  space and conflicts; per-item source/destination verification using SHA-256,
  labelled MD5 fallback or labelled counts/bytes-only checks.
- Download conflict choices (replace/keep both), boxed transfer reviews/results
  and archive integrity reporting.
- Current live WSL e2e harness and version-labelled terminal/report galleries;
  evidence is indexed by `artifacts/latest-e2e.txt`.

### Changed
- Plain files with original names are the download default. ZIP and tar.gz remain
  selectable in the review screen; local archive creation tools are optional.
- Imported the supplied bundle into the standalone CLI and all five source
  modules; the build check verifies byte-identical embedded payloads.
- Refreshed all README files and operating/release documentation, retaining
  earlier screenshots and versioned downloads under their original versions.

### Fixed
- Saved namespace defaults are safely shell-quoted, apply before kubeconfig
  defaults, and yield to explicit `-n` / `-A` selections.
- Unicode frame junctions and clipping retain valid UTF-8 in both C and UTF-8
  locales, including narrow terminals and monochrome mode.
- Transfer fingerprints include nested symlinks and empty directories. Copy
  mismatches return failure and are audited; corrupt archives never replace an
  existing destination.
- Diagnostic `-o csv` / `-o tsv` now emits structured tables rather than framed
  text. I/O source detection retries when the initial node inventory arrives.
- Printed investigation commands retain the selected context and kubeconfig.
- Installer reruns preserve their managed shortcuts and explain login-shell/PATH
  activation without claiming commands are already available in the caller.

## [4.19.2] - Unreleased

This historical source revision was not published as a separate release.
Its screenshots and captures remain available; 4.23.1 supersedes its interface.

### Added
- `kdx` (`kdash -X`) and `kdsh [FILTER]` (`kdash -X --shell-picker`) commands beside
  the installed binary, plus shell integration and completion for the new options.
  `kdsh` and the fixed command palette's `shell [FILTER]` open the live shell-mode
  pod list; one matching pod attaches directly.
- A live pod picker with word search across pod/status/node, attention filtering,
  status/restart/resource sorting, numeric row jumps, resize handling and shortcuts
  into inspector panes or interactive actions.
- Runtime `X` toggles interactive mode, confirming before enabling it and auditing
  `INTERACTIVE_ON` / `INTERACTIVE_OFF`. `Q` exits from navigation screens.
- Container Bash identity panel and `kdswitch` / `kdquit` helpers; the panel survives
  clear and resize and shows the pod/container identity and resource values observed
  at attachment. The `sh` fallback prints connection information once.
- Local and container file browsers for multi-file/directory transfers, name
  filtering, file previews, path navigation, destination review and overwrite
  confirmation. Downloads offer ZIP, tar.gz or plain files in the launch directory
  (`KDASH_LAUNCH_DIR` overrides it); ZIP uses `zip` or optional `python3` on the host.
- Transfer progress and cancellation, partial-download cleanup, local archive
  checksums and upload verification by `du` size comparison with a filesystem
  tolerance. Typed-path `kubectl cp` remains the fallback if browsing is unavailable.
- Shared title bars and width-aware diagnostic tables for doctor, services,
  storage, Kubernetes Events and explanations; a session-close summary with
  context, namespace, duration and the retained report location.
- `scripts/build.sh --from-bundle` imports an updated authoritative bundle into
  the standalone CLI and source modules; `--check` verifies synchronization.
- `scripts/capture-view-screens.sh` captures one live screen per view plus the
  command palette, doctor, the inspector screens, the help, two 100-column layouts
  and (with `--attach`) the opt-in interactive mode; `scripts/render-captures.ps1`
  renders any run's `captures.tsv` into PNGs and writes the gallery's checksums.
- `samples/cli_419/` - 31 screens of the current 4.19.2 interface, with the raw
  `.ansi` / `.txt` captures and manifest in `artifacts/view-screens-20261031-051739/`
  and the 31 image checksums in `samples/cli_419/SHA256SUMS`. The 4.12.0, 4.13.1 and
  4.14.0 galleries stay, labelled with the version they were captured from.
- `scripts/capture-operation-screens.sh` captures what kdash does - the dashboard
  controls (namespace picker, `/` filter, `F` filters, `d`/`p`, sort, pause, theme,
  node toggles, chart window), the `e` HTML menu and report, the inspector's `w`
  export, the session close summary, the one-shot modes (`-V`, `-h`, `--snapshot
  all`, `--report`, `--audit`, `--audit-verify`, `--about`, `--audit-report`) and the
  first-run disclaimer - and then checks the files each mode produced, writing the
  result into the run's `README.txt`.
- `samples/cli_419/` grew to 55 screens: `01`-`31` the interface, `32`-`55` the
  controls, the exports and the one-shot modes, from
  `artifacts/operation-screens-20261031-062953/`. The HTML that run wrote is
  published byte for byte in `samples/html419/`, with browser screenshots of the
  report pages.
- `scripts/collect-html-samples.ps1` gained `-OutputDirectory`, so a run can be
  collected into its own gallery instead of `samples/html/`.

### Changed
- Installer shell shortcuts preserve occupied aliases/functions/commands, report
  skipped names and retain a user's `kdash` alias. Marked `kdx` / `kdsh` commands
  are managed with the matching installation and removed by uninstall.
- Container selection is refreshed for each pod and remembered per pod. Multiple
  attachable containers require confirmation unless `--container NAME` supplies
  an existing name explicitly.
- Browsed transfers use `kubectl exec` with a tar stream. Remote browser listings,
  previews and size checks also count as writes under the interactive guard.
- Source, build/release helpers and documentation are synchronized with 4.19.2;
  historical 4.12.0, 4.13.1 and 4.14.0 screenshots retain their recorded versions.

### Fixed
- Status filters now use the model's effective status, including Terminating,
  Evicted, waiting reasons and Running-but-NotReady. Workload filters resolve
  Deployment/CronJob ownership, accept `Kind/name`, and preserve regex escapes.
- Filter changes rebuild the retained model immediately; only label selectors
  force a new specification read. Headers and exports show all active filters,
  and workload-only selection keeps matching workloads with zero pods.
- Interactive streams remove `--request-timeout` as well as the read-command
  timeout, preventing a shell or transfer from ending after a few seconds.
- The kubectl guard runs through Bash so a `noexec` temporary directory does not
  prevent guarded reads. Worker cancellation also stops child processes before
  temporary directories are removed.

## [4.14.0] - 2026-10-29

### Added
- Opt-in interactive attachments: `S` opens a shell in a container (`bash` when the image
  has it, else `sh`), `U` uploads a file into a container, `D` downloads a file out of
  one. They work from the pod list (pick a pod, then its container when it has several),
  from the inspector (the pod and container on screen) and from the container picker.
  Enabled with `--allow-interactive` / `-X` / `KDASH_ALLOW_INTERACTIVE=1`.
- The kubectl guard gained exactly two exceptions: `exec` and `cp`, only while
  interactive mode is on, running without the 12 s command cap, recorded as
  `WRITE ...` and counted as `writes` in the `KUBECTL` audit summary. While the mode is
  off both are refused with exit 126 and a hint, and the attempt is audited as
  `INTERACTIVE_BLOCKED`.
- New audit events for an attachment: `EXEC`, `EXEC_END`, `CP_UP`, `CP_DOWN`, `CP_END`
  with pod, container, direction, paths (credential-looking paths masked), bytes and exit
  code. Shell output and copied files never enter the model, a report, a bundle, a session
  or an export.
- `tests/test-interactive.sh`: the guard on and off, the exact kubectl argv of a shell, an
  upload and a download, write accounting, the timeout difference between a read and an
  attachment, the default remote path, the overwrite prompt, credential-path masking,
  relative-path and control-byte rejection, and the published flag, keys and help.
- README section "Shell and file copy (opt-in)": the exact commands kdash runs and the
  caveats (`pods/exec`, `tar` for `cp`, distroless images, what is audited).
- `?` help, the inspector key map, the footers and the status bar advertise the three keys.

### Changed
- The disclaimer now says that kdash only reads the cluster unless interactive mode is
  enabled explicitly, and that an attachment runs with the user's rights and is not
  read-only.

## [4.13.1] - 2026-10-29

### Fixed
- The installer's closing summary listed only views 1-7. It now names every key,
  including 8 SERVICES, 9 STORAGE, `E` Events, `!` explanations, `Enter`/`i` inspect,
  `:` command palette and `F` filters.

### Added
- Versioned downloads in the README: every release with its own immutable GitHub
  Release, per-version direct links (`kdash`, `kdash-bundle.sh`, `kdash-<version>.tar.gz`,
  `SHA256SUMS`) and a one-command install of one exact version.
- Fresh 4.13.1 screenshots: 22 saved live screens of the new views and the inspector in
  `samples/cli_413/`, with the raw `.ansi` / `.txt` captures and manifest in
  `artifacts/feature-screens-20261029-151233/`, checksummed in
  `samples/cli_413/SHA256SUMS`. `scripts/validate-all.sh` now verifies that set and its
  manifest; `scripts/update-checksums.sh` regenerates both.
- The 4.13.1 captures were redacted with `scripts/redact-run.sh` (context, personal
  paths, host and the other tenants of that shared development cluster) and re-rendered
  so text and pixels agree; the mapping stays private, as in `samples/README.md`.

## [4.13.0] - 2026-10-29

### Added
- `kdash --doctor` and a `doctor` view: read-only checks of the kubeconfig, context,
  endpoint, pods, nodes, services, EndpointSlices, PVCs, Events and the Metrics API.
  Failures are classified (RBAC, authentication, TLS, unreachable, timeout) and a missing
  Metrics API is reported as a capability gap, not as an outage.
- Pod inspector (`Enter` / `i`, `--inspect POD`): summary, containers, Events, `describe`
  and opt-in, bounded current / previous logs. Logs never reach reports or sessions.
- Inspector find and drill-down: `/` finds in the current pane (context kept, matches
  highlighted, count in the header), `n`/`N` jump between matches, `&` keeps only the
  matching lines, `L` filters by log level, `f` follows a log pane, and `w` exports the
  pane you are looking at to `$KDASH_REPORT_DIR/inspector/`.
- Container picker (`c`): every container including init/debug with readiness, restarts,
  state, last exit reason and image; `1`-`9` opens one directly, `l`/`p` opens its logs.
  The header shows the selected container's live state.
- Command palette (`:`) with fixed handlers, and structured pod filters (`F`,
  `--selector`, `--status`, `--node`, `--workload`, `--unhealthy`).
- Kubernetes Events (`E`, `--events`) and evidence-backed explanations (`!`, `--explain`):
  observed fact, possible explanation and the next read-only check; coverage gaps are
  shown as unknown.
- Views **8 SERVICES** (Ingress -> Service -> EndpointSlice -> ready pods) and
  **9 STORAGE** (Pod -> PVC -> PV -> StorageClass, measured usage only when a metrics
  source exists).
- `src/` modules, `scripts/build.sh` (assembles `kdash` and the installer),
  `scripts/package-release.sh` and `.github/workflows/release.yml` (versioned downloads),
  `RELEASES.md`.
- Tests: `test-runtime.sh`, `test-events.sh`, `test-health.sh`, `test-inspector.sh`, all
  fixture-only (no cluster, no kubeconfig).

### Changed
- Cluster reads run in a background worker; a snapshot is adopted only when complete, so a
  slow API call no longer blocks the keyboard. Failed reads keep the last good inventory,
  back off and recover automatically; the header shows data age and `STALE`.
- The tab bar lists the newer views too (`8 SVCS  9 STOR  E EVENTS  ! WHY`, full names from
  200 columns) and the panel views share the standard header and status bar, so every view
  shows the tab bar, the clock, the health line and the `AUDITED` marker. The author credit
  yields to the tab bar instead of wrapping the header line, and the status bar hint reads
  `1-9 view`.
- A first background read now reports `collecting` instead of `not collected`, and an
  invalidated spec shows `spec re-reading` instead of seconds since the epoch.
- `scripts/validate-all.sh` runs every test under `tests/`, counts checksum entries from
  the files themselves and compares against the matching remote branch.

### Fixed
- `-A` / `--all-namespaces` was placed before the kubectl verb and was rejected; it now
  follows the resource.
- A successful read that returned no pods kept the previous pods on screen.
- Slow collection could block key handling.
- Service selectors and PVC access modes no longer print a trailing comma.
- `-v <unknown>` now lists every view in its error message.

## [Unreleased]

### Added
- `docs/` folder: the DevOps user guide and the explainer that describes how to
  read each view and its evidence.
- Open-source project files: `LICENSE`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`,
  `SECURITY.md`, `CHANGELOG.md`, issue and pull-request templates, `CODEOWNERS`,
  a CI workflow, `.editorconfig` and `.gitignore`.
- `scripts/redact-run.sh` and `scripts/redact-history.sh`: replace
  environment-specific names (cluster context, namespaces, product and site
  wording, operator, host and home paths) across a run, the samples and the
  documentation, and across already-committed history, using a private mapping
  that is never committed.
- `scripts/capture-feature-screens.sh`, `scripts/make-sample-gallery.ps1`,
  `scripts/collect-html-samples.ps1`, `scripts/render-cli-samples.ps1`,
  `scripts/compress-raw-captures.sh` and `scripts/update-checksums.sh`: capture
  the screens, build the published samples and keep the checksums honest.
- `scripts/wsl-validation.sh` and `scripts/wsl-env-probe.sh`: one command that
  inventories the host, uninstalls, verifies the removal, reinstalls, runs kdash
  live for N minutes per namespace, captures views 1-7, exports the HTML reports
  and writes a run inventory.
- `scripts/validate-all.sh`: one command that checks everything the repository
  publishes - Bash syntax, the embedded installer payload, the uninstall tests,
  every checksum, the recorded run and its captures, the samples, the absence of
  environment, product, site or personal names and of credentials, the README
  references and the git state. CI runs the same script.
- `artifacts/` and `samples/`: a complete, redacted validation run with its logs,
  raw captures, recorded sessions, reports and audit trail, plus the screenshots
  published in the README.

### Changed
- The PowerShell helpers no longer hard-code a Python path: they look for an
  interpreter that has `pyte` and `Pillow`, or take `-Python PATH`.
- `.gitattributes` pins the Bash entry points to LF so a checkout on Windows
  cannot break execution under WSL.

### Fixed
- `scripts/redact-run.sh` did not escape replacement text, so a mapping whose
  replacement contained `/` produced an invalid rule set that silently changed
  nothing; the rules are now validated before anything is touched.
- The same script could replace a gzip-compressed capture with an empty archive
  when the rewrite failed; a capture is now only replaced when the rewrite
  produced content.
- `scripts/redact-history.sh` gained `--detect`, so a mapping that also rewrites
  text kept on purpose (an author credit, for example) no longer marks the tip
  commit as pre-redaction and strips its screenshots.

## [4.12.0]

### Added
- View **7 ALERTS**: one live page with the verdict (CRITICAL / WARNING /
  HEALTHY), a health line per section, and every critical and warning signal with
  its age, live value, trend and the `kubectl` action to run under it, followed by
  the live top consumers and recent events.

## [4.11.0]

### Added
- Session recorder: a live run keeps namespace totals, per-node and per-pod
  samples and change events (added / removed / status / restarts / OOMKilled /
  rescheduled / OOM risk / node state) on disk.
- Namespace report: one HTML file with every tab plus the recorded history.

## [4.10.0]

### Added
- View **6 NET & DISK IO**: network in / out and disk read / write and IOPS over
  time, per worker node and per pod, with this namespace's share of each node.

## [4.9.0]

### Added
- `--report` evidence bundle (text, TSV, CSV and a combined HTML dashboard).
- `--snapshot [all|1-6|names]`: one standalone HTML report per view, plus
  `index.html`.

## [4.8.0]

### Added
- Colours that stay readable on light and dark terminals, and glyph sets that
  survive PuTTY and MobaXterm fonts.

## [4.7.0]

### Added
- Per-pod detail lines: node, pool, pod IP, owning workload, QoS class, status,
  last exit reason and container waiting reasons.

## [4.6.0]

### Added
- Filter (`/`), pan (`h`/`l`), sort cycling (`s`/`o`) and a pinned header and
  footer with a scrolling body.

## [4.5.0]

### Added
- HTML export of the view on screen (`e`, then `c`) with filter, sort and per
  table CSV.

## [4.4.0]

### Added
- Views **4 IP POOL** and **5 MEMORY** (live charts, OOM risk, growth forecast).

## [4.3.0]

### Added
- View **3 WORKLOADS**: replicas, rollout, per-pod placement and the
  pods-per-node matrix that shows HA risk.

## [4.2.0]

### Added
- View **2 NODE POOLS** redesigned: namespace and cluster summary, comparison
  graphs per pool, every node listed, `PODS ns/all` and `clReq%` columns.

## [4.1.0]

### Added
- Session history and the all-tabs namespace report (`x`), plus
  `--session-report` to rebuild it after kdash exits.

## [4.0.0]

### Added
- The read-only `kubectl` wrapper, the audit trail with its hash chain, the
  standalone uninstaller, `-v/--view`, `-o tsv|csv`, and the installer that
  replaces older copies and verifies a login shell.
