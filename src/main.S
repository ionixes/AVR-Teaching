#include <avr/io.h>

.section .data

.section .bss

.section .text
  .org 0x00
  SBI _SFR_IO_ADDR(DDRD), 2
  CBI _SFR_IO_ADDR(DDRD), 4
AGAIN:
  RCALL DELAY
  SBIC _SFR_IO_ADDR(PIND), 4
  RJMP OVER
  CBI _SFR_IO_ADDR(PORTD), 2
  RJMP AGAIN
OVER:
  SBI _SFR_IO_ADDR(PORTD), 2
  RJMP AGAIN

DELAY:

                LDI         R20, 40
DELAY1:         LDI         R21, 250
DELAY2:         LDI         R22, 250
DELAY3:         DEC         R22
                NOP
                BRNE        DELAY3

                DEC         r21
                BRNE        DELAY2

                DEC         r20
                BRNE        DELAY1

                RET
