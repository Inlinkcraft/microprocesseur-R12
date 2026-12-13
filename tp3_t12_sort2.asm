# Bubble Sort variant: tp3_t12_bubble_gt_no_cust
# Progress display: packed BCD stored at Mem[0] (three direct 4-bit seven-segment digits).
# Input is preserved at Mem[0x006..0x006+N-1]; sorted output begins at Mem[0x007+N].
# Scratch: Mem[0x100]=last unsorted output address H; Mem[0x101]=output base B; Mem[0x102]=packed-BCD completed passes.
# Stop: store Mem[3] (0xFA2) to Mem[4] (0xFFF).
# Branch offsets are relative to the branch instruction PC, matching performance(1).bin.

# PC 00
sub R0, R0, R0
# PC 01
ldr R1, R0, 5
# PC 02
addi R2, R0, 6
# PC 03
add R3, R2, R1
# PC 04
addi R3, R3, 1
# COPY:
# PC 05
ldr R0, R2, 0
# PC 06
str R0, R3, 0
# PC 07
addi R2, R2, 1
# PC 08
addi R3, R3, 1
# PC 09
subi R1, R1, 1
# PC 0A
bnz R1, -5
# PC 0B
sub R0, R0, R0
# PC 0C
ldr R1, R0, 5
# PC 0D
sub R3, R3, R1
# PC 0E
add R2, R3, R1
# PC 0F
subi R2, R2, 1
# PC 10
addi R0, R0, 1
# PC 11
shli R0, R0, 4
# PC 12
shli R0, R0, 4
# PC 13
str R2, R0, 0
# PC 14
str R3, R0, 1
# PC 15
sub R1, R1, R1
# PC 16
str R1, R0, 2
# CHECK_INITIAL:
# PC 17
ldr R2, R0, 0
# PC 18
ldr R3, R0, 1
# PC 19
gt R1, R2, R3
# PC 1A
bnz R1, 13
# EARLY_DONE:
# PC 1B
ldr R1, R0, 2
# PC 1C
addi R1, R1, 1
# PC 1D
sub R3, R3, R3
# PC 1E
addi R3, R3, 10
# PC 1F
sub R3, R1, R3
# PC 20
bnz R3, 2
# PC 21
addi R1, R1, 6
# PC 22
sub R3, R3, R3
# PC 23
str R1, R3, 0
# PC 24
ldr R2, R3, 3
# PC 25
ldr R1, R3, 4
# PC 26
str R2, R1, 0
# START:
# PC 27
ldr R3, R0, 1
# INNER:
# PC 28
ldr R1, R3, 0
# PC 29
addi R2, R3, 1
# PC 2A
ldr R2, R2, 0
# PC 2B
gt R1, R1, R2
# PC 2C
bz R1, 6
# PC 2D
ldr R1, R3, 0
# PC 2E
str R2, R3, 0
# PC 2F
addi R3, R3, 1
# PC 30
str R1, R3, 0
# PC 31
subi R3, R3, 1
# ADVANCE:
# PC 32
addi R3, R3, 1
# PC 33
ldr R2, R0, 0
# PC 34
gt R1, R2, R3
# PC 35
bz R1, 2
# INNER_TRAMP:
# PC 36
bnz R1, -14
# PASS:
# PC 37
ldr R2, R0, 0
# PC 38
subi R2, R2, 1
# PC 39
str R2, R0, 0
# PC 3A
ldr R1, R0, 2
# PC 3B
addi R1, R1, 1
# PC 3C
sub R3, R3, R3
# PC 3D
addi R3, R3, 10
# PC 3E
sub R3, R1, R3
# PC 3F
bnz R3, 2
# PC 40
addi R1, R1, 6
# PC 41
str R1, R0, 2
# PC 42
sub R3, R3, R3
# PC 43
str R1, R3, 0
# PC 44
ldr R2, R0, 0
# PC 45
ldr R3, R0, 1
# PC 46
gt R1, R2, R3
# PC 47
bnz R1, 13
# LATE_DONE:
# PC 48
ldr R1, R0, 2
# PC 49
addi R1, R1, 1
# PC 4A
sub R3, R3, R3
# PC 4B
addi R3, R3, 10
# PC 4C
sub R3, R1, R3
# PC 4D
bnz R3, 2
# PC 4E
addi R1, R1, 6
# PC 4F
sub R3, R3, R3
# PC 50
str R1, R3, 0
# PC 51
ldr R2, R3, 3
# PC 52
ldr R1, R3, 4
# PC 53
str R2, R1, 0
# RESTART:
# PC 54
ldr R3, R0, 1
# PC 55
bnz R1, -31
