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
  LDI R16, 0xff
  OUT ((((0x0A) + 0x20)) - 0x20), R16
L:
  LDI R16, 0x01
  LDI R17, 0xff
L1:
  RCALL DELAY_1S
  CP R17, R16
  BRGE L
  LSL R16
  OUT ((((0x0B) + 0x20)) - 0x20), R16
  RJMP L1

DELAY_1S:

                LDI R20, 4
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
