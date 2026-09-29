CC=gcc
CFLAGS=-Wall -O2
PTHREAD_FLAGS=-pthread
OMP_FLAGS=-fopenmp

# Directories
SRC_SEQ=src/sequential
SRC_PTH=src/pthreads
SRC_OMP=src/openmp

# Executables
SEQ_EXEC=$(SRC_SEQ)/sequential
PTH_EXECS=$(SRC_PTH)/thread1 $(SRC_PTH)/thread2 $(SRC_PTH)/thread_sum $(SRC_PTH)/race $(SRC_PTH)/mutex $(SRC_PTH)/pthread_perf
OMP_EXECS=$(SRC_OMP)/omp1 $(SRC_OMP)/omp_sum $(SRC_OMP)/omp_race $(SRC_OMP)/omp_critical $(SRC_OMP)/omp_barrier $(SRC_OMP)/omp_perf

all: sequential pthreads openmp

sequential: $(SEQ_EXEC)

pthreads: $(PTH_EXECS)

openmp: $(OMP_EXECS)

$(SRC_SEQ)/%: $(SRC_SEQ)/%.c
	$(CC) $(CFLAGS) $< -o $@

$(SRC_PTH)/%: $(SRC_PTH)/%.c
	$(CC) $(CFLAGS) $(PTHREAD_FLAGS) $< -o $@

$(SRC_OMP)/%: $(SRC_OMP)/%.c
	$(CC) $(CFLAGS) $(OMP_FLAGS) $< -o $@

clean:
	rm -f $(SEQ_EXEC) $(PTH_EXECS) $(OMP_EXECS)
