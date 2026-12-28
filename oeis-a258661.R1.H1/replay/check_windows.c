#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

static int is_exception(int n) {
    return n == 1 || n == 2 || n == 1009 || n == 15051 || n == 15052 || n == 21772;
}

static int is_square_form(int n) {
    for (int k = 1; 36 * k * k <= n + 3; ++k) {
        int square = 36 * k * k;
        if (n + 2 == square || n + 3 == square) {
            return 1;
        }
    }
    return 0;
}

int main(void) {
    const int limit = 10000000;
    const int last = limit + 3;
    uint8_t *composite = calloc((size_t)last + 1, 1);
    uint8_t *represented = calloc((size_t)last + 1, 1);
    int *primes = malloc(((size_t)last / 2 + 1) * sizeof *primes);
    if (!composite || !represented || !primes) {
        fputs("Allocation failed.\n", stderr);
        free(composite);
        free(represented);
        free(primes);
        return 1;
    }

    for (int p = 2; p * p <= last; ++p) {
        if (composite[p]) {
            continue;
        }
        for (int n = p * p; n <= last; n += p) {
            composite[n] = 1;
        }
    }
    int count = 0;
    for (int n = 2; n <= last; ++n) {
        if (!composite[n]) {
            primes[count++] = n;
        }
    }
    for (int i = 0; i < count && primes[i] * primes[i] <= last; ++i) {
        int square = primes[i] * primes[i];
        for (int j = 0; j < count && primes[j] <= last - square; ++j) {
            represented[square + primes[j]] = 1;
        }
    }

    int early = 0, early_forms = 0, exceptions = 0, total = 0, unexpected = 0;
    for (int m = 1; m <= limit; ++m) {
        if (represented[m] || represented[m + 1] || represented[m + 2] || represented[m + 3]) {
            continue;
        }
        int form = is_square_form(m);
        ++total;
        if (m <= 100000) {
            ++early;
            early_forms += form;
        }
        exceptions += is_exception(m);
        unexpected += !form && !is_exception(m);
    }
    printf("limit\tempty_windows\tsquare_forms\tlisted_exceptions\tunexpected\n");
    printf("%d\t%d\t%d\t%d\t%d\n", 100000, early, early_forms, exceptions, early - early_forms - exceptions);
    printf("%d\t%d\t%d\t%d\t%d\n", limit, total, total - exceptions - unexpected, exceptions, unexpected);

    free(composite);
    free(represented);
    free(primes);
    return unexpected != 0;
}
