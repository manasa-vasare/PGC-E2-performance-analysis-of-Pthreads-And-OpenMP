# Multithreaded Programming with Pthreads and OpenMP

A complete C-based parallel programming experiment covering thread creation, thread management, work distribution, race conditions, synchronization, coordination, and performance analysis using POSIX threads (Pthreads) and OpenMP.

## Experiment

**Develop multithreaded programs using parallel programming libraries to understand thread creation, management, and coordination.**

The implementation progresses from a single thread to multiple threads, shared-data problems, synchronization, OpenMP work sharing, thread coordination, and performance measurement.

## What this repository contains

### Pthreads

- Create one thread — `thread1.c`
- Create multiple threads — `thread2.c`
- Divide work among threads — `thread_sum.c`
- Demonstrate a race condition — `race.c`
- Protect shared data with a mutex — `mutex.c`
- Measure performance — `pthread_perf.c`

### OpenMP

- Create a parallel region and identify threads — `omp1.c`
- Divide loop work and combine results with reduction — `omp_sum.c`
- Demonstrate a race condition — `omp_race.c`
- Protect a critical section — `omp_critical.c`
- Coordinate threads with a barrier — `omp_barrier.c`
- Measure performance — `omp_perf.c`

### Performance analysis

- Sequential baseline
- Pthreads execution time
- OpenMP execution time
- Speedup
- Parallel efficiency
- Execution-time, speedup, and efficiency graphs

## Requirements

- Windows with WSL Ubuntu, or another Linux environment
- GCC
- POSIX thread support
- OpenMP support in GCC
- `make` (optional)

Check the compiler:

```bash
gcc --version
gcc -fopenmp --version
```

For Ubuntu/WSL, install the required build tools with:

```bash
sudo apt update
sudo apt install build-essential -y
```

## Clone the repository

```bash
git clone https://github.com/<YOUR-USERNAME>/parallel-programming-pthreads-openmp.git
cd parallel-programming-pthreads-openmp
```

## Build everything

The Makefile compiles the sequential, Pthreads, and OpenMP programs.

```bash
make
```

To remove generated executables:

```bash
make clean
```

---

# Part A — Pthreads

Pthreads provides explicit thread creation and synchronization.

## 1. Create one thread

Run:

```bash
./src/pthreads/thread1
```

Expected pattern:

```text
Hello from the thread!
Main thread finished.
```

### Key functions

```c
pthread_create()
pthread_join()
```

`pthread_create()` creates one additional thread each time it is executed. `pthread_join()` waits for that thread to finish.

## 2. Create multiple threads

Run:

```bash
./src/pthreads/thread2
```

The program executes `pthread_create()` four times, creating four additional threads.

The order of the thread messages can vary because thread scheduling is not fixed.

## 3. Divide work among threads

Run:

```bash
./src/pthreads/thread_sum
```

Expected final result:

```text
Total sum = 360
```

The array is divided across four threads:

```text
Thread 1 → 10 + 20 = 30
Thread 2 → 30 + 40 = 70
Thread 3 → 50 + 60 = 110
Thread 4 → 70 + 80 = 150
```

The main thread combines the partial sums to obtain 360.

## 4. Demonstrate a race condition

Run:

```bash
./src/pthreads/race
```

Expected count:

```text
400000
```

The actual count can be lower and can vary between runs because multiple threads modify the same shared variable without synchronization.

## 5. Protect shared data with a mutex

Run:

```bash
./src/pthreads/mutex
```

Expected:

```text
Expected counter = 400000
Actual counter   = 400000
```

The mutex protects the `counter++` operation so that only one thread enters the protected section at a time.

## 6. Pthreads performance benchmark

Run:

```bash
./src/pthreads/pthread_perf
```

Test these thread counts:

```text
1
2
4
6
16
```

The benchmark uses the same one-billion-iteration workload used by the sequential and OpenMP versions.

---

# Part B — OpenMP

OpenMP provides a higher-level parallel programming model using compiler directives and runtime support.

## 1. Parallel region and thread identification

Run:

```bash
./src/openmp/omp1
```

The program uses:

```c
#pragma omp parallel
omp_get_thread_num()
omp_get_num_threads()
```

The thread execution order can vary.

## 2. Work sharing and reduction

Run:

```bash
./src/openmp/omp_sum
```

Expected final result:

```text
Total sum = 360
```

The loop is distributed using:

```c
#pragma omp parallel for reduction(+:total_sum)
```

## 3. Demonstrate a race condition

Run:

```bash
./src/openmp/omp_race
```

The expected count is 400000, but the actual value can be incorrect because multiple threads update the same shared variable.

## 4. Protect a critical section

Run:

```bash
./src/openmp/omp_critical
```

Expected:

```text
Expected counter = 400000
Actual counter   = 400000
```

