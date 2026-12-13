# R1: array start index
# R2: array length (aka variable i)
ldr  r2, r2, 5      # *(array length)
ldr  r1, r1, 6      # *(array start index)
bz   r2, 10

# R0: tmp '\0' value
# R3: tmp total
loop:
    subi r2, r2, 1  # --i
    ldr  r0, r1, 0
    addi r1, r1, 1  # ++pointer
    sub  r3, r3, r3
    ldr  r3, r3, 0
    add  r3, r3, r0 # new total
    sub  r0, r0, r0
    str  r3, r0, 0
    bnz  r2, -8     # to :loop

# R0: stop value
# R1: stop address
sub  r1, r1, r1
ldr  r0, r1, 3
ldr  r1, r1, 4
str  r0, r1, 0
