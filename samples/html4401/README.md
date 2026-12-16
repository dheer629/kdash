# kdash 4.40.1 live HTML reports

The files in this directory come from the generated reports of
[`live-e2e-v4401`](../../artifacts/live-e2e-v4401), running the installed kdash 4.40.1 against a local
single-node k3s cluster in the release build workspace. The [results](../../artifacts/live-e2e-v4401/results.json) and [checks](../../artifacts/live-e2e-v4401/checks.tsv)
record export validation; the [terminal gallery](../cli_4401/README.md) records
the corresponding live interface.
Actual local workload names, cluster context and measured values are preserved.

The namespace report includes Overview, six resource tabs and recorded History,
plus FMEA and Secrets map tabs when live diagnostic extras are enabled. Offline
session reconstruction omits these live extras.
CLI Alerts appear in the Overview; Services, Storage, Events and explanations are
preserved in the evidence bundle's diagnostic text/tables rather than extra
namespace HTML tabs. Missing metrics remain unavailable instead of becoming zero.

FMEA has a static HTML worksheet and CSV, TSV and JSON exports in
`fmea/`. Current combined namespace reports also include a searchable, sortable
FMEA tab. Browser checks cover both forms with actual failure-mode rows.


The Secrets map has a static HTML report under `secrets/` and a tab in current
combined namespace reports. Its live
fixture and browser checks verify certificate metadata and workload usage;
secret values and private-key material are not included.

Reports are self-contained for local viewing and include table search/sort,
CSV/JSON export, themes, timezone selection and chart controls where data exists.
Multi-megabyte full-log export dumps stay in the evidence bundle (checks, raw
terminal captures and representative export files) instead of being committed
here; the run's `SHA256SUMS` covers every published byte.

