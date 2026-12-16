# kdash 4.40.1 validation

4.40.1 combines the row-filtering search box with the fixes made in this
repository after 4.39.0: case-insensitive dashboard search, `e` for the Events
view and Ctrl-E for the HTML menu. 4.40.0 was a bundle build that was not
published.

| File | SHA-256 |
|---|---|
| `kdash` | `a436545df958abb623a99fcfab7bd7c251e8519c50aabf8f3297544223dd43c9` |
| `kdash-bundle.sh` | `2f5a2e171b3ccc30b37ab142051338c10e658326ed8ec3dc1d49f812da2d1f9d` |

## Changes and their checks

| Change | Validation |
|---|---|
| Search box keeps only the matching rows | `tests/test-row-filter.sh` runs the shipped `STICKY_AWK`, `ROWF_AWK` and `rowf_index` on a marked view body. A matching pod keeps its workload, detail line and container, and other rows are hidden. The match and hidden counts are checked. Titles, headers, legend lines and frames stay, and the marks are removed. A table without a match prints its note. Boxed tables keep their frame. An incomplete pattern hides nothing, and with the search off every row is shown. |
| Case-insensitive patterns | `tests/test-row-filter.sh` checks that `APP-SERVER-1` and `App-Server` match lowercase rows. `tests/test-keys.sh` checks `awk -v ic=1` in the search and the documented wording. |
| `e` / `E` Events, Ctrl-E HTML menu | `tests/test-keys.sh` checks the key bindings, the usage text, the README and the installer summary. |
| Header index and panel views | `tests/test-runtime.sh` loads the header index together with the row filter and checks the panel views. |

## Results in the build workspace

The checks ran on Ubuntu 24.04.5 with bash 5.2.21, GNU Awk 5.2.1, mawk 1.3.4
and ShellCheck 0.9.0.

- `scripts/build.sh --check`: the source modules, the CLI and the installer are
  synchronized.
- Fixture suites: 19 of the 21 suites pass with gawk and with mawk. The
  uninstaller suite passes when run as an unprivileged user, as it requires.
- `tests/test-transfer.sh` and `tests/test-transfer-verification.sh` fail in
  this workspace. They fail the same way on the unchanged 4.39.0 `main`: the
  workspace's `tar` saves archived symbolic links as plain files, and these
  suites check links.
- GitHub CI on the pull request (Ubuntu runner, standard `tar`) passes all 21
  fixture suites, including both transfer suites and the uninstaller suite. Its
  only failure is the pending live evidence below.
- ShellCheck at warning level: no findings in `kdash`. The installer has
  one SC1090 notice for its configuration `source`, as 4.39.0 had.
- Clean install, twice, for a new user with its own aliases in `~/.bashrc`:
  every alias is kept, and `kdash --version` prints `kdash 4.40.1`.
- bash 4.4 was not available in this workspace. The 4.40.1 changes add no
  bash 5 syntax: no `EPOCHREALTIME`, `SRANDOM`, `wait -p`, `${var@U}` or
  bash 5 `shopt` options.

## Live run (pending)

The repository publishes a version only with live evidence for its exact
`kdash` hash. `scripts/validate-publication.py` therefore fails, and CI is red,
until the run below is recorded. Run it in WSL against the local cluster, in the
same way as the 4.39.0 run (see [CONTRIBUTING.md](../CONTRIBUTING.md#live-feature-and-screenshot-validation)):

```bash
cd ~/kdash
git fetch origin
git checkout release/4.40.1
sha256sum -c SHA256SUMS
bash kdash-bundle.sh
exec bash -l
```

```bash
cd ~/kdash
kdash --version
python3 scripts/live-e2e.py --context kdash-local --namespace kdash-e2e --setup --native-screenshots --output artifacts/live-e2e-v4401 --gallery samples/cli_4401
python3 scripts/test-extended-live.py --context kdash-local --namespace kdash-e2e --native-screenshots --require-rotated --output artifacts/live-e2e-v4401/extended --gallery samples/cli_4401 --merge-to artifacts/live-e2e-v4401
python3 scripts/test-secrets-live.py --context kdash-local --namespace kdash-e2e --setup --screenshots --output artifacts/live-e2e-v4401/secrets --gallery samples/cli_4401/secrets
```

Then run the browser checks with `scripts/validate-html.mjs` as in
CONTRIBUTING.md, write `live-e2e-v4401` to `artifacts/latest-e2e.txt`, and run
`python3 scripts/publish-live-samples.py --run artifacts/live-e2e-v4401 --gallery samples/cli_4401 --html-gallery samples/html4401`.
Next, apply the redaction mapping used for earlier runs with
`scripts/redact-run.sh`, then run `bash scripts/update-checksums.sh` and
`bash scripts/validate-all.sh`. When the run is committed and CI passes, tag
`v4.40.1`.

The 4.39.0 record keeps its own checks, screenshots and results.
[4.39.0 validation](VALIDATION-4.39.0.md)
