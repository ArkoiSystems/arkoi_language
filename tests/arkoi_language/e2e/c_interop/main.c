// Calls the functions of library.ark, which use the calling convention of C.

#include <stdbool.h>
#include <stdint.h>

int32_t add(int32_t a, int32_t b);
double scale(double x);
int64_t sum(int64_t a, int64_t b, int64_t c, int64_t d, int64_t e, int64_t f, int64_t g, int64_t h);
int64_t pick(double x, int64_t a, double y, int64_t b);
bool is_positive(int64_t x);

int main(void) {
    if (add(40, 2) != 42) {
        return 1;
    }
    if (scale(2.0) != 5.0) {
        return 2;
    }
    if (sum(1, 2, 3, 4, 5, 6, 7, 80) != 108) {
        return 3;
    }
    if (pick(1.0, 10, 2.0, 20) != 10 || pick(3.0, 10, 2.0, 20) != 20) {
        return 4;
    }
    if (!is_positive(5) || is_positive(-5)) {
        return 5;
    }
    return 0;
}
