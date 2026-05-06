#include <string.h>
#include <stdint.h>

/* variable in custom section */
volatile int x __attribute__((section(".var_x_section"))) = 10;

/* linker symbols */
extern uint8_t _my_reserved_start;
extern uint8_t _my_reserved_end;

int main(void)
{
    /* read x */
    int val = x;

    /* write new value */
    x = 66;

    /* correct data to write */
    int data = 66;

    /* write into reserved memory */
    memcpy(&_my_reserved_start, &data, sizeof(data));

    return 0;
}
