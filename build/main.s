# 0 "src/main.S"
# 0 "<built-in>"
# 0 "<command-line>"
# 1 "src/main.S"
# 1 "/usr/avr/include/avr/io.h" 1 3
# 93 "/usr/avr/include/avr/io.h" 3
# 1 "/usr/avr/include/avr/sfr_defs.h" 1 3
# 94 "/usr/avr/include/avr/io.h" 2 3
# 257 "/usr/avr/include/avr/io.h" 3
# 1 "/usr/avr/include/avr/iom328p.h" 1 3
# 258 "/usr/avr/include/avr/io.h" 2 3
# 723 "/usr/avr/include/avr/io.h" 3
# 1 "/usr/avr/include/avr/portpins.h" 1 3
# 724 "/usr/avr/include/avr/io.h" 2 3

# 1 "/usr/avr/include/avr/common.h" 1 3
# 726 "/usr/avr/include/avr/io.h" 2 3



# 1 "/usr/avr/include/avr/version.h" 1 3
# 730 "/usr/avr/include/avr/io.h" 2 3







# 1 "/usr/avr/include/avr/fuse.h" 1 3
# 738 "/usr/avr/include/avr/io.h" 2 3


# 1 "/usr/avr/include/avr/lock.h" 1 3
# 741 "/usr/avr/include/avr/io.h" 2 3
# 2 "src/main.S" 2

.section .data

.section .bss

.section .text
  .org 0x00
  SBI ((((0x0A) + 0x20)) - 0x20), 2
  CBI ((((0x0A) + 0x20)) - 0x20), 4
AGAIN:
  RCALL DELAY
  SBIC ((((0x09) + 0x20)) - 0x20), 4
  RJMP OVER
  CBI ((((0x0B) + 0x20)) - 0x20), 2
  RJMP AGAIN
OVER:
  SBI ((((0x0B) + 0x20)) - 0x20), 2
  RJMP AGAIN

DELAY:

                LDI R20, 40
DELAY1: LDI R21, 250
DELAY2: LDI R22, 250
DELAY3: DEC R22
                NOP
                BRNE DELAY3

                DEC r21
                BRNE DELAY2

                DEC r20
                BRNE DELAY1

                RET