| File | Bytes |
|---|---:|
| [extended/fmea/runs/kdash-local_kdash-e2e/20261216180400.tsv](extended/fmea/runs/kdash-local_kdash-e2e/20261216180400.tsv) | 1042 |
| [extended/with-extras/fmea/runs/kdash-local_kdash-e2e/20261216180647.tsv](extended/with-extras/fmea/runs/kdash-local_kdash-e2e/20261216180647.tsv) | 1053 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/cluster_ns.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/cluster_ns.csv) | 256 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/containers.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/containers.csv) | 758 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/ip.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/ip.csv) | 644 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/ipblocks.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/ipblocks.csv) | 173 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/memory.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/memory.csv) | 632 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/meta.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/meta.csv) | 1044 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/nodes.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/nodes.csv) | 669 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/pods.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/pods.csv) | 1222 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/pools.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/pools.csv) | 469 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/services.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/services.csv) | 237 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/subnets.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/subnets.csv) | 44 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/wl_node.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/wl_node.csv) | 515 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/workloads.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/csv/workloads.csv) | 610 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/diagnostics/events.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/diagnostics/events.tsv) | 9866 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/diagnostics/health-volume-usage.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/diagnostics/health-volume-usage.tsv) | 0 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/fmea.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/fmea.csv) | 8091 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/report.html](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/report.html) | 38089 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/secrets.csv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/secrets.csv) | 1314 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/secrets.json](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/secrets.json) | 2809 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/cluster_ns.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/cluster_ns.tsv) | 256 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/containers.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/containers.tsv) | 789 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/ip.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/ip.tsv) | 651 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/ipblocks.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/ipblocks.tsv) | 173 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/memory.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/memory.tsv) | 655 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/meta.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/meta.tsv) | 1047 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/nodes.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/nodes.tsv) | 687 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/pods.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/pods.tsv) | 1246 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/pools.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/pools.tsv) | 477 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/services.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/services.tsv) | 243 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/subnets.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/subnets.tsv) | 44 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/wl_node.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/wl_node.tsv) | 520 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/workloads.tsv](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633/tsv/workloads.tsv) | 654 |
| [extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633.html](extended/with-extras/kdash_kdash-local_kdash-e2e_20261216_180633.html) | 38089 |
| [extended/with-extras-snapshot/fmea/runs/kdash-local_kdash-e2e/20261216180704.tsv](extended/with-extras-snapshot/fmea/runs/kdash-local_kdash-e2e/20261216180704.tsv) | 1053 |
| [extended/with-extras-snapshot/index.html](extended/with-extras-snapshot/index.html) | 1012 |
| [extended/with-extras-snapshot/kdash_namespace_report_kdash-local_kdash-e2e_20261216_180651.html](extended/with-extras-snapshot/kdash_namespace_report_kdash-local_kdash-e2e_20261216_180651.html) | 286782 |
| [extended/without-extras/index.html](extended/without-extras/index.html) | 1006 |
| [extended/without-extras/kdash_namespace_report_kdash-local_kdash-e2e_20261216_180706.html](extended/without-extras/kdash_namespace_report_kdash-local_kdash-e2e_20261216_180706.html) | 249544 |
| [fmea/fmea_kdash-local_kdash-e2e_20261216_173923.html](fmea/fmea_kdash-local_kdash-e2e_20261216_173923.html) | 14835 |
| [fmea/runs/kdash-local_kdash-e2e/20261216173721.tsv](fmea/runs/kdash-local_kdash-e2e/20261216173721.tsv) | 1053 |
| [fmea/runs/kdash-local_kdash-e2e/20261216173829.tsv](fmea/runs/kdash-local_kdash-e2e/20261216173829.tsv) | 1042 |
| [fmea/runs/kdash-local_kdash-e2e/20261216173843.tsv](fmea/runs/kdash-local_kdash-e2e/20261216173843.tsv) | 1035 |
| [fmea/runs/kdash-local_kdash-e2e/20261216173856.tsv](fmea/runs/kdash-local_kdash-e2e/20261216173856.tsv) | 1035 |
| [fmea/runs/kdash-local_kdash-e2e/20261216173909.tsv](fmea/runs/kdash-local_kdash-e2e/20261216173909.tsv) | 1035 |
| [fmea/runs/kdash-local_kdash-e2e/20261216173923.tsv](fmea/runs/kdash-local_kdash-e2e/20261216173923.tsv) | 1035 |
| [fmea/runs/kdash-local_kdash-e2e/20261216173937.tsv](fmea/runs/kdash-local_kdash-e2e/20261216173937.tsv) | 1024 |
| [fmea/runs/kdash-local_kdash-e2e/20261216173952.tsv](fmea/runs/kdash-local_kdash-e2e/20261216173952.tsv) | 1024 |
| [fmea/runs/kdash-local_kdash-e2e/20261216174006.tsv](fmea/runs/kdash-local_kdash-e2e/20261216174006.tsv) | 1024 |
| [fmea/worksheet.csv](fmea/worksheet.csv) | 8039 |
| [fmea/worksheet.json](fmea/worksheet.json) | 15831 |
| [fmea/worksheet.tsv](fmea/worksheet.tsv) | 7941 |
| [index.html](index.html) | 2548 |
| [kdash_audit_20261216_174949.csv](kdash_audit_20261216_174949.csv) | 197211 |
| [kdash_audit_20261216_174949.html](kdash_audit_20261216_174949.html) | 443871 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/cluster_ns.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/cluster_ns.csv) | 256 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/containers.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/containers.csv) | 758 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/io_nodes.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/io_nodes.csv) | 245 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/io_pods.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/io_pods.csv) | 437 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/ip.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/ip.csv) | 644 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/ipblocks.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/ipblocks.csv) | 173 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/memory.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/memory.csv) | 632 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/meta.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/meta.csv) | 1191 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/nodes.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/nodes.csv) | 669 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/pods.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/pods.csv) | 1222 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/pools.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/pools.csv) | 469 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/services.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/services.csv) | 237 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/subnets.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/subnets.csv) | 44 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/wl_node.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/wl_node.csv) | 515 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/csv/workloads.csv](kdash_kdash-local_kdash-e2e_20261216_173729/csv/workloads.csv) | 610 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/diagnostics/events.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/diagnostics/events.tsv) | 9861 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/diagnostics/health-volume-usage.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/diagnostics/health-volume-usage.tsv) | 0 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/fmea.csv](kdash_kdash-local_kdash-e2e_20261216_173729/fmea.csv) | 8091 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/report.html](kdash_kdash-local_kdash-e2e_20261216_173729/report.html) | 38089 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/secrets.csv](kdash_kdash-local_kdash-e2e_20261216_173729/secrets.csv) | 1314 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/secrets.json](kdash_kdash-local_kdash-e2e_20261216_173729/secrets.json) | 2809 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/cluster_ns.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/cluster_ns.tsv) | 256 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/containers.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/containers.tsv) | 789 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/io_nodes.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/io_nodes.tsv) | 269 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/io_pods.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/io_pods.tsv) | 473 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/ip.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/ip.tsv) | 651 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/ipblocks.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/ipblocks.tsv) | 173 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/memory.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/memory.tsv) | 655 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/meta.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/meta.tsv) | 1203 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/nodes.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/nodes.tsv) | 687 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/pods.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/pods.tsv) | 1246 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/pools.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/pools.tsv) | 477 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/services.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/services.tsv) | 243 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/subnets.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/subnets.tsv) | 44 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/wl_node.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/wl_node.tsv) | 520 |
| [kdash_kdash-local_kdash-e2e_20261216_173729/tsv/workloads.tsv](kdash_kdash-local_kdash-e2e_20261216_173729/tsv/workloads.tsv) | 654 |
| [kdash_kdash-local_kdash-e2e_20261216_173729.html](kdash_kdash-local_kdash-e2e_20261216_173729.html) | 38089 |
| [kdash_memory_dashboard_kdash-local_kdash-e2e_20261216_173723.html](kdash_memory_dashboard_kdash-local_kdash-e2e_20261216_173723.html) | 98664 |
| [kdash_memory_dashboard_kdash-local_kdash-e2e_20261216_173726.html](kdash_memory_dashboard_kdash-local_kdash-e2e_20261216_173726.html) | 98598 |
| [kdash_namespace_ip_pool_kdash-local_kdash-e2e_20261216_173723.html](kdash_namespace_ip_pool_kdash-local_kdash-e2e_20261216_173723.html) | 83585 |
| [kdash_namespace_report_kdash-local_kdash-e2e_20261216_173709.html](kdash_namespace_report_kdash-local_kdash-e2e_20261216_173709.html) | 291892 |
| [kdash_namespace_report_kdash-local_kdash-e2e_20261216_174948.html](kdash_namespace_report_kdash-local_kdash-e2e_20261216_174948.html) | 259736 |
| [kdash_network_disk_io_kdash-local_kdash-e2e_20261216_173723.html](kdash_network_disk_io_kdash-local_kdash-e2e_20261216_173723.html) | 70974 |
| [kdash_node_pools_worker_nodes_kdash-local_kdash-e2e_20261216_173723.html](kdash_node_pools_worker_nodes_kdash-local_kdash-e2e_20261216_173723.html) | 91370 |
| [kdash_node_pools_worker_nodes_kdash-local_kdash-e2e_20261216_173726.html](kdash_node_pools_worker_nodes_kdash-local_kdash-e2e_20261216_173726.html) | 91291 |
| [kdash_pod_container_resources_kdash-local_kdash-e2e_20261216_173723.html](kdash_pod_container_resources_kdash-local_kdash-e2e_20261216_173723.html) | 98739 |
| [kdash_workloads_per_worker_node_kdash-local_kdash-e2e_20261216_173723.html](kdash_workloads_per_worker_node_kdash-local_kdash-e2e_20261216_173723.html) | 88587 |
| [screenshots/combined-fmea.png](screenshots/combined-fmea.png) | 314722 |
| [screenshots/combined-secrets.png](screenshots/combined-secrets.png) | 256754 |
| [screenshots/fmea.png](screenshots/fmea.png) | 226806 |
| [screenshots/history.png](screenshots/history.png) | 166973 |
| [screenshots/io.png](screenshots/io.png) | 164495 |
| [screenshots/ip.png](screenshots/ip.png) | 223992 |
| [screenshots/mem.png](screenshots/mem.png) | 214155 |
| [screenshots/nodes.png](screenshots/nodes.png) | 229814 |
| [screenshots/overview.png](screenshots/overview.png) | 253659 |
| [screenshots/pods.png](screenshots/pods.png) | 244472 |
| [screenshots/secrets.png](screenshots/secrets.png) | 180991 |
| [screenshots/workloads.png](screenshots/workloads.png) | 231798 |
| [secrets/fmea/runs/kdash-local_kdash-e2e/20261216171822.tsv](secrets/fmea/runs/kdash-local_kdash-e2e/20261216171822.tsv) | 1053 |
| [secrets/index.html](secrets/index.html) | 990 |
| [secrets/kdash_namespace_report_kdash-local_kdash-e2e_20261216_171809.html](secrets/kdash_namespace_report_kdash-local_kdash-e2e_20261216_171809.html) | 300964 |
| [secrets/secrets/secrets_kdash-local_kdash-e2e_20261216_171727.html](secrets/secrets/secrets_kdash-local_kdash-e2e_20261216_171727.html) | 6019 |

Verify the published bytes with `sha256sum -c SHA256SUMS` in this directory.
Keep the relative filenames together when sharing. Review operational metadata
before distributing reports. Historical reports retain their original capture
version: [4.19.2](../html419/README.md), [4.23.1](../html423/README.md), [4.24.1](../html4241/README.md), [4.27.3](../html4273/README.md), [4.27.4](../html4274/README.md), [4.32.0](../html4320/README.md), [4.37.0](../html4370/README.md), [4.39.0](../html4390/README.md), [4.12.0](../html/).
