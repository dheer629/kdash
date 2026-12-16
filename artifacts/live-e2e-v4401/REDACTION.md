# Publication notes for the kdash 4.40.1 live evidence

The run was executed in the release build workspace, not on the maintainer's
WSL workstation. A dedicated, unprivileged test account (`kdtest`) on the
workspace host (`vm`) ran the installed CLI against a local single-node k3s
cluster (context `kdash-local`, node `kdash-node`).

No text was rewritten. The account and host names are throwaway test names, so
the published reports, logs, captures and audit logs are the bytes the run
wrote. Every recorded hash describes the published file.

The isolated kdash configuration directories (disclaimer acceptance, default
namespace, recent namespaces) are not published.

The hash-chained audit logs are untouched; `audit-verify.txt` records that each
chain verifies. Each verification appends its own audit event, so the event
counts there are one higher than at the end of the run.

## Cluster notes

- k3s v1.37.3+k3s1 from its GitHub release, with the k3s air-gap images.
- Docker Hub cannot be reached from the workspace. The fixtures' `busybox:1.36`
  image was built locally from Ubuntu's busybox-static package (BusyBox
  v1.36.1, Ubuntu 1:1.36.1-6ubuntu3.1); its applets are symbolic links to
  `/bin/busybox`, where the Docker Hub image uses hard links.
- The kubelet ran with `container-log-max-size=100Ki` and
  `container-log-max-files=4`, so container logs rotate within the run and the
  whole-log check reads real rotated files.
- The workspace kernel exposes cgroup v1, so the kubelet ran with
  `fail-cgroupv1=false`; containerd restricts OOM score adjustment because the
  workspace withholds `CAP_SYS_RESOURCE`.
- The workspace `tar` wrapper saves archived links as plain files. With the
  maintainer's approval, the transfer fixture suites and `transfer-live/` used
  the system `tar` (`/usr/bin/tar`), so links in their own archives survive.
- The cluster was paused while the fixture suites ran; `tests/test-health.sh`
  is timing-sensitive under full CPU load on the two-core workspace.