The critical section ensures that only one thread at a time executes `counter++`.

## 5. Coordinate threads with a barrier

Run:

```bash
./src/openmp/omp_barrier
```

Every `completed Stage 1` message should appear before any `started Stage 2` message.

## 6. OpenMP performance benchmark

Run:

```bash
./src/openmp/omp_perf
```

Test:

```text
1
2
4
6
16
```

---

# Part C — Performance Analysis

The performance benchmark uses:

```text
N = 1,000,000,000 iterations
```

Wall-clock time is measured using `clock_gettime(CLOCK_MONOTONIC, ...)`.

## Sequential baseline

The measured execution time was:

```text
1.385656 seconds
```

## Measured execution times

| Threads | Pthreads (s) | OpenMP (s) |
|---:|---:|---:|
| 1 | 1.370635 | 1.365853 |
| 2 | 0.716545 | 0.717964 |
| 4 | 0.358445 | 0.358842 |
| 6 | 0.241560 | 0.241392 |
| 16 | 0.143211 | 0.140732 |

## Speedup

Speedup is calculated as:

```text
Speedup = Sequential Time / Parallel Time
```

For 16 OpenMP threads:

```text
1.385656 / 0.140732 ≈ 9.85×
```

## Efficiency

Efficiency is calculated as:

```text
Efficiency = (Speedup / Number of Threads) × 100
```

For 16 OpenMP threads:

```text
(9.846 / 16) × 100 ≈ 61.5%
```

## Performance results

| Threads | Pthreads Speedup | OpenMP Speedup | Pthreads Efficiency | OpenMP Efficiency |
|---:|---:|---:|---:|---:|
| 1 | 1.011× | 1.014× | 101.10% | 101.45% |
| 2 | 1.934× | 1.930× | 96.69% | 96.50% |
| 4 | 3.866× | 3.861× | 96.64% | 96.54% |
| 6 | 5.736× | 5.740× | 95.60% | 95.67% |
| 16 | 9.676× | 9.846× | 60.47% | 61.54% |

## Graphs

### Execution time vs number of threads

![Execution Time vs Number of Threads](results/plots/execution_time_vs_threads.png)

### Speedup vs number of threads

![Speedup vs Number of Threads](results/plots/speedup_vs_threads.png)

### Efficiency vs number of threads

![Efficiency vs Number of Threads](results/plots/efficiency_vs_threads.png)

## Interpretation

Increasing the number of threads generally reduces execution time for this workload. Speedup increases with thread count, but it is not perfectly linear because practical parallel programs have overhead from thread management, scheduling, synchronization, memory access, operating-system activity, and non-parallel work.

---

# Documentation

A formatted experiment manual is included in both Word and PDF formats:

- `docs/Multithreaded_Pthreads_OpenMP_Experiment_Final.docx`
- `docs/Multithreaded_Pthreads_OpenMP_Experiment_Final.pdf`

The manual contains the complete step-by-step procedure, code, compilation commands, expected outputs, explanations, performance tables, and embedded graphs.

# Reproducing the benchmark

The benchmark commands used for the recorded measurements are listed in:

```text
scripts/benchmark-commands.txt
```

Run the sequential program first, then run the Pthreads and OpenMP performance programs using the same thread counts.

Because execution time depends on the machine and system load, new runs may differ from the recorded measurements.

# Final workflow

```text
Thread creation
      ↓
Multiple threads
      ↓
Work distribution
      ↓
Shared data
      ↓
Race condition
      ↓
Synchronization
      ↓
Thread coordination
      ↓
Sequential benchmark
      ↓
Pthreads benchmark
      ↓
OpenMP benchmark
      ↓
Speedup and efficiency
      ↓
Performance graphs
```

---

## Repository structure

```text
parallel-programming-pthreads-openmp/
├── README.md
├── Makefile
├── .gitignore
├── docs/
│   ├── Multithreaded_Pthreads_OpenMP_Experiment_Final.docx
│   └── Multithreaded_Pthreads_OpenMP_Experiment_Final.pdf
├── src/
│   ├── sequential/
│   │   └── sequential.c
│   ├── pthreads/
│   │   ├── thread1.c
│   │   ├── thread2.c
│   │   ├── thread_sum.c
│   │   ├── race.c
│   │   ├── mutex.c
│   │   └── pthread_perf.c
│   └── openmp/
│       ├── omp1.c
│       ├── omp_sum.c
│       ├── omp_race.c
│       ├── omp_critical.c
│       ├── omp_barrier.c
│       └── omp_perf.c
├── results/
│   ├── README.md
│   ├── performance_results.csv
│   └── plots/
│       ├── execution_time_vs_threads.png
│       ├── speedup_vs_threads.png
│       └── efficiency_vs_threads.png
└── scripts/
    └── benchmark-commands.txt
```
