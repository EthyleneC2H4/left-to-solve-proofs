#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>

static uint64_t gcd(uint64_t a, uint64_t b) {
    while (b != 0) {
        uint64_t remainder = a % b;
        a = b;
        b = remainder;
    }
    return a;
}

int main(void) {
    const uint64_t limit = UINT64_C(114279184);
    uint64_t state = 4;
    uint64_t record = 0;

    puts("n\tgcd");
    for (uint64_t n = 1; n <= limit; ++n) {
        uint64_t value = gcd(state, n);
        if (value > record) {
            printf("%" PRIu64 "\t%" PRIu64 "\n", n, value);
            record = value;
        }
        state = value == 1 ? state + n : n / value;
    }
    return 0;
}
