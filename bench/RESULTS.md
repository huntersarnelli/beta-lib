# Benchmark results (2026-12-07)

Machine: Intel Core i9-14900KF, Singular 4.4.1 under WSL2 (Ubuntu), beta.lib 0.3.0. Each Singular process was limited to 4 GB of memory.

- `bench.out`: the completed cases (14 rows), as reported in the note's timing table.
  - The first 12 rows come from one run of all cases.
  - That run was aborted on case 13, w = (4,11,17), k = 2, d = 55: `betaDirect` exceeded the 4 GB memory limit.
  - The last 2 rows come from a second run, with one process per case (`run_cases.sh`).
- `bench_qh.out`: `betaQH` results recorded in the second run before `betaDirect` started.
  - w = (4,7,9), d = 63 (case 17): `betaDirect` did not finish within 10 minutes.
  - w = (7,8,19), d = 64 (case 18): the run was stopped by hand while `betaDirect` was running. This is not a measured failure.
- Case 16, w = (3,19,20), d = 60: did not finish within 10 minutes. It started before `betaQH` results were recorded separately, so no value is available.
- `bench_polys.txt`: the polynomials of the rows above, for reproducibility. The random members differ between the two runs, because the random state depends on which cases ran before.

Cases 19 to 28 were not run.
