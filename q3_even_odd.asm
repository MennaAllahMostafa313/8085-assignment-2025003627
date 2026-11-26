; Q3: Check if an 8-bit number is Even (00H) or Odd (01H)
ORG 2000H

LDA 2500H      ; Load 8-bit number into Accumulator
ANI 01H        ; Mask all bits except LSB (D0)
JZ EVEN_NUM    ; If result is zero, number is Even

MVI A, 01H     ; Odd number -> result = 01H
JMP STORE_RES

EVEN_NUM:
MVI A, 00H     ; Even number -> result = 00H

STORE_RES:
STA 2501H      ; Store result at memory location 2501H

HLT            ; Halt execution
