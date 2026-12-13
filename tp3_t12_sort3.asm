# Bubble Sort variant: tp3_t12_bubble_cust_max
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
# PC 17
sub R0, R0, R0
# PC 18
addi R2, R0, 1
# PC 19
shli R2, R2, 4
# PC 1A
shli R2, R2, 4
# PC 1B
ldr R1, R2, 0
# PC 1C
ldr R3, R2, 1
# PC 1D
sub R1, R1, R3
# PC 1E
bnz R1, 13
# EARLY_DONE:
# PC 1F
ldr R1, R2, 2
# PC 20
addi R1, R1, 1
# PC 21
sub R3, R3, R3
# PC 22
addi R3, R3, 10
# PC 23
sub R3, R1, R3
# PC 24
bnz R3, 2
# PC 25
addi R1, R1, 6
# PC 26
sub R3, R3, R3
# PC 27
str R1, R3, 0
# PC 28
ldr R2, R3, 3
# PC 29
ldr R1, R3, 4
# PC 2A
str R2, R1, 0
# START:
# PC 2B
ldr R3, R2, 1
# INNER:
# PC 2C
ldr R1, R3, 0
# PC 2D
addi R2, R3, 1
# PC 2E
ldr R2, R2, 0
# PC 2F
cust R0, R1, R2
# PC 30
sub R2, R0, R1
# PC 31
bz R2, 6
# PC 32
str R1, R3, 0
# PC 33
addi R3, R3, 1
# PC 34
str R0, R3, 0
# PC 35
subi R3, R3, 1
# PC 36
bnz R2, 7
# A_MAX:
# PC 37
addi R2, R3, 1
# PC 38
ldr R2, R2, 0
# PC 39
str R2, R3, 0
# PC 3A
addi R3, R3, 1
# PC 3B
str R0, R3, 0
# PC 3C
subi R3, R3, 1
# ADVANCE:
# PC 3D
addi R3, R3, 1
# PC 3E
sub R0, R0, R0
# PC 3F
addi R2, R0, 1
# PC 40
shli R2, R2, 4
# PC 41
shli R2, R2, 4
# PC 42
ldr R1, R2, 0
# PC 43
sub R1, R1, R3
# PC 44
bz R1, 2
# INNER_TRAMP:
# PC 45
bz R0, -25
# PASS:
# PC 46
ldr R1, R2, 0
# PC 47
subi R1, R1, 1
# PC 48
str R1, R2, 0
# PC 49
ldr R1, R2, 2
# PC 4A
addi R1, R1, 1
# PC 4B
sub R3, R3, R3
# PC 4C
addi R3, R3, 10
# PC 4D
sub R3, R1, R3
# PC 4E
bnz R3, 2
# PC 4F
addi R1, R1, 6
# PC 50
str R1, R2, 2
# PC 51
sub R3, R3, R3
# PC 52
str R1, R3, 0
# PC 53
ldr R1, R2, 0
# PC 54
ldr R3, R2, 1
# PC 55
sub R1, R1, R3
# PC 56
bnz R1, 13
# LATE_DONE:
# PC 57
ldr R1, R2, 2
# PC 58
addi R1, R1, 1
# PC 59
sub R3, R3, R3
# PC 5A
addi R3, R3, 10
# PC 5B
sub R3, R1, R3
# PC 5C
bnz R3, 2
# PC 5D
addi R1, R1, 6
# PC 5E
sub R3, R3, R3
# PC 5F
str R1, R3, 0
# PC 60
ldr R2, R3, 3
# PC 61
ldr R1, R3, 4
# PC 62
str R2, R1, 0
# RESTART:
# PC 63
ldr R3, R2, 1
# PC 64
bz R0, -31
