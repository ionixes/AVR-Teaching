#include <avr/io.h>

.section .data

.section .bss

.section .text
  .org 0x00
  LDI R16, 0xff
  OUT         _SFR_IO_ADDR (DDRD), R16
L:
  LDI R16, 0x01
  LDI R17, 0xff
L1: 
  RCALL DELAY_1S
  CP R17, R16
  BRGE L
  LSL R16
  OUT         _SFR_IO_ADDR (PORTD), R16
  RJMP L1
  
DELAY_1S:

                LDI         R20, 4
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
