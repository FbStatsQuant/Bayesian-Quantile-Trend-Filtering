#include <Rinternals.h>
#include <time.h>

SEXP e46_clock(void) {
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC, &t)) Rf_error("clock_gettime failed");
    return Rf_ScalarReal(t.tv_sec + 1e-9 * t.tv_nsec);
}
