### bli_dgemm_ukrgen_sme_sf_2vx1v_2vx1
.text
.global bli_dgemm_ukrgen_sme_sf_2vx1v_2vx1_asm
.type bli_dgemm_ukrgen_sme_sf_2vx1v_2vx1_asm, %function
bli_dgemm_ukrgen_sme_sf_2vx1v_2vx1_asm:
.cfi_startproc
add sp,sp,#-96
.cfi_adjust_cfa_offset 96
str x19, [sp]
.cfi_rel_offset x19, 0
str x20, [sp, #8]
.cfi_rel_offset x20, 8
str x21, [sp, #16]
.cfi_rel_offset x21, 16
str d8, [sp, #24]
.cfi_rel_offset d8, 24
str d9, [sp, #32]
.cfi_rel_offset d9, 32
str d10, [sp, #40]
.cfi_rel_offset d10, 40
str d11, [sp, #48]
.cfi_rel_offset d11, 48
str d12, [sp, #56]
.cfi_rel_offset d12, 56
str d13, [sp, #64]
.cfi_rel_offset d13, 64
str d14, [sp, #72]
.cfi_rel_offset d14, 72
str d15, [sp, #80]
.cfi_rel_offset d15, 80
# x0 = k
# x1 = base(A)
# x2 = base(B)
# x3 = base(C)
# x4 = base(alpha)
# x5 = base(beta)
# x6 = stride(C,n)
smstart
ptrue p0.d
cntd x7
mul x8,x7,x6
mov x9,#-24
decb x9, ALL, MUL #2
mov x10,#-24
decb x10, ALL, MUL #4
mov x11,#-32
decb x11, ALL, MUL #4
mov x16,x6
decb x16, ALL, MUL #1
mov x17,#32
incb x17, ALL, MUL #4
mov x19,#8
incb x19, ALL, MUL #1
and x20,x0,#3
lsr x0,x0,#2
zero {za0.d}
zero {za1.d}
dup z0.d,#0
dup z1.d,#0
cbz x0,.ukr7_done
ld1d {z2.d}, p0/z, [x2]
add x2,x2,x19
ld1d {z3.d}, p0/z, [x1]
ld1d {z4.d}, p0/z, [x2]
add x2,x2,x19
ld1d {z5.d}, p0/z, [x1, #1, MUL VL]
ld1d {z6.d}, p0/z, [x2]
add x2,x2,x19
ld1d {z7.d}, p0/z, [x1, #2, MUL VL]
ld1d {z16.d}, p0/z, [x2]
add x2,x2,x9
ld1d {z17.d}, p0/z, [x1, #3, MUL VL]
ld1rd {z18.d}, p0/z, [x2]
incb x1, ALL, MUL #4
add x2,x2,x19
ld1rd {z19.d}, p0/z, [x2]
add x2,x2,x19
ld1rd {z20.d}, p0/z, [x2]
add x2,x2,x19
ld1rd {z21.d}, p0/z, [x2]
add x2,x2,x10
add x2,x2,x17
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.d,p0/m,p0/m,z3.d,z2.d
fmopa za1.d,p0/m,p0/m,z5.d,z2.d
fmla z0.d,p0/m,z3.d,z18.d
fmla z1.d,p0/m,z5.d,z18.d
fmopa za0.d,p0/m,p0/m,z7.d,z4.d
fmopa za1.d,p0/m,p0/m,z17.d,z4.d
fmla z0.d,p0/m,z7.d,z19.d
fmla z1.d,p0/m,z17.d,z19.d
ld1d {z2.d}, p0/z, [x2]
add x2,x2,x19
ld1d {z22.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z22.d,z6.d
fmla z0.d,p0/m,z22.d,z20.d
ld1d {z23.d}, p0/z, [x1, #1, MUL VL]
fmopa za1.d,p0/m,p0/m,z23.d,z6.d
fmla z1.d,p0/m,z23.d,z20.d
ld1d {z4.d}, p0/z, [x2]
add x2,x2,x19
ld1d {z24.d}, p0/z, [x1, #2, MUL VL]
fmopa za0.d,p0/m,p0/m,z24.d,z16.d
fmla z0.d,p0/m,z24.d,z21.d
ld1d {z25.d}, p0/z, [x1, #3, MUL VL]
ld1d {z6.d}, p0/z, [x2]
fmopa za1.d,p0/m,p0/m,z25.d,z16.d
fmla z1.d,p0/m,z25.d,z21.d
add x2,x2,x19
ld1d {z3.d}, p0/z, [x1, #4, MUL VL]
ld1d {z16.d}, p0/z, [x2]
add x2,x2,x9
ld1d {z5.d}, p0/z, [x1, #5, MUL VL]
ld1rd {z18.d}, p0/z, [x2]
add x2,x2,x19
ld1d {z7.d}, p0/z, [x1, #6, MUL VL]
ld1rd {z19.d}, p0/z, [x2]
add x2,x2,x19
ld1d {z17.d}, p0/z, [x1, #7, MUL VL]
ld1rd {z20.d}, p0/z, [x2]
incb x1, ALL, MUL #8
add x2,x2,x19
ld1rd {z21.d}, p0/z, [x2]
add x2,x2,#8
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.d,p0/m,p0/m,z3.d,z2.d
fmopa za1.d,p0/m,p0/m,z5.d,z2.d
fmla z0.d,p0/m,z3.d,z18.d
fmla z1.d,p0/m,z5.d,z18.d
fmopa za0.d,p0/m,p0/m,z7.d,z4.d
fmopa za1.d,p0/m,p0/m,z17.d,z4.d
fmla z0.d,p0/m,z7.d,z19.d
fmla z1.d,p0/m,z17.d,z19.d
ld1d {z22.d}, p0/z, [x1]
add x2,x2,x17
fmopa za0.d,p0/m,p0/m,z22.d,z6.d
fmla z0.d,p0/m,z22.d,z20.d
ld1d {z23.d}, p0/z, [x1, #1, MUL VL]
add x2,x2,x11
ld1d {z24.d}, p0/z, [x1, #2, MUL VL]
fmopa za1.d,p0/m,p0/m,z23.d,z6.d
fmla z1.d,p0/m,z23.d,z20.d
fmopa za0.d,p0/m,p0/m,z24.d,z16.d
fmla z0.d,p0/m,z24.d,z21.d
ld1d {z25.d}, p0/z, [x1, #3, MUL VL]
fmopa za1.d,p0/m,p0/m,z25.d,z16.d
fmla z1.d,p0/m,z25.d,z21.d
incb x1, ALL, MUL #4
.ukr7_done:
cbz x20,.ukr7_taildone
.ukr7_tail:
add x20,x20,#-1
ld1d {z2.d}, p0/z, [x2]
incb x2, ALL, MUL #1
ld1d {z3.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z3.d,z2.d
ld1d {z5.d}, p0/z, [x1, #1, MUL VL]
fmopa za1.d,p0/m,p0/m,z5.d,z2.d
ld1rd {z18.d}, p0/z, [x2]
fmla z0.d,p0/m,z3.d,z18.d
fmla z1.d,p0/m,z5.d,z18.d
decb x2, ALL, MUL #1
incb x1, ALL, MUL #2
add x2,x2,#8
incb x2, ALL, MUL #1
cbnz x20,.ukr7_tail
.ukr7_taildone:
ldr d2, [x5]
fmov d3,xzr
fcmp d2,d3
b.ne .ukr0_try0
ldr d2, [x4]
mov x0,#4607182418800017408
fmov d3,x0
fcmp d2,d3
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr d2, [x5]
mov x0,#4607182418800017408
fmov d3,x0
fcmp d2,d3
b.ne .ukr0_try2
ldr d2, [x4]
mov x0,#4607182418800017408
fmov d3,x0
fcmp d2,d3
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr d2, [x4]
mov x0,#4607182418800017408
fmov d3,x0
fcmp d2,d3
b.ne .ukr0_try4
b .ukr0_case4
.ukr0_try4:
b .ukr0_case5
b .ukr0_cases_end
.ukr0_case0:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr1_slices:
add x1,x1,#-2
st1d {za0v.d[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1d {za1v.d[w12, 0]}, p0, [x0]
add x0,x0,x16
st1d {za0v.d[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1d {za1v.d[w12, 1]}, p0, [x0]
add x0,x0,x16
add x12,x12,#2
cbnz x1,.ukr1_slices
st1d {z0.d}, p0, [x0]
st1d {z1.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
ld1rd {z2.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
fmul z3.d,z0.d,z2.d
fmul z0.d,z1.d,z2.d
.ukr2_slices:
add x1,x1,#-2
mova z1.d,p0/m,za0v.d[w12,0]
mova z4.d,p0/m,za1v.d[w12,0]
fmul z5.d,z1.d,z2.d
fmul z6.d,z4.d,z2.d
st1d {z5.d}, p0, [x0]
mova z7.d,p0/m,za0v.d[w12,1]
mova z16.d,p0/m,za1v.d[w12,1]
fmul z17.d,z7.d,z2.d
fmul z18.d,z16.d,z2.d
st1d {z6.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z17.d}, p0, [x0]
st1d {z18.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
add x12,x12,#2
cbnz x1,.ukr2_slices
sub x0,x0,x8
add x0,x0,x8
st1d {z3.d}, p0, [x0]
st1d {z0.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-2
mova z2.d,p0/m,za0v.d[w12,0]
ld1d {z3.d}, p0/z, [x0]
mova z4.d,p0/m,za1v.d[w12,0]
fadd z3.d,z2.d,z3.d
ld1d {z5.d}, p0/z, [x0, #1, MUL VL]
mova z6.d,p0/m,za0v.d[w12,1]
fadd z5.d,z4.d,z5.d
add x0,x0,x6
st1d {z3.d}, p0, [x3]
mova z7.d,p0/m,za1v.d[w12,1]
st1d {z5.d}, p0, [x3, #1, MUL VL]
ld1d {z16.d}, p0/z, [x0]
add x3,x3,x6
fadd z16.d,z6.d,z16.d
ld1d {z17.d}, p0/z, [x0, #1, MUL VL]
fadd z17.d,z7.d,z17.d
st1d {z16.d}, p0, [x3]
add x0,x0,x6
st1d {z17.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr3_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1d {z2.d}, p0/z, [x0]
fadd z2.d,z0.d,z2.d
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z0.d,z1.d,z0.d
st1d {z2.d}, p0, [x3]
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
ld1rd {z2.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
.ukr4_slices:
add x1,x1,#-2
mova z3.d,p0/m,za0v.d[w12,0]
ld1d {z4.d}, p0/z, [x0]
mova z5.d,p0/m,za1v.d[w12,0]
fmla z4.d,p0/m,z3.d,z2.d
ld1d {z6.d}, p0/z, [x0, #1, MUL VL]
mova z7.d,p0/m,za0v.d[w12,1]
fmla z6.d,p0/m,z5.d,z2.d
add x0,x0,x6
st1d {z4.d}, p0, [x3]
mova z16.d,p0/m,za1v.d[w12,1]
st1d {z6.d}, p0, [x3, #1, MUL VL]
ld1d {z17.d}, p0/z, [x0]
add x3,x3,x6
fmla z17.d,p0/m,z7.d,z2.d
ld1d {z18.d}, p0/z, [x0, #1, MUL VL]
fmla z18.d,p0/m,z16.d,z2.d
st1d {z17.d}, p0, [x3]
add x0,x0,x6
st1d {z18.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr4_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1d {z3.d}, p0/z, [x0]
fmla z3.d,p0/m,z0.d,z2.d
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z0.d,p0/m,z1.d,z2.d
st1d {z3.d}, p0, [x3]
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
ld1rd {z2.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
.ukr5_slices:
add x1,x1,#-2
mova z3.d,p0/m,za0v.d[w12,0]
ld1d {z4.d}, p0/z, [x0]
mova z5.d,p0/m,za1v.d[w12,0]
fmla z3.d,p0/m,z4.d,z2.d
ld1d {z6.d}, p0/z, [x0, #1, MUL VL]
fmla z5.d,p0/m,z6.d,z2.d
mova za0v.d[w12,0],p0/m,z3.d
add x0,x0,x6
st1d {z3.d}, p0, [x3]
mova za1v.d[w12,0],p0/m,z5.d
st1d {z5.d}, p0, [x3, #1, MUL VL]
mova z7.d,p0/m,za0v.d[w12,1]
ld1d {z16.d}, p0/z, [x0]
mova z17.d,p0/m,za1v.d[w12,1]
add x3,x3,x6
fmla z7.d,p0/m,z16.d,z2.d
ld1d {z18.d}, p0/z, [x0, #1, MUL VL]
fmla z17.d,p0/m,z18.d,z2.d
st1d {z7.d}, p0, [x3]
mova za0v.d[w12,1],p0/m,z7.d
add x0,x0,x6
st1d {z17.d}, p0, [x3, #1, MUL VL]
mova za1v.d[w12,1],p0/m,z17.d
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr5_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1d {z3.d}, p0/z, [x0]
fmla z0.d,p0/m,z3.d,z2.d
ld1d {z3.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z1.d,p0/m,z3.d,z2.d
st1d {z0.d}, p0, [x3]
st1d {z1.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
ld1rd {z2.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
ld1rd {z3.d}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-2
ld1d {z4.d}, p0/z, [x0]
mova z5.d,p0/m,za0v.d[w12,0]
mova z6.d,p0/m,za1v.d[w12,0]
fmul z4.d,z4.d,z2.d
ld1d {z7.d}, p0/z, [x0, #1, MUL VL]
mova z16.d,p0/m,za0v.d[w12,1]
fmul z7.d,z7.d,z2.d
fmla z4.d,p0/m,z5.d,z3.d
add x0,x0,x6
ld1d {z17.d}, p0/z, [x0]
mova z18.d,p0/m,za1v.d[w12,1]
fmla z7.d,p0/m,z6.d,z3.d
fmul z17.d,z17.d,z2.d
ld1d {z19.d}, p0/z, [x0, #1, MUL VL]
st1d {z4.d}, p0, [x3]
add x0,x0,x6
fmul z19.d,z19.d,z2.d
fmla z17.d,p0/m,z16.d,z3.d
st1d {z7.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
fmla z19.d,p0/m,z18.d,z3.d
st1d {z17.d}, p0, [x3]
st1d {z19.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr6_slices
sub x0,x0,x8
add x0,x0,x8
ld1d {z4.d}, p0/z, [x0]
sub x3,x3,x8
fmul z4.d,z4.d,z2.d
ld1d {z5.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmul z5.d,z5.d,z2.d
fmla z4.d,p0/m,z0.d,z3.d
st1d {z4.d}, p0, [x3]
fmla z5.d,p0/m,z1.d,z3.d
st1d {z5.d}, p0, [x3, #1, MUL VL]
.ukr0_cases_end:
smstop
ldr x19, [sp]
.cfi_restore x19
ldr x20, [sp, #8]
.cfi_restore x20
ldr x21, [sp, #16]
.cfi_restore x21
ldr d8, [sp, #24]
.cfi_restore d8
ldr d9, [sp, #32]
.cfi_restore d9
ldr d10, [sp, #40]
.cfi_restore d10
ldr d11, [sp, #48]
.cfi_restore d11
ldr d12, [sp, #56]
.cfi_restore d12
ldr d13, [sp, #64]
.cfi_restore d13
ldr d14, [sp, #72]
.cfi_restore d14
ldr d15, [sp, #80]
.cfi_restore d15
add sp,sp,#96
.cfi_adjust_cfa_offset -96
ret
.cfi_endproc
.size bli_dgemm_ukrgen_sme_sf_2vx1v_2vx1_asm, .-bli_dgemm_ukrgen_sme_sf_2vx1v_2vx1_asm
.section .note.GNU-stack,"",%progbits


### bli_dgemm_ukrgen_sme_sf_2vx1v_2vx2
.text
.global bli_dgemm_ukrgen_sme_sf_2vx1v_2vx2_asm
.type bli_dgemm_ukrgen_sme_sf_2vx1v_2vx2_asm, %function
bli_dgemm_ukrgen_sme_sf_2vx1v_2vx2_asm:
.cfi_startproc
add sp,sp,#-112
.cfi_adjust_cfa_offset 112
str x19, [sp]
.cfi_rel_offset x19, 0
str x20, [sp, #8]
.cfi_rel_offset x20, 8
str x21, [sp, #16]
.cfi_rel_offset x21, 16
str x22, [sp, #24]
.cfi_rel_offset x22, 24
str x23, [sp, #32]
.cfi_rel_offset x23, 32
str x24, [sp, #40]
.cfi_rel_offset x24, 40
str d8, [sp, #48]
.cfi_rel_offset d8, 48
str d9, [sp, #56]
.cfi_rel_offset d9, 56
str d10, [sp, #64]
.cfi_rel_offset d10, 64
str d11, [sp, #72]
.cfi_rel_offset d11, 72
str d12, [sp, #80]
.cfi_rel_offset d12, 80
str d13, [sp, #88]
.cfi_rel_offset d13, 88
str d14, [sp, #96]
.cfi_rel_offset d14, 96
str d15, [sp, #104]
.cfi_rel_offset d15, 104
# x0 = k
# x1 = base(A)
# x2 = base(B)
# x3 = base(C)
# x4 = base(alpha)
# x5 = base(beta)
# x6 = stride(C,n)
smstart
ptrue p0.d
cntd x7
mul x8,x7,x6
mov x9,#-16
decb x9, ALL, MUL #2
mov x10,#-48
decb x10, ALL, MUL #2
mov x11,#-32
decb x11, ALL, MUL #3
mov x16,x6
decb x16, ALL, MUL #1
mov x17,#-16
decb x17, ALL, MUL #1
mov x19,#32
incb x19, ALL, MUL #3
mov x20,#64
incb x20, ALL, MUL #4
mov x21,#16
incb x21, ALL, MUL #1
lsr x22,x6,#3
and x23,x0,#3
lsr x0,x0,#2
zero {za0.d}
zero {za1.d}
dup z0.d,#0
dup z1.d,#0
dup z2.d,#0
dup z3.d,#0
cbz x0,.ukr7_done
ld1d {z4.d}, p0/z, [x2]
add x2,x2,x21
ld1d {z5.d}, p0/z, [x1]
ld1d {z6.d}, p0/z, [x2]
add x2,x2,x21
ld1d {z7.d}, p0/z, [x1, #1, MUL VL]
ld1d {z16.d}, p0/z, [x2]
add x2,x2,x21
ld1d {z17.d}, p0/z, [x1, #2, MUL VL]
ld1d {z18.d}, p0/z, [x2]
add x2,x2,x10
ld1d {z19.d}, p0/z, [x1, #3, MUL VL]
ld1rd {z20.d}, p0/z, [x2]
ld1rd {z21.d}, p0/z, [x2, #8]
add x2,x2,x21
ld1rd {z22.d}, p0/z, [x2]
incb x1, ALL, MUL #4
ld1rd {z23.d}, p0/z, [x2, #8]
add x2,x2,x9
add x2,x2,x19
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.d,p0/m,p0/m,z5.d,z4.d
fmopa za1.d,p0/m,p0/m,z7.d,z4.d
fmla z0.d,p0/m,z5.d,z20.d
fmla z1.d,p0/m,z5.d,z21.d
fmopa za0.d,p0/m,p0/m,z17.d,z6.d
fmopa za1.d,p0/m,p0/m,z19.d,z6.d
fmla z2.d,p0/m,z7.d,z20.d
fmla z3.d,p0/m,z7.d,z21.d
ld1rd {z24.d}, p0/z, [x2]
fmla z0.d,p0/m,z17.d,z22.d
fmla z1.d,p0/m,z17.d,z23.d
ld1rd {z25.d}, p0/z, [x2, #8]
add x2,x2,x21
ld1d {z26.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z26.d,z16.d
fmla z2.d,p0/m,z19.d,z22.d
fmla z3.d,p0/m,z19.d,z23.d
ld1rd {z27.d}, p0/z, [x2]
ld1rd {z28.d}, p0/z, [x2, #8]
fmla z0.d,p0/m,z26.d,z24.d
fmla z1.d,p0/m,z26.d,z25.d
add x2,x2,#16
ld1d {z29.d}, p0/z, [x1, #1, MUL VL]
fmopa za1.d,p0/m,p0/m,z29.d,z16.d
ld1d {z4.d}, p0/z, [x2]
fmla z2.d,p0/m,z29.d,z24.d
fmla z3.d,p0/m,z29.d,z25.d
add x2,x2,x21
ld1d {z30.d}, p0/z, [x1, #2, MUL VL]
fmopa za0.d,p0/m,p0/m,z30.d,z18.d
ld1d {z6.d}, p0/z, [x2]
fmla z0.d,p0/m,z30.d,z27.d
fmla z1.d,p0/m,z30.d,z28.d
add x2,x2,x21
ld1d {z31.d}, p0/z, [x1, #3, MUL VL]
fmopa za1.d,p0/m,p0/m,z31.d,z18.d
ld1d {z16.d}, p0/z, [x2]
fmla z2.d,p0/m,z31.d,z27.d
fmla z3.d,p0/m,z31.d,z28.d
add x2,x2,x21
ld1d {z5.d}, p0/z, [x1, #4, MUL VL]
ld1d {z18.d}, p0/z, [x2]
add x2,x2,x10
ld1d {z7.d}, p0/z, [x1, #5, MUL VL]
ld1rd {z20.d}, p0/z, [x2]
ld1rd {z21.d}, p0/z, [x2, #8]
add x2,x2,x21
ld1d {z17.d}, p0/z, [x1, #6, MUL VL]
ld1d {z19.d}, p0/z, [x1, #7, MUL VL]
ld1rd {z22.d}, p0/z, [x2]
incb x1, ALL, MUL #8
ld1rd {z23.d}, p0/z, [x2, #8]
add x2,x2,x21
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.d,p0/m,p0/m,z5.d,z4.d
fmopa za1.d,p0/m,p0/m,z7.d,z4.d
fmla z0.d,p0/m,z5.d,z20.d
fmla z1.d,p0/m,z5.d,z21.d
fmla z2.d,p0/m,z7.d,z20.d
fmla z3.d,p0/m,z7.d,z21.d
fmopa za0.d,p0/m,p0/m,z17.d,z6.d
fmopa za1.d,p0/m,p0/m,z19.d,z6.d
ld1rd {z24.d}, p0/z, [x2]
fmla z0.d,p0/m,z17.d,z22.d
fmla z1.d,p0/m,z17.d,z23.d
ld1rd {z25.d}, p0/z, [x2, #8]
add x2,x2,x21
ld1d {z26.d}, p0/z, [x1]
fmla z2.d,p0/m,z19.d,z22.d
fmla z3.d,p0/m,z19.d,z23.d
fmopa za0.d,p0/m,p0/m,z26.d,z16.d
ld1rd {z27.d}, p0/z, [x2]
ld1rd {z28.d}, p0/z, [x2, #8]
fmla z0.d,p0/m,z26.d,z24.d
fmla z1.d,p0/m,z26.d,z25.d
ld1d {z29.d}, p0/z, [x1, #1, MUL VL]
add x2,x2,x17
fmopa za1.d,p0/m,p0/m,z29.d,z16.d
ld1d {z30.d}, p0/z, [x1, #2, MUL VL]
add x2,x2,x20
fmla z2.d,p0/m,z29.d,z24.d
fmla z3.d,p0/m,z29.d,z25.d
fmopa za0.d,p0/m,p0/m,z30.d,z18.d
ld1d {z31.d}, p0/z, [x1, #3, MUL VL]
incb x1, ALL, MUL #4
fmopa za1.d,p0/m,p0/m,z31.d,z18.d
fmla z0.d,p0/m,z30.d,z27.d
fmla z1.d,p0/m,z30.d,z28.d
add x2,x2,x11
fmla z2.d,p0/m,z31.d,z27.d
fmla z3.d,p0/m,z31.d,z28.d
.ukr7_done:
cbz x23,.ukr7_taildone
.ukr7_tail:
add x23,x23,#-1
ld1d {z4.d}, p0/z, [x2]
incb x2, ALL, MUL #1
ld1d {z5.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z5.d,z4.d
ld1d {z7.d}, p0/z, [x1, #1, MUL VL]
fmopa za1.d,p0/m,p0/m,z7.d,z4.d
ld1rd {z20.d}, p0/z, [x2]
fmla z0.d,p0/m,z5.d,z20.d
fmla z2.d,p0/m,z7.d,z20.d
ld1rd {z21.d}, p0/z, [x2, #8]
fmla z1.d,p0/m,z5.d,z21.d
fmla z3.d,p0/m,z7.d,z21.d
decb x2, ALL, MUL #1
incb x1, ALL, MUL #2
add x2,x2,#16
incb x2, ALL, MUL #1
cbnz x23,.ukr7_tail
.ukr7_taildone:
ldr d4, [x5]
fmov d5,xzr
fcmp d4,d5
b.ne .ukr0_try0
ldr d4, [x4]
mov x0,#4607182418800017408
fmov d5,x0
fcmp d4,d5
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr d4, [x5]
mov x0,#4607182418800017408
fmov d5,x0
fcmp d4,d5
b.ne .ukr0_try2
ldr d4, [x4]
mov x0,#4607182418800017408
fmov d5,x0
fcmp d4,d5
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr d4, [x4]
mov x0,#4607182418800017408
fmov d5,x0
fcmp d4,d5
b.ne .ukr0_try4
b .ukr0_case4
.ukr0_try4:
b .ukr0_case5
b .ukr0_cases_end
.ukr0_case0:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr1_slices:
add x1,x1,#-2
st1d {za0v.d[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1d {za1v.d[w12, 0]}, p0, [x0]
add x0,x0,x16
st1d {za0v.d[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1d {za1v.d[w12, 1]}, p0, [x0]
add x0,x0,x16
add x12,x12,#2
cbnz x1,.ukr1_slices
st1d {z0.d}, p0, [x0]
st1d {z1.d}, p0, [x0, x22, lsl #3]
st1d {z2.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z3.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
ld1rd {z4.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
fmul z5.d,z0.d,z4.d
fmul z0.d,z1.d,z4.d
.ukr2_slices:
add x1,x1,#-2
mova z1.d,p0/m,za0v.d[w12,0]
mova z6.d,p0/m,za1v.d[w12,0]
fmul z7.d,z1.d,z4.d
fmul z16.d,z6.d,z4.d
st1d {z7.d}, p0, [x0]
mova z17.d,p0/m,za0v.d[w12,1]
mova z18.d,p0/m,za1v.d[w12,1]
fmul z19.d,z17.d,z4.d
fmul z20.d,z18.d,z4.d
st1d {z16.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z19.d}, p0, [x0]
st1d {z20.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
add x12,x12,#2
cbnz x1,.ukr2_slices
fmul z1.d,z2.d,z4.d
fmul z2.d,z3.d,z4.d
sub x0,x0,x8
add x0,x0,x8
st1d {z5.d}, p0, [x0]
st1d {z0.d}, p0, [x0, x22, lsl #3]
st1d {z1.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z2.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-2
mova z4.d,p0/m,za0v.d[w12,0]
ld1d {z5.d}, p0/z, [x0]
mova z6.d,p0/m,za1v.d[w12,0]
fadd z5.d,z4.d,z5.d
ld1d {z7.d}, p0/z, [x0, #1, MUL VL]
mova z16.d,p0/m,za0v.d[w12,1]
fadd z7.d,z6.d,z7.d
add x0,x0,x6
st1d {z5.d}, p0, [x3]
mova z17.d,p0/m,za1v.d[w12,1]
st1d {z7.d}, p0, [x3, #1, MUL VL]
ld1d {z18.d}, p0/z, [x0]
add x3,x3,x6
fadd z18.d,z16.d,z18.d
ld1d {z19.d}, p0/z, [x0, #1, MUL VL]
fadd z19.d,z17.d,z19.d
st1d {z18.d}, p0, [x3]
add x0,x0,x6
st1d {z19.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr3_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1d {z4.d}, p0/z, [x0]
fadd z4.d,z0.d,z4.d
ld1d {z0.d}, p0/z, [x0, x22, lsl #3]
add x3,x3,x8
fadd z0.d,z1.d,z0.d
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z4.d}, p0, [x3]
fadd z1.d,z2.d,z1.d
st1d {z0.d}, p0, [x3, x22, lsl #3]
st1d {z1.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z3.d,z0.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
ld1rd {z4.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
.ukr4_slices:
add x1,x1,#-2
mova z5.d,p0/m,za0v.d[w12,0]
ld1d {z6.d}, p0/z, [x0]
mova z7.d,p0/m,za1v.d[w12,0]
fmla z6.d,p0/m,z5.d,z4.d
ld1d {z16.d}, p0/z, [x0, #1, MUL VL]
mova z17.d,p0/m,za0v.d[w12,1]
fmla z16.d,p0/m,z7.d,z4.d
add x0,x0,x6
st1d {z6.d}, p0, [x3]
mova z18.d,p0/m,za1v.d[w12,1]
st1d {z16.d}, p0, [x3, #1, MUL VL]
ld1d {z19.d}, p0/z, [x0]
add x3,x3,x6
fmla z19.d,p0/m,z17.d,z4.d
ld1d {z20.d}, p0/z, [x0, #1, MUL VL]
fmla z20.d,p0/m,z18.d,z4.d
st1d {z19.d}, p0, [x3]
add x0,x0,x6
st1d {z20.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr4_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1d {z5.d}, p0/z, [x0]
fmla z5.d,p0/m,z0.d,z4.d
ld1d {z0.d}, p0/z, [x0, x22, lsl #3]
add x3,x3,x8
fmla z0.d,p0/m,z1.d,z4.d
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z5.d}, p0, [x3]
fmla z1.d,p0/m,z2.d,z4.d
st1d {z0.d}, p0, [x3, x22, lsl #3]
st1d {z1.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z3.d,z4.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
ld1rd {z4.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
.ukr5_slices:
add x1,x1,#-2
mova z5.d,p0/m,za0v.d[w12,0]
ld1d {z6.d}, p0/z, [x0]
mova z7.d,p0/m,za1v.d[w12,0]
fmla z5.d,p0/m,z6.d,z4.d
ld1d {z16.d}, p0/z, [x0, #1, MUL VL]
fmla z7.d,p0/m,z16.d,z4.d
mova za0v.d[w12,0],p0/m,z5.d
add x0,x0,x6
st1d {z5.d}, p0, [x3]
mova za1v.d[w12,0],p0/m,z7.d
st1d {z7.d}, p0, [x3, #1, MUL VL]
mova z17.d,p0/m,za0v.d[w12,1]
ld1d {z18.d}, p0/z, [x0]
mova z19.d,p0/m,za1v.d[w12,1]
add x3,x3,x6
fmla z17.d,p0/m,z18.d,z4.d
ld1d {z20.d}, p0/z, [x0, #1, MUL VL]
fmla z19.d,p0/m,z20.d,z4.d
st1d {z17.d}, p0, [x3]
mova za0v.d[w12,1],p0/m,z17.d
add x0,x0,x6
st1d {z19.d}, p0, [x3, #1, MUL VL]
mova za1v.d[w12,1],p0/m,z19.d
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr5_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1d {z5.d}, p0/z, [x0]
fmla z0.d,p0/m,z5.d,z4.d
ld1d {z5.d}, p0/z, [x0, x22, lsl #3]
add x3,x3,x8
fmla z1.d,p0/m,z5.d,z4.d
ld1d {z5.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z0.d}, p0, [x3]
fmla z2.d,p0/m,z5.d,z4.d
st1d {z1.d}, p0, [x3, x22, lsl #3]
st1d {z2.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z3.d,p0/m,z0.d,z4.d
st1d {z3.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
ld1rd {z4.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
ld1rd {z5.d}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-2
ld1d {z6.d}, p0/z, [x0]
mova z7.d,p0/m,za0v.d[w12,0]
mova z16.d,p0/m,za1v.d[w12,0]
fmul z6.d,z6.d,z4.d
ld1d {z17.d}, p0/z, [x0, #1, MUL VL]
mova z18.d,p0/m,za0v.d[w12,1]
fmul z17.d,z17.d,z4.d
fmla z6.d,p0/m,z7.d,z5.d
add x0,x0,x6
ld1d {z19.d}, p0/z, [x0]
mova z20.d,p0/m,za1v.d[w12,1]
fmla z17.d,p0/m,z16.d,z5.d
fmul z19.d,z19.d,z4.d
ld1d {z21.d}, p0/z, [x0, #1, MUL VL]
st1d {z6.d}, p0, [x3]
add x0,x0,x6
fmul z21.d,z21.d,z4.d
fmla z19.d,p0/m,z18.d,z5.d
st1d {z17.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
fmla z21.d,p0/m,z20.d,z5.d
st1d {z19.d}, p0, [x3]
st1d {z21.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr6_slices
sub x0,x0,x8
add x0,x0,x8
ld1d {z6.d}, p0/z, [x0]
sub x3,x3,x8
fmul z6.d,z6.d,z4.d
ld1d {z7.d}, p0/z, [x0, x22, lsl #3]
add x3,x3,x8
fmul z7.d,z7.d,z4.d
fmla z6.d,p0/m,z0.d,z5.d
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z6.d}, p0, [x3]
fmul z0.d,z0.d,z4.d
fmla z7.d,p0/m,z1.d,z5.d
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
fmla z0.d,p0/m,z2.d,z5.d
fmul z1.d,z1.d,z4.d
st1d {z7.d}, p0, [x3, x22, lsl #3]
st1d {z0.d}, p0, [x3, #1, MUL VL]
fmla z1.d,p0/m,z3.d,z5.d
add x3,x3,x6
st1d {z1.d}, p0, [x3, #1, MUL VL]
.ukr0_cases_end:
smstop
ldr x19, [sp]
.cfi_restore x19
ldr x20, [sp, #8]
.cfi_restore x20
ldr x21, [sp, #16]
.cfi_restore x21
ldr x22, [sp, #24]
.cfi_restore x22
ldr x23, [sp, #32]
.cfi_restore x23
ldr x24, [sp, #40]
.cfi_restore x24
ldr d8, [sp, #48]
.cfi_restore d8
ldr d9, [sp, #56]
.cfi_restore d9
ldr d10, [sp, #64]
.cfi_restore d10
ldr d11, [sp, #72]
.cfi_restore d11
ldr d12, [sp, #80]
.cfi_restore d12
ldr d13, [sp, #88]
.cfi_restore d13
ldr d14, [sp, #96]
.cfi_restore d14
ldr d15, [sp, #104]
.cfi_restore d15
add sp,sp,#112
.cfi_adjust_cfa_offset -112
ret
.cfi_endproc
.size bli_dgemm_ukrgen_sme_sf_2vx1v_2vx2_asm, .-bli_dgemm_ukrgen_sme_sf_2vx1v_2vx2_asm
.section .note.GNU-stack,"",%progbits


### bli_dgemm_ukrgen_sme_sf_2vx1v_2vx3
.text
.global bli_dgemm_ukrgen_sme_sf_2vx1v_2vx3_asm
.type bli_dgemm_ukrgen_sme_sf_2vx1v_2vx3_asm, %function
bli_dgemm_ukrgen_sme_sf_2vx1v_2vx3_asm:
.cfi_startproc
add sp,sp,#-128
.cfi_adjust_cfa_offset 128
str x19, [sp]
.cfi_rel_offset x19, 0
str x20, [sp, #8]
.cfi_rel_offset x20, 8
str x21, [sp, #16]
.cfi_rel_offset x21, 16
str x22, [sp, #24]
.cfi_rel_offset x22, 24
str x23, [sp, #32]
.cfi_rel_offset x23, 32
str x24, [sp, #40]
.cfi_rel_offset x24, 40
str x25, [sp, #48]
.cfi_rel_offset x25, 48
str d8, [sp, #56]
.cfi_rel_offset d8, 56
str d9, [sp, #64]
.cfi_rel_offset d9, 64
str d10, [sp, #72]
.cfi_rel_offset d10, 72
str d11, [sp, #80]
.cfi_rel_offset d11, 80
str d12, [sp, #88]
.cfi_rel_offset d12, 88
str d13, [sp, #96]
.cfi_rel_offset d13, 96
str d14, [sp, #104]
.cfi_rel_offset d14, 104
str d15, [sp, #112]
.cfi_rel_offset d15, 112
# x0 = k
# x1 = base(A)
# x2 = base(B)
# x3 = base(C)
# x4 = base(alpha)
# x5 = base(beta)
# x6 = stride(C,n)
smstart
ptrue p0.d
cntd x7
mul x8,x7,x6
mov x9,#-24
decb x9, ALL, MUL #2
mov x10,#-32
decb x10, ALL, MUL #2
mov x11,#-40
decb x11, ALL, MUL #2
mov x16,#-72
decb x16, ALL, MUL #2
mov x17,x6
decb x17, ALL, MUL #1
mov x19,#32
incb x19, ALL, MUL #2
mov x20,#96
incb x20, ALL, MUL #4
mov x21,#16
incb x21, ALL, MUL #1
mov x22,#24
incb x22, ALL, MUL #1
lsr x23,x6,#3
and x24,x0,#3
lsr x0,x0,#2
zero {za0.d}
zero {za1.d}
dup z0.d,#0
dup z1.d,#0
dup z2.d,#0
dup z3.d,#0
dup z4.d,#0
dup z5.d,#0
cbz x0,.ukr7_done
ld1d {z6.d}, p0/z, [x2]
add x2,x2,x22
ld1d {z7.d}, p0/z, [x1]
ld1d {z16.d}, p0/z, [x2]
add x2,x2,x22
ld1d {z17.d}, p0/z, [x1, #1, MUL VL]
ld1d {z18.d}, p0/z, [x2]
add x2,x2,x22
ld1d {z19.d}, p0/z, [x1, #2, MUL VL]
ld1d {z20.d}, p0/z, [x2]
add x2,x2,x16
ld1d {z21.d}, p0/z, [x1, #3, MUL VL]
ld1rd {z22.d}, p0/z, [x2]
ld1rd {z23.d}, p0/z, [x2, #8]
ld1rd {z24.d}, p0/z, [x2, #16]
add x2,x2,x22
ld1rd {z25.d}, p0/z, [x2]
add x2,x2,x9
incb x1, ALL, MUL #4
add x2,x2,x19
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.d,p0/m,p0/m,z7.d,z6.d
fmopa za1.d,p0/m,p0/m,z17.d,z6.d
fmla z0.d,p0/m,z7.d,z22.d
fmla z1.d,p0/m,z7.d,z23.d
fmopa za0.d,p0/m,p0/m,z19.d,z16.d
fmopa za1.d,p0/m,p0/m,z21.d,z16.d
fmla z2.d,p0/m,z7.d,z24.d
fmla z3.d,p0/m,z17.d,z22.d
ld1rd {z26.d}, p0/z, [x2]
fmla z4.d,p0/m,z17.d,z23.d
fmla z5.d,p0/m,z17.d,z24.d
ld1rd {z27.d}, p0/z, [x2, #8]
add x2,x2,x21
ld1d {z28.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z28.d,z18.d
fmla z0.d,p0/m,z19.d,z25.d
fmla z1.d,p0/m,z19.d,z26.d
ld1rd {z29.d}, p0/z, [x2]
ld1rd {z30.d}, p0/z, [x2, #8]
fmla z2.d,p0/m,z19.d,z27.d
fmla z3.d,p0/m,z21.d,z25.d
ld1rd {z31.d}, p0/z, [x2, #16]
add x2,x2,x22
ld1d {z8.d}, p0/z, [x1, #1, MUL VL]
fmopa za1.d,p0/m,p0/m,z8.d,z18.d
fmla z4.d,p0/m,z21.d,z26.d
fmla z5.d,p0/m,z21.d,z27.d
ld1rd {z9.d}, p0/z, [x2]
ld1rd {z10.d}, p0/z, [x2, #8]
fmla z0.d,p0/m,z28.d,z29.d
fmla z1.d,p0/m,z28.d,z30.d
ld1rd {z11.d}, p0/z, [x2, #16]
add x2,x2,#24
ld1d {z12.d}, p0/z, [x1, #2, MUL VL]
fmopa za0.d,p0/m,p0/m,z12.d,z20.d
fmla z2.d,p0/m,z28.d,z31.d
fmla z3.d,p0/m,z8.d,z29.d
ld1d {z6.d}, p0/z, [x2]
add x2,x2,x22
ld1d {z13.d}, p0/z, [x1, #3, MUL VL]
fmopa za1.d,p0/m,p0/m,z13.d,z20.d
fmla z4.d,p0/m,z8.d,z30.d
fmla z5.d,p0/m,z8.d,z31.d
ld1d {z16.d}, p0/z, [x2]
add x2,x2,x22
ld1d {z7.d}, p0/z, [x1, #4, MUL VL]
fmla z0.d,p0/m,z12.d,z9.d
fmla z1.d,p0/m,z12.d,z10.d
ld1d {z18.d}, p0/z, [x2]
add x2,x2,x22
ld1d {z17.d}, p0/z, [x1, #5, MUL VL]
fmla z2.d,p0/m,z12.d,z11.d
fmla z3.d,p0/m,z13.d,z9.d
ld1d {z20.d}, p0/z, [x2]
add x2,x2,x16
ld1d {z19.d}, p0/z, [x1, #6, MUL VL]
fmla z4.d,p0/m,z13.d,z10.d
fmla z5.d,p0/m,z13.d,z11.d
ld1rd {z22.d}, p0/z, [x2]
ld1rd {z23.d}, p0/z, [x2, #8]
ld1rd {z24.d}, p0/z, [x2, #16]
add x2,x2,x22
ld1d {z21.d}, p0/z, [x1, #7, MUL VL]
ld1rd {z25.d}, p0/z, [x2]
incb x1, ALL, MUL #8
add x2,x2,#8
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.d,p0/m,p0/m,z7.d,z6.d
fmopa za1.d,p0/m,p0/m,z17.d,z6.d
fmla z0.d,p0/m,z7.d,z22.d
fmla z1.d,p0/m,z7.d,z23.d
fmla z2.d,p0/m,z7.d,z24.d
fmla z3.d,p0/m,z17.d,z22.d
fmopa za0.d,p0/m,p0/m,z19.d,z16.d
fmopa za1.d,p0/m,p0/m,z21.d,z16.d
ld1rd {z26.d}, p0/z, [x2]
fmla z4.d,p0/m,z17.d,z23.d
fmla z5.d,p0/m,z17.d,z24.d
ld1rd {z27.d}, p0/z, [x2, #8]
add x2,x2,x21
ld1d {z28.d}, p0/z, [x1]
fmla z0.d,p0/m,z19.d,z25.d
fmla z1.d,p0/m,z19.d,z26.d
fmopa za0.d,p0/m,p0/m,z28.d,z18.d
ld1rd {z29.d}, p0/z, [x2]
ld1rd {z30.d}, p0/z, [x2, #8]
fmla z2.d,p0/m,z19.d,z27.d
fmla z3.d,p0/m,z21.d,z25.d
ld1rd {z31.d}, p0/z, [x2, #16]
add x2,x2,x22
ld1d {z8.d}, p0/z, [x1, #1, MUL VL]
fmla z4.d,p0/m,z21.d,z26.d
fmla z5.d,p0/m,z21.d,z27.d
fmopa za1.d,p0/m,p0/m,z8.d,z18.d
ld1rd {z9.d}, p0/z, [x2]
ld1rd {z10.d}, p0/z, [x2, #8]
fmla z0.d,p0/m,z28.d,z29.d
fmla z1.d,p0/m,z28.d,z30.d
ld1rd {z11.d}, p0/z, [x2, #16]
add x2,x2,x11
ld1d {z12.d}, p0/z, [x1, #2, MUL VL]
fmla z2.d,p0/m,z28.d,z31.d
fmla z3.d,p0/m,z8.d,z29.d
fmopa za0.d,p0/m,p0/m,z12.d,z20.d
ld1d {z13.d}, p0/z, [x1, #3, MUL VL]
fmopa za1.d,p0/m,p0/m,z13.d,z20.d
add x2,x2,x20
fmla z4.d,p0/m,z8.d,z30.d
fmla z5.d,p0/m,z8.d,z31.d
incb x1, ALL, MUL #4
add x2,x2,x10
fmla z0.d,p0/m,z12.d,z9.d
fmla z1.d,p0/m,z12.d,z10.d
fmla z2.d,p0/m,z12.d,z11.d
fmla z3.d,p0/m,z13.d,z9.d
fmla z4.d,p0/m,z13.d,z10.d
fmla z5.d,p0/m,z13.d,z11.d
.ukr7_done:
cbz x24,.ukr7_taildone
.ukr7_tail:
add x24,x24,#-1
ld1d {z6.d}, p0/z, [x2]
incb x2, ALL, MUL #1
ld1d {z7.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z7.d,z6.d
ld1d {z17.d}, p0/z, [x1, #1, MUL VL]
fmopa za1.d,p0/m,p0/m,z17.d,z6.d
ld1rd {z22.d}, p0/z, [x2]
fmla z0.d,p0/m,z7.d,z22.d
fmla z3.d,p0/m,z17.d,z22.d
ld1rd {z23.d}, p0/z, [x2, #8]
fmla z1.d,p0/m,z7.d,z23.d
fmla z4.d,p0/m,z17.d,z23.d
ld1rd {z24.d}, p0/z, [x2, #16]
decb x2, ALL, MUL #1
fmla z2.d,p0/m,z7.d,z24.d
fmla z5.d,p0/m,z17.d,z24.d
incb x1, ALL, MUL #2
add x2,x2,#24
incb x2, ALL, MUL #1
cbnz x24,.ukr7_tail
.ukr7_taildone:
ldr d6, [x5]
fmov d7,xzr
fcmp d6,d7
b.ne .ukr0_try0
ldr d6, [x4]
mov x0,#4607182418800017408
fmov d7,x0
fcmp d6,d7
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr d6, [x5]
mov x0,#4607182418800017408
fmov d7,x0
fcmp d6,d7
b.ne .ukr0_try2
ldr d6, [x4]
mov x0,#4607182418800017408
fmov d7,x0
fcmp d6,d7
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr d6, [x4]
mov x0,#4607182418800017408
fmov d7,x0
fcmp d6,d7
b.ne .ukr0_try4
b .ukr0_case4
.ukr0_try4:
b .ukr0_case5
b .ukr0_cases_end
.ukr0_case0:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr1_slices:
add x1,x1,#-2
st1d {za0v.d[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1d {za1v.d[w12, 0]}, p0, [x0]
add x0,x0,x17
st1d {za0v.d[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1d {za1v.d[w12, 1]}, p0, [x0]
add x0,x0,x17
add x12,x12,#2
cbnz x1,.ukr1_slices
st1d {z0.d}, p0, [x0]
st1d {z1.d}, p0, [x0, x23, lsl #3]
add x0,x0,x6, LSL #1
st1d {z2.d}, p0, [x0]
sub x0,x0,x6, LSL #1
st1d {z3.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z4.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z5.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
ld1rd {z6.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
fmul z7.d,z0.d,z6.d
fmul z0.d,z1.d,z6.d
.ukr2_slices:
add x1,x1,#-2
mova z1.d,p0/m,za0v.d[w12,0]
mova z16.d,p0/m,za1v.d[w12,0]
fmul z17.d,z1.d,z6.d
fmul z18.d,z16.d,z6.d
st1d {z17.d}, p0, [x0]
mova z19.d,p0/m,za0v.d[w12,1]
mova z20.d,p0/m,za1v.d[w12,1]
fmul z21.d,z19.d,z6.d
fmul z22.d,z20.d,z6.d
st1d {z18.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z21.d}, p0, [x0]
st1d {z22.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
add x12,x12,#2
cbnz x1,.ukr2_slices
fmul z1.d,z2.d,z6.d
fmul z2.d,z3.d,z6.d
sub x0,x0,x8
add x0,x0,x8
fmul z3.d,z4.d,z6.d
fmul z4.d,z5.d,z6.d
st1d {z7.d}, p0, [x0]
st1d {z0.d}, p0, [x0, x23, lsl #3]
add x0,x0,x6, LSL #1
st1d {z1.d}, p0, [x0]
sub x0,x0,x6, LSL #1
st1d {z2.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z3.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z4.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-2
mova z6.d,p0/m,za0v.d[w12,0]
ld1d {z7.d}, p0/z, [x0]
mova z16.d,p0/m,za1v.d[w12,0]
fadd z7.d,z6.d,z7.d
ld1d {z17.d}, p0/z, [x0, #1, MUL VL]
mova z18.d,p0/m,za0v.d[w12,1]
fadd z17.d,z16.d,z17.d
add x0,x0,x6
st1d {z7.d}, p0, [x3]
mova z19.d,p0/m,za1v.d[w12,1]
st1d {z17.d}, p0, [x3, #1, MUL VL]
ld1d {z20.d}, p0/z, [x0]
add x3,x3,x6
fadd z20.d,z18.d,z20.d
ld1d {z21.d}, p0/z, [x0, #1, MUL VL]
fadd z21.d,z19.d,z21.d
st1d {z20.d}, p0, [x3]
add x0,x0,x6
st1d {z21.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr3_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1d {z6.d}, p0/z, [x0]
fadd z6.d,z0.d,z6.d
ld1d {z0.d}, p0/z, [x0, x23, lsl #3]
add x3,x3,x8
fadd z0.d,z1.d,z0.d
add x0,x0,x6, LSL #1
st1d {z6.d}, p0, [x3]
st1d {z0.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fadd z0.d,z2.d,z0.d
sub x0,x0,x6, LSL #1
st1d {z0.d}, p0, [x3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fadd z0.d,z3.d,z0.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z4.d,z0.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z5.d,z0.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
ld1rd {z6.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
.ukr4_slices:
add x1,x1,#-2
mova z7.d,p0/m,za0v.d[w12,0]
ld1d {z16.d}, p0/z, [x0]
mova z17.d,p0/m,za1v.d[w12,0]
fmla z16.d,p0/m,z7.d,z6.d
ld1d {z18.d}, p0/z, [x0, #1, MUL VL]
mova z19.d,p0/m,za0v.d[w12,1]
fmla z18.d,p0/m,z17.d,z6.d
add x0,x0,x6
st1d {z16.d}, p0, [x3]
mova z20.d,p0/m,za1v.d[w12,1]
st1d {z18.d}, p0, [x3, #1, MUL VL]
ld1d {z21.d}, p0/z, [x0]
add x3,x3,x6
fmla z21.d,p0/m,z19.d,z6.d
ld1d {z22.d}, p0/z, [x0, #1, MUL VL]
fmla z22.d,p0/m,z20.d,z6.d
st1d {z21.d}, p0, [x3]
add x0,x0,x6
st1d {z22.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr4_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1d {z7.d}, p0/z, [x0]
fmla z7.d,p0/m,z0.d,z6.d
ld1d {z0.d}, p0/z, [x0, x23, lsl #3]
add x3,x3,x8
fmla z0.d,p0/m,z1.d,z6.d
add x0,x0,x6, LSL #1
st1d {z7.d}, p0, [x3]
st1d {z0.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fmla z0.d,p0/m,z2.d,z6.d
sub x0,x0,x6, LSL #1
st1d {z0.d}, p0, [x3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmla z0.d,p0/m,z3.d,z6.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z4.d,z6.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z5.d,z6.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
ld1rd {z6.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
.ukr5_slices:
add x1,x1,#-2
mova z7.d,p0/m,za0v.d[w12,0]
ld1d {z16.d}, p0/z, [x0]
mova z17.d,p0/m,za1v.d[w12,0]
fmla z7.d,p0/m,z16.d,z6.d
ld1d {z18.d}, p0/z, [x0, #1, MUL VL]
fmla z17.d,p0/m,z18.d,z6.d
mova za0v.d[w12,0],p0/m,z7.d
add x0,x0,x6
st1d {z7.d}, p0, [x3]
mova za1v.d[w12,0],p0/m,z17.d
st1d {z17.d}, p0, [x3, #1, MUL VL]
mova z19.d,p0/m,za0v.d[w12,1]
ld1d {z20.d}, p0/z, [x0]
mova z21.d,p0/m,za1v.d[w12,1]
add x3,x3,x6
fmla z19.d,p0/m,z20.d,z6.d
ld1d {z22.d}, p0/z, [x0, #1, MUL VL]
fmla z21.d,p0/m,z22.d,z6.d
st1d {z19.d}, p0, [x3]
mova za0v.d[w12,1],p0/m,z19.d
add x0,x0,x6
st1d {z21.d}, p0, [x3, #1, MUL VL]
mova za1v.d[w12,1],p0/m,z21.d
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr5_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1d {z7.d}, p0/z, [x0]
fmla z0.d,p0/m,z7.d,z6.d
ld1d {z7.d}, p0/z, [x0, x23, lsl #3]
add x3,x3,x8
fmla z1.d,p0/m,z7.d,z6.d
add x0,x0,x6, LSL #1
st1d {z0.d}, p0, [x3]
st1d {z1.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fmla z2.d,p0/m,z0.d,z6.d
sub x0,x0,x6, LSL #1
st1d {z2.d}, p0, [x3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmla z3.d,p0/m,z0.d,z6.d
add x0,x0,x6
st1d {z3.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z4.d,p0/m,z0.d,z6.d
add x0,x0,x6
st1d {z4.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z5.d,p0/m,z0.d,z6.d
st1d {z5.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
ld1rd {z6.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
ld1rd {z7.d}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-2
ld1d {z16.d}, p0/z, [x0]
mova z17.d,p0/m,za0v.d[w12,0]
mova z18.d,p0/m,za1v.d[w12,0]
fmul z16.d,z16.d,z6.d
ld1d {z19.d}, p0/z, [x0, #1, MUL VL]
mova z20.d,p0/m,za0v.d[w12,1]
fmul z19.d,z19.d,z6.d
fmla z16.d,p0/m,z17.d,z7.d
add x0,x0,x6
ld1d {z21.d}, p0/z, [x0]
mova z22.d,p0/m,za1v.d[w12,1]
fmla z19.d,p0/m,z18.d,z7.d
fmul z21.d,z21.d,z6.d
ld1d {z23.d}, p0/z, [x0, #1, MUL VL]
st1d {z16.d}, p0, [x3]
add x0,x0,x6
fmul z23.d,z23.d,z6.d
fmla z21.d,p0/m,z20.d,z7.d
st1d {z19.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
fmla z23.d,p0/m,z22.d,z7.d
st1d {z21.d}, p0, [x3]
st1d {z23.d}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#2
cbnz x1,.ukr6_slices
sub x0,x0,x8
add x0,x0,x8
ld1d {z16.d}, p0/z, [x0]
sub x3,x3,x8
fmul z16.d,z16.d,z6.d
ld1d {z17.d}, p0/z, [x0, x23, lsl #3]
add x3,x3,x8
fmul z17.d,z17.d,z6.d
fmla z16.d,p0/m,z0.d,z7.d
add x0,x0,x6, LSL #1
ld1d {z0.d}, p0/z, [x0]
fmla z17.d,p0/m,z1.d,z7.d
fmul z0.d,z0.d,z6.d
st1d {z16.d}, p0, [x3]
st1d {z17.d}, p0, [x3, x23, lsl #3]
fmla z0.d,p0/m,z2.d,z7.d
mov x3,x0
st1d {z0.d}, p0, [x3]
sub x0,x0,x6, LSL #1
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmul z0.d,z0.d,z6.d
add x0,x0,x6
fmla z0.d,p0/m,z3.d,z7.d
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
st1d {z0.d}, p0, [x3, #1, MUL VL]
add x0,x0,x6
fmul z1.d,z1.d,z6.d
add x3,x3,x6
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
fmla z1.d,p0/m,z4.d,z7.d
st1d {z1.d}, p0, [x3, #1, MUL VL]
fmul z0.d,z0.d,z6.d
add x3,x3,x6
fmla z0.d,p0/m,z5.d,z7.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
.ukr0_cases_end:
smstop
ldr x19, [sp]
.cfi_restore x19
ldr x20, [sp, #8]
.cfi_restore x20
ldr x21, [sp, #16]
.cfi_restore x21
ldr x22, [sp, #24]
.cfi_restore x22
ldr x23, [sp, #32]
.cfi_restore x23
ldr x24, [sp, #40]
.cfi_restore x24
ldr x25, [sp, #48]
.cfi_restore x25
ldr d8, [sp, #56]
.cfi_restore d8
ldr d9, [sp, #64]
.cfi_restore d9
ldr d10, [sp, #72]
.cfi_restore d10
ldr d11, [sp, #80]
.cfi_restore d11
ldr d12, [sp, #88]
.cfi_restore d12
ldr d13, [sp, #96]
.cfi_restore d13
ldr d14, [sp, #104]
.cfi_restore d14
ldr d15, [sp, #112]
.cfi_restore d15
add sp,sp,#128
.cfi_adjust_cfa_offset -128
ret
.cfi_endproc
.size bli_dgemm_ukrgen_sme_sf_2vx1v_2vx3_asm, .-bli_dgemm_ukrgen_sme_sf_2vx1v_2vx3_asm
.section .note.GNU-stack,"",%progbits


### bli_dgemm_ukrgen_sme_sf_2vx2v_2vx2
.text
.global bli_dgemm_ukrgen_sme_sf_2vx2v_2vx2_asm
.type bli_dgemm_ukrgen_sme_sf_2vx2v_2vx2_asm, %function
bli_dgemm_ukrgen_sme_sf_2vx2v_2vx2_asm:
.cfi_startproc
add sp,sp,#-112
.cfi_adjust_cfa_offset 112
str x19, [sp]
.cfi_rel_offset x19, 0
str x20, [sp, #8]
.cfi_rel_offset x20, 8
str x21, [sp, #16]
.cfi_rel_offset x21, 16
str x22, [sp, #24]
.cfi_rel_offset x22, 24
str x23, [sp, #32]
.cfi_rel_offset x23, 32
str x24, [sp, #40]
.cfi_rel_offset x24, 40
str d8, [sp, #48]
.cfi_rel_offset d8, 48
str d9, [sp, #56]
.cfi_rel_offset d9, 56
str d10, [sp, #64]
.cfi_rel_offset d10, 64
str d11, [sp, #72]
.cfi_rel_offset d11, 72
str d12, [sp, #80]
.cfi_rel_offset d12, 80
str d13, [sp, #88]
.cfi_rel_offset d13, 88
str d14, [sp, #96]
.cfi_rel_offset d14, 96
str d15, [sp, #104]
.cfi_rel_offset d15, 104
# x0 = k
# x1 = base(A)
# x2 = base(B)
# x3 = base(C)
# x4 = base(alpha)
# x5 = base(beta)
# x6 = stride(C,n)
smstart
ptrue p0.d
cntd x7
mul x8,x7,x6
mov x9,#-16
decb x9, ALL, MUL #4
mov x10,#-32
decb x10, ALL, MUL #4
mov x11,x6
decb x11, ALL, MUL #1
sub x11,x11,x8
mov x16,x6
sub x16,x16,x8
mov x17,#16
incb x17, ALL, MUL #2
mov x19,#32
incb x19, ALL, MUL #4
mov x20,#64
incb x20, ALL, MUL #8
mov x21,#0
incb x21, ALL, MUL #1
sub x21,x21,x8
lsr x22,x6,#3
and x23,x0,#3
lsr x0,x0,#2
zero {za0.d}
zero {za1.d}
zero {za2.d}
zero {za3.d}
dup z0.d,#0
dup z1.d,#0
dup z2.d,#0
dup z3.d,#0
cbz x0,.ukr7_done
ld1d {z4.d}, p0/z, [x2]
ld1d {z5.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x17
ld1d {z6.d}, p0/z, [x1]
ld1d {z7.d}, p0/z, [x2]
ld1d {z16.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,#-16
ld1d {z17.d}, p0/z, [x1, #1, MUL VL]
ld1rd {z18.d}, p0/z, [x2]
ld1rd {z19.d}, p0/z, [x2, #8]
add x2,x2,x17
ld1d {z20.d}, p0/z, [x1, #2, MUL VL]
ld1rd {z21.d}, p0/z, [x2]
ld1rd {z22.d}, p0/z, [x2, #8]
ld1d {z23.d}, p0/z, [x1, #3, MUL VL]
add x2,x2,x9
incb x1, ALL, MUL #4
add x2,x2,x19
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.d,p0/m,p0/m,z6.d,z4.d
fmopa za1.d,p0/m,p0/m,z6.d,z5.d
fmla z0.d,p0/m,z6.d,z18.d
fmla z1.d,p0/m,z6.d,z19.d
fmopa za2.d,p0/m,p0/m,z17.d,z4.d
fmopa za3.d,p0/m,p0/m,z17.d,z5.d
fmla z2.d,p0/m,z17.d,z18.d
fmla z3.d,p0/m,z17.d,z19.d
ld1d {z24.d}, p0/z, [x2]
fmopa za0.d,p0/m,p0/m,z20.d,z7.d
fmopa za1.d,p0/m,p0/m,z20.d,z16.d
fmla z0.d,p0/m,z20.d,z21.d
fmla z1.d,p0/m,z20.d,z22.d
ld1d {z25.d}, p0/z, [x2, #1, MUL VL]
fmopa za2.d,p0/m,p0/m,z23.d,z7.d
fmopa za3.d,p0/m,p0/m,z23.d,z16.d
fmla z2.d,p0/m,z23.d,z21.d
fmla z3.d,p0/m,z23.d,z22.d
add x2,x2,x17
ld1d {z26.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z26.d,z24.d
fmopa za1.d,p0/m,p0/m,z26.d,z25.d
ld1d {z27.d}, p0/z, [x2]
ld1d {z28.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,#-16
ld1d {z29.d}, p0/z, [x1, #1, MUL VL]
fmopa za2.d,p0/m,p0/m,z29.d,z24.d
fmopa za3.d,p0/m,p0/m,z29.d,z25.d
ld1rd {z30.d}, p0/z, [x2]
fmla z0.d,p0/m,z26.d,z30.d
fmla z2.d,p0/m,z29.d,z30.d
ld1rd {z31.d}, p0/z, [x2, #8]
fmla z1.d,p0/m,z26.d,z31.d
fmla z3.d,p0/m,z29.d,z31.d
add x2,x2,x17
ld1d {z8.d}, p0/z, [x1, #2, MUL VL]
fmopa za0.d,p0/m,p0/m,z8.d,z27.d
fmopa za1.d,p0/m,p0/m,z8.d,z28.d
ld1rd {z9.d}, p0/z, [x2]
fmla z0.d,p0/m,z8.d,z9.d
ld1rd {z10.d}, p0/z, [x2, #8]
add x2,x2,#16
ld1d {z11.d}, p0/z, [x1, #3, MUL VL]
fmopa za2.d,p0/m,p0/m,z11.d,z27.d
fmopa za3.d,p0/m,p0/m,z11.d,z28.d
fmla z1.d,p0/m,z8.d,z10.d
fmla z2.d,p0/m,z11.d,z9.d
ld1d {z4.d}, p0/z, [x2]
fmla z3.d,p0/m,z11.d,z10.d
ld1d {z5.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x17
ld1d {z6.d}, p0/z, [x1, #4, MUL VL]
ld1d {z7.d}, p0/z, [x2]
ld1d {z16.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,#-16
ld1d {z17.d}, p0/z, [x1, #5, MUL VL]
ld1rd {z18.d}, p0/z, [x2]
ld1rd {z19.d}, p0/z, [x2, #8]
add x2,x2,x17
ld1d {z20.d}, p0/z, [x1, #6, MUL VL]
ld1d {z23.d}, p0/z, [x1, #7, MUL VL]
ld1rd {z21.d}, p0/z, [x2]
incb x1, ALL, MUL #8
ld1rd {z22.d}, p0/z, [x2, #8]
add x2,x2,#16
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.d,p0/m,p0/m,z6.d,z4.d
fmopa za1.d,p0/m,p0/m,z6.d,z5.d
fmla z0.d,p0/m,z6.d,z18.d
fmla z1.d,p0/m,z6.d,z19.d
fmopa za2.d,p0/m,p0/m,z17.d,z4.d
fmopa za3.d,p0/m,p0/m,z17.d,z5.d
fmla z2.d,p0/m,z17.d,z18.d
fmla z3.d,p0/m,z17.d,z19.d
ld1d {z24.d}, p0/z, [x2]
fmopa za0.d,p0/m,p0/m,z20.d,z7.d
fmopa za1.d,p0/m,p0/m,z20.d,z16.d
fmla z0.d,p0/m,z20.d,z21.d
fmla z1.d,p0/m,z20.d,z22.d
ld1d {z25.d}, p0/z, [x2, #1, MUL VL]
fmopa za2.d,p0/m,p0/m,z23.d,z7.d
fmopa za3.d,p0/m,p0/m,z23.d,z16.d
fmla z2.d,p0/m,z23.d,z21.d
fmla z3.d,p0/m,z23.d,z22.d
add x2,x2,x17
ld1d {z26.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z26.d,z24.d
fmopa za1.d,p0/m,p0/m,z26.d,z25.d
ld1d {z27.d}, p0/z, [x2]
ld1d {z28.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,#-16
ld1d {z29.d}, p0/z, [x1, #1, MUL VL]
fmopa za2.d,p0/m,p0/m,z29.d,z24.d
fmopa za3.d,p0/m,p0/m,z29.d,z25.d
ld1rd {z30.d}, p0/z, [x2]
fmla z0.d,p0/m,z26.d,z30.d
fmla z2.d,p0/m,z29.d,z30.d
ld1rd {z31.d}, p0/z, [x2, #8]
fmla z1.d,p0/m,z26.d,z31.d
fmla z3.d,p0/m,z29.d,z31.d
add x2,x2,x17
ld1d {z8.d}, p0/z, [x1, #2, MUL VL]
fmopa za0.d,p0/m,p0/m,z8.d,z27.d
fmopa za1.d,p0/m,p0/m,z8.d,z28.d
ld1rd {z9.d}, p0/z, [x2]
fmla z0.d,p0/m,z8.d,z9.d
ld1rd {z10.d}, p0/z, [x2, #8]
add x2,x2,x9
ld1d {z11.d}, p0/z, [x1, #3, MUL VL]
fmla z1.d,p0/m,z8.d,z10.d
fmopa za2.d,p0/m,p0/m,z11.d,z27.d
fmopa za3.d,p0/m,p0/m,z11.d,z28.d
add x2,x2,x20
fmla z2.d,p0/m,z11.d,z9.d
fmla z3.d,p0/m,z11.d,z10.d
incb x1, ALL, MUL #4
add x2,x2,x10
.ukr7_done:
cbz x23,.ukr7_taildone
.ukr7_tail:
add x23,x23,#-1
ld1d {z4.d}, p0/z, [x2]
ld1d {z5.d}, p0/z, [x2, #1, MUL VL]
incb x2, ALL, MUL #2
ld1d {z6.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z6.d,z4.d
fmopa za1.d,p0/m,p0/m,z6.d,z5.d
ld1d {z17.d}, p0/z, [x1, #1, MUL VL]
fmopa za2.d,p0/m,p0/m,z17.d,z4.d
fmopa za3.d,p0/m,p0/m,z17.d,z5.d
ld1rd {z18.d}, p0/z, [x2]
fmla z0.d,p0/m,z6.d,z18.d
fmla z2.d,p0/m,z17.d,z18.d
ld1rd {z19.d}, p0/z, [x2, #8]
fmla z1.d,p0/m,z6.d,z19.d
fmla z3.d,p0/m,z17.d,z19.d
decb x2, ALL, MUL #2
incb x1, ALL, MUL #2
add x2,x2,#16
incb x2, ALL, MUL #2
cbnz x23,.ukr7_tail
.ukr7_taildone:
ldr d4, [x5]
fmov d5,xzr
fcmp d4,d5
b.ne .ukr0_try0
ldr d4, [x4]
mov x0,#4607182418800017408
fmov d5,x0
fcmp d4,d5
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr d4, [x5]
mov x0,#4607182418800017408
fmov d5,x0
fcmp d4,d5
b.ne .ukr0_try2
ldr d4, [x4]
mov x0,#4607182418800017408
fmov d5,x0
fcmp d4,d5
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr d4, [x4]
mov x0,#4607182418800017408
fmov d5,x0
fcmp d4,d5
b.ne .ukr0_try4
b .ukr0_case4
.ukr0_try4:
b .ukr0_case5
b .ukr0_cases_end
.ukr0_case0:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr1_slices:
add x1,x1,#-2
st1d {za0v.d[w12, 0]}, p0, [x0]
add x0,x0,x8
st1d {za1v.d[w12, 0]}, p0, [x0]
add x0,x0,x21
st1d {za2v.d[w12, 0]}, p0, [x0]
add x0,x0,x8
st1d {za3v.d[w12, 0]}, p0, [x0]
add x0,x0,x11
st1d {za0v.d[w12, 1]}, p0, [x0]
add x0,x0,x8
st1d {za1v.d[w12, 1]}, p0, [x0]
add x0,x0,x21
st1d {za2v.d[w12, 1]}, p0, [x0]
add x0,x0,x8
st1d {za3v.d[w12, 1]}, p0, [x0]
add x0,x0,x11
add x12,x12,#2
cbnz x1,.ukr1_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1d {z0.d}, p0, [x0]
st1d {z1.d}, p0, [x0, x22, lsl #3]
st1d {z2.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z3.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
ld1rd {z4.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
fmul z5.d,z0.d,z4.d
fmul z0.d,z1.d,z4.d
.ukr2_slices:
add x1,x1,#-2
mova z1.d,p0/m,za0v.d[w12,0]
mova z6.d,p0/m,za1v.d[w12,0]
fmul z7.d,z1.d,z4.d
fmul z16.d,z6.d,z4.d
st1d {z7.d}, p0, [x0]
mova z17.d,p0/m,za2v.d[w12,0]
mova z18.d,p0/m,za3v.d[w12,0]
fmul z19.d,z17.d,z4.d
fmul z20.d,z18.d,z4.d
add x0,x0,x8
st1d {z16.d}, p0, [x0]
mova z21.d,p0/m,za0v.d[w12,1]
mova z22.d,p0/m,za1v.d[w12,1]
fmul z23.d,z21.d,z4.d
fmul z24.d,z22.d,z4.d
sub x0,x0,x8
st1d {z19.d}, p0, [x0, #1, MUL VL]
mova z25.d,p0/m,za2v.d[w12,1]
mova z26.d,p0/m,za3v.d[w12,1]
fmul z27.d,z25.d,z4.d
fmul z28.d,z26.d,z4.d
add x0,x0,x8
st1d {z20.d}, p0, [x0, #1, MUL VL]
add x0,x0,x16
st1d {z23.d}, p0, [x0]
add x0,x0,x8
st1d {z24.d}, p0, [x0]
sub x0,x0,x8
st1d {z27.d}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1d {z28.d}, p0, [x0, #1, MUL VL]
add x0,x0,x16
add x12,x12,#2
cbnz x1,.ukr2_slices
fmul z1.d,z2.d,z4.d
fmul z2.d,z3.d,z4.d
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1d {z5.d}, p0, [x0]
st1d {z0.d}, p0, [x0, x22, lsl #3]
st1d {z1.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z2.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-2
mova z4.d,p0/m,za0v.d[w12,0]
ld1d {z5.d}, p0/z, [x0]
mova z6.d,p0/m,za1v.d[w12,0]
fadd z5.d,z4.d,z5.d
add x0,x0,x8
mova z7.d,p0/m,za2v.d[w12,0]
st1d {z5.d}, p0, [x3]
mova z16.d,p0/m,za3v.d[w12,0]
mova z17.d,p0/m,za0v.d[w12,1]
ld1d {z18.d}, p0/z, [x0]
add x3,x3,x8
mova z19.d,p0/m,za1v.d[w12,1]
mova z20.d,p0/m,za2v.d[w12,1]
fadd z18.d,z6.d,z18.d
sub x0,x0,x8
mova z21.d,p0/m,za3v.d[w12,1]
st1d {z18.d}, p0, [x3]
ld1d {z22.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fadd z22.d,z7.d,z22.d
add x0,x0,x8
st1d {z22.d}, p0, [x3, #1, MUL VL]
ld1d {z23.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z23.d,z16.d,z23.d
add x0,x0,x16
st1d {z23.d}, p0, [x3, #1, MUL VL]
ld1d {z24.d}, p0/z, [x0]
add x3,x3,x16
fadd z24.d,z17.d,z24.d
add x0,x0,x8
st1d {z24.d}, p0, [x3]
ld1d {z25.d}, p0/z, [x0]
add x3,x3,x8
fadd z25.d,z19.d,z25.d
sub x0,x0,x8
st1d {z25.d}, p0, [x3]
ld1d {z26.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fadd z26.d,z20.d,z26.d
add x0,x0,x8
st1d {z26.d}, p0, [x3, #1, MUL VL]
ld1d {z27.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z27.d,z21.d,z27.d
add x0,x0,x16
st1d {z27.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr3_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1d {z4.d}, p0/z, [x0]
mov x3,x0
fadd z4.d,z0.d,z4.d
ld1d {z0.d}, p0/z, [x0, x22, lsl #3]
fadd z0.d,z1.d,z0.d
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z4.d}, p0, [x3]
fadd z1.d,z2.d,z1.d
st1d {z0.d}, p0, [x3, x22, lsl #3]
st1d {z1.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z3.d,z0.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
ld1rd {z4.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
.ukr4_slices:
add x1,x1,#-2
mova z5.d,p0/m,za0v.d[w12,0]
ld1d {z6.d}, p0/z, [x0]
mova z7.d,p0/m,za1v.d[w12,0]
fmla z6.d,p0/m,z5.d,z4.d
add x0,x0,x8
mova z16.d,p0/m,za2v.d[w12,0]
st1d {z6.d}, p0, [x3]
mova z17.d,p0/m,za3v.d[w12,0]
mova z18.d,p0/m,za0v.d[w12,1]
ld1d {z19.d}, p0/z, [x0]
add x3,x3,x8
mova z20.d,p0/m,za1v.d[w12,1]
mova z21.d,p0/m,za2v.d[w12,1]
fmla z19.d,p0/m,z7.d,z4.d
sub x0,x0,x8
mova z22.d,p0/m,za3v.d[w12,1]
st1d {z19.d}, p0, [x3]
ld1d {z23.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fmla z23.d,p0/m,z16.d,z4.d
add x0,x0,x8
st1d {z23.d}, p0, [x3, #1, MUL VL]
ld1d {z24.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z24.d,p0/m,z17.d,z4.d
add x0,x0,x16
st1d {z24.d}, p0, [x3, #1, MUL VL]
ld1d {z25.d}, p0/z, [x0]
add x3,x3,x16
fmla z25.d,p0/m,z18.d,z4.d
add x0,x0,x8
st1d {z25.d}, p0, [x3]
ld1d {z26.d}, p0/z, [x0]
add x3,x3,x8
fmla z26.d,p0/m,z20.d,z4.d
sub x0,x0,x8
st1d {z26.d}, p0, [x3]
ld1d {z27.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fmla z27.d,p0/m,z21.d,z4.d
add x0,x0,x8
st1d {z27.d}, p0, [x3, #1, MUL VL]
ld1d {z28.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z28.d,p0/m,z22.d,z4.d
add x0,x0,x16
st1d {z28.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr4_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1d {z5.d}, p0/z, [x0]
mov x3,x0
fmla z5.d,p0/m,z0.d,z4.d
ld1d {z0.d}, p0/z, [x0, x22, lsl #3]
fmla z0.d,p0/m,z1.d,z4.d
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z5.d}, p0, [x3]
fmla z1.d,p0/m,z2.d,z4.d
st1d {z0.d}, p0, [x3, x22, lsl #3]
st1d {z1.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z3.d,z4.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
ld1rd {z4.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
.ukr5_slices:
add x1,x1,#-2
mova z5.d,p0/m,za0v.d[w12,0]
ld1d {z6.d}, p0/z, [x0]
mova z7.d,p0/m,za1v.d[w12,0]
fmla z5.d,p0/m,z6.d,z4.d
add x0,x0,x8
mova z16.d,p0/m,za2v.d[w12,0]
st1d {z5.d}, p0, [x3]
mova z17.d,p0/m,za3v.d[w12,0]
mova za0v.d[w12,0],p0/m,z5.d
ld1d {z18.d}, p0/z, [x0]
add x3,x3,x8
mova z19.d,p0/m,za0v.d[w12,1]
fmla z7.d,p0/m,z18.d,z4.d
sub x0,x0,x8
st1d {z7.d}, p0, [x3]
mova za1v.d[w12,0],p0/m,z7.d
ld1d {z20.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
mova z21.d,p0/m,za1v.d[w12,1]
fmla z16.d,p0/m,z20.d,z4.d
add x0,x0,x8
st1d {z16.d}, p0, [x3, #1, MUL VL]
mova za2v.d[w12,0],p0/m,z16.d
ld1d {z22.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
mova z23.d,p0/m,za2v.d[w12,1]
fmla z17.d,p0/m,z22.d,z4.d
add x0,x0,x16
st1d {z17.d}, p0, [x3, #1, MUL VL]
mova za3v.d[w12,0],p0/m,z17.d
ld1d {z24.d}, p0/z, [x0]
add x3,x3,x16
mova z25.d,p0/m,za3v.d[w12,1]
fmla z19.d,p0/m,z24.d,z4.d
add x0,x0,x8
ld1d {z26.d}, p0/z, [x0]
mova za0v.d[w12,1],p0/m,z19.d
fmla z21.d,p0/m,z26.d,z4.d
st1d {z19.d}, p0, [x3]
sub x0,x0,x8
add x3,x3,x8
ld1d {z27.d}, p0/z, [x0, #1, MUL VL]
mova za1v.d[w12,1],p0/m,z21.d
fmla z23.d,p0/m,z27.d,z4.d
st1d {z21.d}, p0, [x3]
add x0,x0,x8
sub x3,x3,x8
ld1d {z28.d}, p0/z, [x0, #1, MUL VL]
mova za2v.d[w12,1],p0/m,z23.d
fmla z25.d,p0/m,z28.d,z4.d
st1d {z23.d}, p0, [x3, #1, MUL VL]
add x0,x0,x16
add x3,x3,x8
mova za3v.d[w12,1],p0/m,z25.d
st1d {z25.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr5_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1d {z5.d}, p0/z, [x0]
mov x3,x0
fmla z0.d,p0/m,z5.d,z4.d
ld1d {z5.d}, p0/z, [x0, x22, lsl #3]
fmla z1.d,p0/m,z5.d,z4.d
ld1d {z5.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z0.d}, p0, [x3]
fmla z2.d,p0/m,z5.d,z4.d
st1d {z1.d}, p0, [x3, x22, lsl #3]
st1d {z2.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z3.d,p0/m,z0.d,z4.d
st1d {z3.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
ld1rd {z4.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
ld1rd {z5.d}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-2
ld1d {z6.d}, p0/z, [x0]
mova z7.d,p0/m,za0v.d[w12,0]
mova z16.d,p0/m,za1v.d[w12,0]
fmul z6.d,z6.d,z4.d
add x0,x0,x8
mova z17.d,p0/m,za2v.d[w12,0]
fmla z6.d,p0/m,z7.d,z5.d
ld1d {z18.d}, p0/z, [x0]
mova z19.d,p0/m,za3v.d[w12,0]
st1d {z6.d}, p0, [x3]
sub x0,x0,x8
mova z20.d,p0/m,za0v.d[w12,1]
mova z21.d,p0/m,za1v.d[w12,1]
fmul z18.d,z18.d,z4.d
add x3,x3,x8
ld1d {z22.d}, p0/z, [x0, #1, MUL VL]
mova z23.d,p0/m,za2v.d[w12,1]
add x0,x0,x8
mova z24.d,p0/m,za3v.d[w12,1]
fmla z18.d,p0/m,z16.d,z5.d
st1d {z18.d}, p0, [x3]
fmul z22.d,z22.d,z4.d
sub x3,x3,x8
ld1d {z25.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x16
fmla z22.d,p0/m,z17.d,z5.d
fmul z25.d,z25.d,z4.d
st1d {z22.d}, p0, [x3, #1, MUL VL]
fmla z25.d,p0/m,z19.d,z5.d
add x3,x3,x8
ld1d {z26.d}, p0/z, [x0]
st1d {z25.d}, p0, [x3, #1, MUL VL]
add x0,x0,x8
fmul z26.d,z26.d,z4.d
add x3,x3,x16
ld1d {z27.d}, p0/z, [x0]
fmla z26.d,p0/m,z20.d,z5.d
st1d {z26.d}, p0, [x3]
sub x0,x0,x8
fmul z27.d,z27.d,z4.d
add x3,x3,x8
ld1d {z28.d}, p0/z, [x0, #1, MUL VL]
fmla z27.d,p0/m,z21.d,z5.d
st1d {z27.d}, p0, [x3]
add x0,x0,x8
fmul z28.d,z28.d,z4.d
sub x3,x3,x8
ld1d {z29.d}, p0/z, [x0, #1, MUL VL]
fmla z28.d,p0/m,z23.d,z5.d
st1d {z28.d}, p0, [x3, #1, MUL VL]
add x0,x0,x16
fmul z29.d,z29.d,z4.d
add x3,x3,x8
fmla z29.d,p0/m,z24.d,z5.d
st1d {z29.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr6_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1d {z6.d}, p0/z, [x0]
mov x3,x0
fmul z6.d,z6.d,z4.d
ld1d {z7.d}, p0/z, [x0, x22, lsl #3]
fmul z7.d,z7.d,z4.d
fmla z6.d,p0/m,z0.d,z5.d
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z6.d}, p0, [x3]
fmul z0.d,z0.d,z4.d
fmla z7.d,p0/m,z1.d,z5.d
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
fmla z0.d,p0/m,z2.d,z5.d
fmul z1.d,z1.d,z4.d
st1d {z7.d}, p0, [x3, x22, lsl #3]
st1d {z0.d}, p0, [x3, #1, MUL VL]
fmla z1.d,p0/m,z3.d,z5.d
add x3,x3,x6
st1d {z1.d}, p0, [x3, #1, MUL VL]
.ukr0_cases_end:
smstop
ldr x19, [sp]
.cfi_restore x19
ldr x20, [sp, #8]
.cfi_restore x20
ldr x21, [sp, #16]
.cfi_restore x21
ldr x22, [sp, #24]
.cfi_restore x22
ldr x23, [sp, #32]
.cfi_restore x23
ldr x24, [sp, #40]
.cfi_restore x24
ldr d8, [sp, #48]
.cfi_restore d8
ldr d9, [sp, #56]
.cfi_restore d9
ldr d10, [sp, #64]
.cfi_restore d10
ldr d11, [sp, #72]
.cfi_restore d11
ldr d12, [sp, #80]
.cfi_restore d12
ldr d13, [sp, #88]
.cfi_restore d13
ldr d14, [sp, #96]
.cfi_restore d14
ldr d15, [sp, #104]
.cfi_restore d15
add sp,sp,#112
.cfi_adjust_cfa_offset -112
ret
.cfi_endproc
.size bli_dgemm_ukrgen_sme_sf_2vx2v_2vx2_asm, .-bli_dgemm_ukrgen_sme_sf_2vx2v_2vx2_asm
.section .note.GNU-stack,"",%progbits


### bli_dgemm_ukrgen_sme_sf_2vx2v_2vx4
.text
.global bli_dgemm_ukrgen_sme_sf_2vx2v_2vx4_asm
.type bli_dgemm_ukrgen_sme_sf_2vx2v_2vx4_asm, %function
bli_dgemm_ukrgen_sme_sf_2vx2v_2vx4_asm:
.cfi_startproc
add sp,sp,#-112
.cfi_adjust_cfa_offset 112
str x19, [sp]
.cfi_rel_offset x19, 0
str x20, [sp, #8]
.cfi_rel_offset x20, 8
str x21, [sp, #16]
.cfi_rel_offset x21, 16
str x22, [sp, #24]
.cfi_rel_offset x22, 24
str x23, [sp, #32]
.cfi_rel_offset x23, 32
str x24, [sp, #40]
.cfi_rel_offset x24, 40
str d8, [sp, #48]
.cfi_rel_offset d8, 48
str d9, [sp, #56]
.cfi_rel_offset d9, 56
str d10, [sp, #64]
.cfi_rel_offset d10, 64
str d11, [sp, #72]
.cfi_rel_offset d11, 72
str d12, [sp, #80]
.cfi_rel_offset d12, 80
str d13, [sp, #88]
.cfi_rel_offset d13, 88
str d14, [sp, #96]
.cfi_rel_offset d14, 96
str d15, [sp, #104]
.cfi_rel_offset d15, 104
# x0 = k
# x1 = base(A)
# x2 = base(B)
# x3 = base(C)
# x4 = base(alpha)
# x5 = base(beta)
# x6 = stride(C,n)
smstart
ptrue p0.d
cntd x7
mul x8,x7,x6
mov x9,#-64
decb x9, ALL, MUL #2
mov x10,#-96
decb x10, ALL, MUL #8
mov x11,x6
decb x11, ALL, MUL #1
sub x11,x11,x8
mov x16,x6
sub x16,x16,x8
mov x17,#32
incb x17, ALL, MUL #2
mov x19,#64
incb x19, ALL, MUL #4
mov x20,#128
incb x20, ALL, MUL #8
mov x21,#0
incb x21, ALL, MUL #1
sub x21,x21,x8
lsr x22,x6,#3
and x23,x0,#3
lsr x0,x0,#2
zero {za0.d}
zero {za1.d}
zero {za2.d}
zero {za3.d}
dup z0.d,#0
dup z1.d,#0
dup z2.d,#0
dup z3.d,#0
dup z4.d,#0
dup z5.d,#0
dup z6.d,#0
dup z7.d,#0
cbz x0,.ukr7_done
ld1d {z16.d}, p0/z, [x2]
ld1d {z17.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x17
ld1d {z18.d}, p0/z, [x1]
ld1d {z19.d}, p0/z, [x2]
ld1d {z20.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,#-32
ld1d {z21.d}, p0/z, [x1, #1, MUL VL]
ld1d {z22.d}, p0/z, [x1, #2, MUL VL]
ld1d {z23.d}, p0/z, [x1, #3, MUL VL]
ld1rd {z24.d}, p0/z, [x2]
ld1rd {z25.d}, p0/z, [x2, #8]
ld1rd {z26.d}, p0/z, [x2, #16]
ld1rd {z27.d}, p0/z, [x2, #24]
decb x2, ALL, MUL #2
incb x1, ALL, MUL #4
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.d,p0/m,p0/m,z18.d,z16.d
fmopa za2.d,p0/m,p0/m,z21.d,z16.d
fmla z0.d,p0/m,z18.d,z24.d
fmla z1.d,p0/m,z18.d,z25.d
fmla z2.d,p0/m,z18.d,z26.d
fmla z4.d,p0/m,z21.d,z24.d
fmopa za1.d,p0/m,p0/m,z18.d,z17.d
fmopa za3.d,p0/m,p0/m,z21.d,z17.d
add x2,x2,x19
ld1d {z28.d}, p0/z, [x1]
fmla z5.d,p0/m,z21.d,z25.d
fmla z6.d,p0/m,z21.d,z26.d
fmopa za1.d,p0/m,p0/m,z22.d,z20.d
fmopa za3.d,p0/m,p0/m,z23.d,z20.d
ld1d {z29.d}, p0/z, [x2]
fmla z3.d,p0/m,z18.d,z27.d
fmla z7.d,p0/m,z21.d,z27.d
fmopa za0.d,p0/m,p0/m,z22.d,z19.d
fmopa za2.d,p0/m,p0/m,z23.d,z19.d
ld1d {z30.d}, p0/z, [x2, #1, MUL VL]
fmopa za1.d,p0/m,p0/m,z28.d,z30.d
fmopa za0.d,p0/m,p0/m,z28.d,z29.d
add x2,x2,x17
ld1d {z31.d}, p0/z, [x1, #1, MUL VL]
ld1d {z8.d}, p0/z, [x2]
fmopa za3.d,p0/m,p0/m,z31.d,z30.d
fmopa za2.d,p0/m,p0/m,z31.d,z29.d
ld1d {z16.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x9
ld1d {z9.d}, p0/z, [x1, #2, MUL VL]
fmopa za1.d,p0/m,p0/m,z9.d,z16.d
fmopa za0.d,p0/m,p0/m,z9.d,z8.d
ld1rd {z10.d}, p0/z, [x2]
fmla z0.d,p0/m,z22.d,z10.d
fmla z4.d,p0/m,z23.d,z10.d
ld1rd {z11.d}, p0/z, [x2, #8]
fmla z1.d,p0/m,z22.d,z11.d
fmla z5.d,p0/m,z23.d,z11.d
ld1rd {z12.d}, p0/z, [x2, #16]
ld1rd {z13.d}, p0/z, [x2, #24]
fmla z2.d,p0/m,z22.d,z12.d
fmla z6.d,p0/m,z23.d,z12.d
add x2,x2,x17
ld1d {z14.d}, p0/z, [x1, #3, MUL VL]
fmopa za3.d,p0/m,p0/m,z14.d,z16.d
fmopa za2.d,p0/m,p0/m,z14.d,z8.d
ld1rd {z15.d}, p0/z, [x2]
fmla z3.d,p0/m,z22.d,z13.d
fmla z7.d,p0/m,z23.d,z13.d
ld1rd {z24.d}, p0/z, [x2, #8]
ld1rd {z25.d}, p0/z, [x2, #16]
fmla z0.d,p0/m,z28.d,z15.d
fmla z4.d,p0/m,z31.d,z15.d
ld1rd {z26.d}, p0/z, [x2, #24]
add x2,x2,x17
ld1d {z18.d}, p0/z, [x1, #4, MUL VL]
fmla z1.d,p0/m,z28.d,z24.d
fmla z2.d,p0/m,z28.d,z25.d
ld1rd {z27.d}, p0/z, [x2]
ld1rd {z10.d}, p0/z, [x2, #8]
fmla z3.d,p0/m,z28.d,z26.d
fmla z5.d,p0/m,z31.d,z24.d
ld1rd {z11.d}, p0/z, [x2, #16]
ld1rd {z12.d}, p0/z, [x2, #24]
fmla z6.d,p0/m,z31.d,z25.d
fmla z7.d,p0/m,z31.d,z26.d
add x2,x2,#32
ld1d {z21.d}, p0/z, [x1, #5, MUL VL]
ld1d {z16.d}, p0/z, [x2]
fmla z0.d,p0/m,z9.d,z27.d
fmla z4.d,p0/m,z14.d,z27.d
ld1d {z17.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x17
ld1d {z22.d}, p0/z, [x1, #6, MUL VL]
fmla z1.d,p0/m,z9.d,z10.d
fmla z2.d,p0/m,z9.d,z11.d
ld1d {z19.d}, p0/z, [x2]
ld1d {z20.d}, p0/z, [x2, #1, MUL VL]
fmla z3.d,p0/m,z9.d,z12.d
fmla z5.d,p0/m,z14.d,z10.d
add x2,x2,#-32
ld1d {z23.d}, p0/z, [x1, #7, MUL VL]
ld1rd {z24.d}, p0/z, [x2]
incb x1, ALL, MUL #8
fmla z6.d,p0/m,z14.d,z11.d
fmla z7.d,p0/m,z14.d,z12.d
ld1rd {z25.d}, p0/z, [x2, #8]
ld1rd {z26.d}, p0/z, [x2, #16]
ld1rd {z27.d}, p0/z, [x2, #24]
decb x2, ALL, MUL #2
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.d,p0/m,p0/m,z18.d,z16.d
fmopa za2.d,p0/m,p0/m,z21.d,z16.d
fmla z0.d,p0/m,z18.d,z24.d
fmla z1.d,p0/m,z18.d,z25.d
fmla z2.d,p0/m,z18.d,z26.d
fmla z4.d,p0/m,z21.d,z24.d
fmopa za1.d,p0/m,p0/m,z18.d,z17.d
fmopa za3.d,p0/m,p0/m,z21.d,z17.d
add x2,x2,x19
ld1d {z28.d}, p0/z, [x1]
fmla z5.d,p0/m,z21.d,z25.d
fmla z6.d,p0/m,z21.d,z26.d
fmopa za0.d,p0/m,p0/m,z22.d,z19.d
fmopa za1.d,p0/m,p0/m,z22.d,z20.d
ld1d {z29.d}, p0/z, [x2]
fmla z3.d,p0/m,z18.d,z27.d
fmla z7.d,p0/m,z21.d,z27.d
fmopa za2.d,p0/m,p0/m,z23.d,z19.d
fmopa za3.d,p0/m,p0/m,z23.d,z20.d
ld1d {z30.d}, p0/z, [x2, #1, MUL VL]
fmopa za0.d,p0/m,p0/m,z28.d,z29.d
fmopa za1.d,p0/m,p0/m,z28.d,z30.d
add x2,x2,x17
ld1d {z31.d}, p0/z, [x1, #1, MUL VL]
ld1d {z8.d}, p0/z, [x2]
fmopa za2.d,p0/m,p0/m,z31.d,z29.d
fmopa za3.d,p0/m,p0/m,z31.d,z30.d
ld1d {z16.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x9
ld1d {z9.d}, p0/z, [x1, #2, MUL VL]
fmopa za0.d,p0/m,p0/m,z9.d,z8.d
fmopa za1.d,p0/m,p0/m,z9.d,z16.d
ld1rd {z10.d}, p0/z, [x2]
fmla z0.d,p0/m,z22.d,z10.d
fmla z4.d,p0/m,z23.d,z10.d
ld1rd {z11.d}, p0/z, [x2, #8]
fmla z1.d,p0/m,z22.d,z11.d
fmla z5.d,p0/m,z23.d,z11.d
ld1rd {z12.d}, p0/z, [x2, #16]
ld1rd {z13.d}, p0/z, [x2, #24]
fmla z2.d,p0/m,z22.d,z12.d
fmla z6.d,p0/m,z23.d,z12.d
add x2,x2,x17
ld1d {z14.d}, p0/z, [x1, #3, MUL VL]
fmopa za2.d,p0/m,p0/m,z14.d,z8.d
fmopa za3.d,p0/m,p0/m,z14.d,z16.d
ld1rd {z15.d}, p0/z, [x2]
incb x1, ALL, MUL #4
fmla z3.d,p0/m,z22.d,z13.d
fmla z7.d,p0/m,z23.d,z13.d
ld1rd {z24.d}, p0/z, [x2, #8]
ld1rd {z25.d}, p0/z, [x2, #16]
fmla z0.d,p0/m,z28.d,z15.d
fmla z1.d,p0/m,z28.d,z24.d
ld1rd {z26.d}, p0/z, [x2, #24]
add x2,x2,x17
fmla z2.d,p0/m,z28.d,z25.d
fmla z3.d,p0/m,z28.d,z26.d
ld1rd {z27.d}, p0/z, [x2]
fmla z4.d,p0/m,z31.d,z15.d
fmla z5.d,p0/m,z31.d,z24.d
ld1rd {z10.d}, p0/z, [x2, #8]
ld1rd {z11.d}, p0/z, [x2, #16]
fmla z6.d,p0/m,z31.d,z25.d
fmla z7.d,p0/m,z31.d,z26.d
ld1rd {z12.d}, p0/z, [x2, #24]
add x2,x2,x10
fmla z0.d,p0/m,z9.d,z27.d
fmla z1.d,p0/m,z9.d,z10.d
add x2,x2,x20
fmla z2.d,p0/m,z9.d,z11.d
fmla z3.d,p0/m,z9.d,z12.d
fmla z4.d,p0/m,z14.d,z27.d
fmla z5.d,p0/m,z14.d,z10.d
fmla z6.d,p0/m,z14.d,z11.d
fmla z7.d,p0/m,z14.d,z12.d
.ukr7_done:
cbz x23,.ukr7_taildone
.ukr7_tail:
add x23,x23,#-1
ld1d {z16.d}, p0/z, [x2]
ld1d {z17.d}, p0/z, [x2, #1, MUL VL]
incb x2, ALL, MUL #2
ld1d {z18.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z18.d,z16.d
fmopa za1.d,p0/m,p0/m,z18.d,z17.d
ld1d {z21.d}, p0/z, [x1, #1, MUL VL]
fmopa za2.d,p0/m,p0/m,z21.d,z16.d
fmopa za3.d,p0/m,p0/m,z21.d,z17.d
ld1rd {z24.d}, p0/z, [x2]
fmla z0.d,p0/m,z18.d,z24.d
fmla z4.d,p0/m,z21.d,z24.d
ld1rd {z25.d}, p0/z, [x2, #8]
fmla z1.d,p0/m,z18.d,z25.d
fmla z5.d,p0/m,z21.d,z25.d
ld1rd {z26.d}, p0/z, [x2, #16]
ld1rd {z27.d}, p0/z, [x2, #24]
fmla z2.d,p0/m,z18.d,z26.d
fmla z6.d,p0/m,z21.d,z26.d
decb x2, ALL, MUL #2
fmla z3.d,p0/m,z18.d,z27.d
fmla z7.d,p0/m,z21.d,z27.d
incb x1, ALL, MUL #2
add x2,x2,#32
incb x2, ALL, MUL #2
cbnz x23,.ukr7_tail
.ukr7_taildone:
ldr d16, [x5]
fmov d17,xzr
fcmp d16,d17
b.ne .ukr0_try0
ldr d16, [x4]
mov x0,#4607182418800017408
fmov d17,x0
fcmp d16,d17
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr d16, [x5]
mov x0,#4607182418800017408
fmov d17,x0
fcmp d16,d17
b.ne .ukr0_try2
ldr d16, [x4]
mov x0,#4607182418800017408
fmov d17,x0
fcmp d16,d17
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr d16, [x4]
mov x0,#4607182418800017408
fmov d17,x0
fcmp d16,d17
b.ne .ukr0_try4
b .ukr0_case4
.ukr0_try4:
b .ukr0_case5
b .ukr0_cases_end
.ukr0_case0:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr1_slices:
add x1,x1,#-2
st1d {za0v.d[w12, 0]}, p0, [x0]
add x0,x0,x8
st1d {za1v.d[w12, 0]}, p0, [x0]
add x0,x0,x21
st1d {za2v.d[w12, 0]}, p0, [x0]
add x0,x0,x8
st1d {za3v.d[w12, 0]}, p0, [x0]
add x0,x0,x11
st1d {za0v.d[w12, 1]}, p0, [x0]
add x0,x0,x8
st1d {za1v.d[w12, 1]}, p0, [x0]
add x0,x0,x21
st1d {za2v.d[w12, 1]}, p0, [x0]
add x0,x0,x8
st1d {za3v.d[w12, 1]}, p0, [x0]
add x0,x0,x11
add x12,x12,#2
cbnz x1,.ukr1_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1d {z0.d}, p0, [x0]
st1d {z1.d}, p0, [x0, x22, lsl #3]
add x0,x0,x6, LSL #1
st1d {z2.d}, p0, [x0]
st1d {z3.d}, p0, [x0, x22, lsl #3]
sub x0,x0,x6, LSL #1
st1d {z4.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z5.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z6.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z7.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
ld1rd {z16.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
fmul z17.d,z0.d,z16.d
fmul z0.d,z1.d,z16.d
.ukr2_slices:
add x1,x1,#-2
mova z1.d,p0/m,za0v.d[w12,0]
mova z18.d,p0/m,za1v.d[w12,0]
fmul z19.d,z1.d,z16.d
fmul z20.d,z18.d,z16.d
st1d {z19.d}, p0, [x0]
mova z21.d,p0/m,za2v.d[w12,0]
mova z22.d,p0/m,za3v.d[w12,0]
fmul z23.d,z21.d,z16.d
fmul z24.d,z22.d,z16.d
add x0,x0,x8
st1d {z20.d}, p0, [x0]
mova z25.d,p0/m,za0v.d[w12,1]
mova z26.d,p0/m,za1v.d[w12,1]
fmul z27.d,z25.d,z16.d
fmul z28.d,z26.d,z16.d
sub x0,x0,x8
st1d {z23.d}, p0, [x0, #1, MUL VL]
mova z29.d,p0/m,za2v.d[w12,1]
mova z30.d,p0/m,za3v.d[w12,1]
fmul z31.d,z29.d,z16.d
fmul z8.d,z30.d,z16.d
add x0,x0,x8
st1d {z24.d}, p0, [x0, #1, MUL VL]
add x0,x0,x16
st1d {z27.d}, p0, [x0]
add x0,x0,x8
st1d {z28.d}, p0, [x0]
sub x0,x0,x8
st1d {z31.d}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1d {z8.d}, p0, [x0, #1, MUL VL]
add x0,x0,x16
add x12,x12,#2
cbnz x1,.ukr2_slices
fmul z1.d,z2.d,z16.d
fmul z2.d,z3.d,z16.d
sub x0,x0,x8
add x0,x0,x8, LSL #1
fmul z3.d,z4.d,z16.d
fmul z4.d,z5.d,z16.d
st1d {z17.d}, p0, [x0]
fmul z5.d,z6.d,z16.d
fmul z6.d,z7.d,z16.d
st1d {z0.d}, p0, [x0, x22, lsl #3]
add x0,x0,x6, LSL #1
st1d {z1.d}, p0, [x0]
st1d {z2.d}, p0, [x0, x22, lsl #3]
sub x0,x0,x6, LSL #1
st1d {z3.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z4.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z5.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z6.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-2
mova z16.d,p0/m,za0v.d[w12,0]
ld1d {z17.d}, p0/z, [x0]
mova z18.d,p0/m,za1v.d[w12,0]
fadd z17.d,z16.d,z17.d
add x0,x0,x8
mova z19.d,p0/m,za2v.d[w12,0]
st1d {z17.d}, p0, [x3]
mova z20.d,p0/m,za3v.d[w12,0]
mova z21.d,p0/m,za0v.d[w12,1]
ld1d {z22.d}, p0/z, [x0]
add x3,x3,x8
mova z23.d,p0/m,za1v.d[w12,1]
mova z24.d,p0/m,za2v.d[w12,1]
fadd z22.d,z18.d,z22.d
sub x0,x0,x8
mova z25.d,p0/m,za3v.d[w12,1]
st1d {z22.d}, p0, [x3]
ld1d {z26.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fadd z26.d,z19.d,z26.d
add x0,x0,x8
st1d {z26.d}, p0, [x3, #1, MUL VL]
ld1d {z27.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z27.d,z20.d,z27.d
add x0,x0,x16
st1d {z27.d}, p0, [x3, #1, MUL VL]
ld1d {z28.d}, p0/z, [x0]
add x3,x3,x16
fadd z28.d,z21.d,z28.d
add x0,x0,x8
st1d {z28.d}, p0, [x3]
ld1d {z29.d}, p0/z, [x0]
add x3,x3,x8
fadd z29.d,z23.d,z29.d
sub x0,x0,x8
st1d {z29.d}, p0, [x3]
ld1d {z30.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fadd z30.d,z24.d,z30.d
add x0,x0,x8
st1d {z30.d}, p0, [x3, #1, MUL VL]
ld1d {z31.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z31.d,z25.d,z31.d
add x0,x0,x16
st1d {z31.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr3_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1d {z16.d}, p0/z, [x0]
mov x3,x0
fadd z16.d,z0.d,z16.d
ld1d {z0.d}, p0/z, [x0, x22, lsl #3]
fadd z0.d,z1.d,z0.d
add x0,x0,x6, LSL #1
st1d {z16.d}, p0, [x3]
st1d {z0.d}, p0, [x3, x22, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fadd z0.d,z2.d,z0.d
ld1d {z1.d}, p0/z, [x0, x22, lsl #3]
fadd z1.d,z3.d,z1.d
st1d {z0.d}, p0, [x3]
sub x0,x0,x6, LSL #1
st1d {z1.d}, p0, [x3, x22, lsl #3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fadd z0.d,z4.d,z0.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z5.d,z0.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z6.d,z0.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z7.d,z0.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
ld1rd {z16.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
.ukr4_slices:
add x1,x1,#-2
mova z17.d,p0/m,za0v.d[w12,0]
ld1d {z18.d}, p0/z, [x0]
mova z19.d,p0/m,za1v.d[w12,0]
fmla z18.d,p0/m,z17.d,z16.d
add x0,x0,x8
mova z20.d,p0/m,za2v.d[w12,0]
st1d {z18.d}, p0, [x3]
mova z21.d,p0/m,za3v.d[w12,0]
mova z22.d,p0/m,za0v.d[w12,1]
ld1d {z23.d}, p0/z, [x0]
add x3,x3,x8
mova z24.d,p0/m,za1v.d[w12,1]
mova z25.d,p0/m,za2v.d[w12,1]
fmla z23.d,p0/m,z19.d,z16.d
sub x0,x0,x8
mova z26.d,p0/m,za3v.d[w12,1]
st1d {z23.d}, p0, [x3]
ld1d {z27.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fmla z27.d,p0/m,z20.d,z16.d
add x0,x0,x8
st1d {z27.d}, p0, [x3, #1, MUL VL]
ld1d {z28.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z28.d,p0/m,z21.d,z16.d
add x0,x0,x16
st1d {z28.d}, p0, [x3, #1, MUL VL]
ld1d {z29.d}, p0/z, [x0]
add x3,x3,x16
fmla z29.d,p0/m,z22.d,z16.d
add x0,x0,x8
st1d {z29.d}, p0, [x3]
ld1d {z30.d}, p0/z, [x0]
add x3,x3,x8
fmla z30.d,p0/m,z24.d,z16.d
sub x0,x0,x8
st1d {z30.d}, p0, [x3]
ld1d {z31.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fmla z31.d,p0/m,z25.d,z16.d
add x0,x0,x8
st1d {z31.d}, p0, [x3, #1, MUL VL]
ld1d {z8.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z8.d,p0/m,z26.d,z16.d
add x0,x0,x16
st1d {z8.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr4_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1d {z17.d}, p0/z, [x0]
mov x3,x0
fmla z17.d,p0/m,z0.d,z16.d
ld1d {z0.d}, p0/z, [x0, x22, lsl #3]
fmla z0.d,p0/m,z1.d,z16.d
add x0,x0,x6, LSL #1
st1d {z17.d}, p0, [x3]
st1d {z0.d}, p0, [x3, x22, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fmla z0.d,p0/m,z2.d,z16.d
ld1d {z1.d}, p0/z, [x0, x22, lsl #3]
fmla z1.d,p0/m,z3.d,z16.d
st1d {z0.d}, p0, [x3]
sub x0,x0,x6, LSL #1
st1d {z1.d}, p0, [x3, x22, lsl #3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmla z0.d,p0/m,z4.d,z16.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z5.d,z16.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z6.d,z16.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z7.d,z16.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
ld1rd {z16.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
.ukr5_slices:
add x1,x1,#-2
mova z17.d,p0/m,za0v.d[w12,0]
ld1d {z18.d}, p0/z, [x0]
mova z19.d,p0/m,za1v.d[w12,0]
fmla z17.d,p0/m,z18.d,z16.d
add x0,x0,x8
mova z20.d,p0/m,za2v.d[w12,0]
st1d {z17.d}, p0, [x3]
mova z21.d,p0/m,za3v.d[w12,0]
mova za0v.d[w12,0],p0/m,z17.d
ld1d {z22.d}, p0/z, [x0]
add x3,x3,x8
mova z23.d,p0/m,za0v.d[w12,1]
fmla z19.d,p0/m,z22.d,z16.d
sub x0,x0,x8
st1d {z19.d}, p0, [x3]
mova za1v.d[w12,0],p0/m,z19.d
ld1d {z24.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
mova z25.d,p0/m,za1v.d[w12,1]
fmla z20.d,p0/m,z24.d,z16.d
add x0,x0,x8
st1d {z20.d}, p0, [x3, #1, MUL VL]
mova za2v.d[w12,0],p0/m,z20.d
ld1d {z26.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
mova z27.d,p0/m,za2v.d[w12,1]
fmla z21.d,p0/m,z26.d,z16.d
add x0,x0,x16
st1d {z21.d}, p0, [x3, #1, MUL VL]
mova za3v.d[w12,0],p0/m,z21.d
ld1d {z28.d}, p0/z, [x0]
add x3,x3,x16
mova z29.d,p0/m,za3v.d[w12,1]
fmla z23.d,p0/m,z28.d,z16.d
add x0,x0,x8
ld1d {z30.d}, p0/z, [x0]
mova za0v.d[w12,1],p0/m,z23.d
fmla z25.d,p0/m,z30.d,z16.d
st1d {z23.d}, p0, [x3]
sub x0,x0,x8
add x3,x3,x8
ld1d {z31.d}, p0/z, [x0, #1, MUL VL]
mova za1v.d[w12,1],p0/m,z25.d
fmla z27.d,p0/m,z31.d,z16.d
st1d {z25.d}, p0, [x3]
add x0,x0,x8
sub x3,x3,x8
ld1d {z8.d}, p0/z, [x0, #1, MUL VL]
mova za2v.d[w12,1],p0/m,z27.d
fmla z29.d,p0/m,z8.d,z16.d
st1d {z27.d}, p0, [x3, #1, MUL VL]
add x0,x0,x16
add x3,x3,x8
mova za3v.d[w12,1],p0/m,z29.d
st1d {z29.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr5_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1d {z17.d}, p0/z, [x0]
mov x3,x0
fmla z0.d,p0/m,z17.d,z16.d
ld1d {z17.d}, p0/z, [x0, x22, lsl #3]
fmla z1.d,p0/m,z17.d,z16.d
add x0,x0,x6, LSL #1
st1d {z0.d}, p0, [x3]
st1d {z1.d}, p0, [x3, x22, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fmla z2.d,p0/m,z0.d,z16.d
ld1d {z0.d}, p0/z, [x0, x22, lsl #3]
fmla z3.d,p0/m,z0.d,z16.d
st1d {z2.d}, p0, [x3]
sub x0,x0,x6, LSL #1
st1d {z3.d}, p0, [x3, x22, lsl #3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmla z4.d,p0/m,z0.d,z16.d
add x0,x0,x6
st1d {z4.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z5.d,p0/m,z0.d,z16.d
add x0,x0,x6
st1d {z5.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z6.d,p0/m,z0.d,z16.d
add x0,x0,x6
st1d {z6.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z7.d,p0/m,z0.d,z16.d
st1d {z7.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
ld1rd {z16.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
ld1rd {z17.d}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-2
ld1d {z18.d}, p0/z, [x0]
mova z19.d,p0/m,za0v.d[w12,0]
mova z20.d,p0/m,za1v.d[w12,0]
fmul z18.d,z18.d,z16.d
add x0,x0,x8
mova z21.d,p0/m,za2v.d[w12,0]
fmla z18.d,p0/m,z19.d,z17.d
ld1d {z22.d}, p0/z, [x0]
mova z23.d,p0/m,za3v.d[w12,0]
st1d {z18.d}, p0, [x3]
sub x0,x0,x8
mova z24.d,p0/m,za0v.d[w12,1]
mova z25.d,p0/m,za1v.d[w12,1]
fmul z22.d,z22.d,z16.d
add x3,x3,x8
ld1d {z26.d}, p0/z, [x0, #1, MUL VL]
mova z27.d,p0/m,za2v.d[w12,1]
add x0,x0,x8
mova z28.d,p0/m,za3v.d[w12,1]
fmla z22.d,p0/m,z20.d,z17.d
st1d {z22.d}, p0, [x3]
fmul z26.d,z26.d,z16.d
sub x3,x3,x8
ld1d {z29.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x16
fmla z26.d,p0/m,z21.d,z17.d
fmul z29.d,z29.d,z16.d
st1d {z26.d}, p0, [x3, #1, MUL VL]
fmla z29.d,p0/m,z23.d,z17.d
add x3,x3,x8
ld1d {z30.d}, p0/z, [x0]
st1d {z29.d}, p0, [x3, #1, MUL VL]
add x0,x0,x8
fmul z30.d,z30.d,z16.d
add x3,x3,x16
ld1d {z31.d}, p0/z, [x0]
fmla z30.d,p0/m,z24.d,z17.d
st1d {z30.d}, p0, [x3]
sub x0,x0,x8
fmul z31.d,z31.d,z16.d
add x3,x3,x8
ld1d {z8.d}, p0/z, [x0, #1, MUL VL]
fmla z31.d,p0/m,z25.d,z17.d
st1d {z31.d}, p0, [x3]
add x0,x0,x8
fmul z8.d,z8.d,z16.d
sub x3,x3,x8
ld1d {z9.d}, p0/z, [x0, #1, MUL VL]
fmla z8.d,p0/m,z27.d,z17.d
st1d {z8.d}, p0, [x3, #1, MUL VL]
add x0,x0,x16
fmul z9.d,z9.d,z16.d
add x3,x3,x8
fmla z9.d,p0/m,z28.d,z17.d
st1d {z9.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr6_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1d {z18.d}, p0/z, [x0]
mov x3,x0
fmul z18.d,z18.d,z16.d
ld1d {z19.d}, p0/z, [x0, x22, lsl #3]
fmul z19.d,z19.d,z16.d
fmla z18.d,p0/m,z0.d,z17.d
add x0,x0,x6, LSL #1
ld1d {z0.d}, p0/z, [x0]
fmla z19.d,p0/m,z1.d,z17.d
fmul z0.d,z0.d,z16.d
ld1d {z1.d}, p0/z, [x0, x22, lsl #3]
st1d {z18.d}, p0, [x3]
fmul z1.d,z1.d,z16.d
fmla z0.d,p0/m,z2.d,z17.d
st1d {z19.d}, p0, [x3, x22, lsl #3]
mov x3,x0
fmla z1.d,p0/m,z3.d,z17.d
st1d {z0.d}, p0, [x3]
sub x0,x0,x6, LSL #1
st1d {z1.d}, p0, [x3, x22, lsl #3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmul z0.d,z0.d,z16.d
add x0,x0,x6
fmla z0.d,p0/m,z4.d,z17.d
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
st1d {z0.d}, p0, [x3, #1, MUL VL]
add x0,x0,x6
fmul z1.d,z1.d,z16.d
add x3,x3,x6
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
fmla z1.d,p0/m,z5.d,z17.d
st1d {z1.d}, p0, [x3, #1, MUL VL]
add x0,x0,x6
fmul z0.d,z0.d,z16.d
add x3,x3,x6
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
fmla z0.d,p0/m,z6.d,z17.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
fmul z1.d,z1.d,z16.d
add x3,x3,x6
fmla z1.d,p0/m,z7.d,z17.d
st1d {z1.d}, p0, [x3, #1, MUL VL]
.ukr0_cases_end:
smstop
ldr x19, [sp]
.cfi_restore x19
ldr x20, [sp, #8]
.cfi_restore x20
ldr x21, [sp, #16]
.cfi_restore x21
ldr x22, [sp, #24]
.cfi_restore x22
ldr x23, [sp, #32]
.cfi_restore x23
ldr x24, [sp, #40]
.cfi_restore x24
ldr d8, [sp, #48]
.cfi_restore d8
ldr d9, [sp, #56]
.cfi_restore d9
ldr d10, [sp, #64]
.cfi_restore d10
ldr d11, [sp, #72]
.cfi_restore d11
ldr d12, [sp, #80]
.cfi_restore d12
ldr d13, [sp, #88]
.cfi_restore d13
ldr d14, [sp, #96]
.cfi_restore d14
ldr d15, [sp, #104]
.cfi_restore d15
add sp,sp,#112
.cfi_adjust_cfa_offset -112
ret
.cfi_endproc
.size bli_dgemm_ukrgen_sme_sf_2vx2v_2vx4_asm, .-bli_dgemm_ukrgen_sme_sf_2vx2v_2vx4_asm
.section .note.GNU-stack,"",%progbits


### bli_dgemm_ukrgen_sme_sf_2vx2v_2vx6
.text
.global bli_dgemm_ukrgen_sme_sf_2vx2v_2vx6_asm
.type bli_dgemm_ukrgen_sme_sf_2vx2v_2vx6_asm, %function
bli_dgemm_ukrgen_sme_sf_2vx2v_2vx6_asm:
.cfi_startproc
add sp,sp,#-128
.cfi_adjust_cfa_offset 128
str x19, [sp]
.cfi_rel_offset x19, 0
str x20, [sp, #8]
.cfi_rel_offset x20, 8
str x21, [sp, #16]
.cfi_rel_offset x21, 16
str x22, [sp, #24]
.cfi_rel_offset x22, 24
str x23, [sp, #32]
.cfi_rel_offset x23, 32
str x24, [sp, #40]
.cfi_rel_offset x24, 40
str x25, [sp, #48]
.cfi_rel_offset x25, 48
str d8, [sp, #56]
.cfi_rel_offset d8, 56
str d9, [sp, #64]
.cfi_rel_offset d9, 64
str d10, [sp, #72]
.cfi_rel_offset d10, 72
str d11, [sp, #80]
.cfi_rel_offset d11, 80
str d12, [sp, #88]
.cfi_rel_offset d12, 88
str d13, [sp, #96]
.cfi_rel_offset d13, 96
str d14, [sp, #104]
.cfi_rel_offset d14, 104
str d15, [sp, #112]
.cfi_rel_offset d15, 112
# x0 = k
# x1 = base(A)
# x2 = base(B)
# x3 = base(C)
# x4 = base(alpha)
# x5 = base(beta)
# x6 = stride(C,n)
smstart
ptrue p0.d
cntd x7
mul x8,x7,x6
mov x9,#-112
decb x9, ALL, MUL #4
mov x10,#-144
decb x10, ALL, MUL #8
mov x11,x6
decb x11, ALL, MUL #1
sub x11,x11,x8
mov x16,x6
sub x16,x16,x8
mov x17,#16
incb x17, ALL, MUL #2
mov x19,#48
incb x19, ALL, MUL #2
mov x20,#96
incb x20, ALL, MUL #4
mov x21,#192
incb x21, ALL, MUL #8
mov x22,#0
incb x22, ALL, MUL #1
sub x22,x22,x8
lsr x23,x6,#3
and x24,x0,#3
lsr x0,x0,#2
zero {za0.d}
zero {za1.d}
zero {za2.d}
zero {za3.d}
dup z0.d,#0
dup z1.d,#0
dup z2.d,#0
dup z3.d,#0
dup z4.d,#0
dup z5.d,#0
dup z6.d,#0
dup z7.d,#0
dup z16.d,#0
dup z17.d,#0
dup z18.d,#0
dup z19.d,#0
cbz x0,.ukr7_done
ld1d {z20.d}, p0/z, [x2]
ld1d {z21.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x19
ld1d {z22.d}, p0/z, [x1]
ld1d {z23.d}, p0/z, [x2]
ld1d {z24.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,#-48
ld1d {z25.d}, p0/z, [x1, #1, MUL VL]
ld1d {z26.d}, p0/z, [x1, #2, MUL VL]
ld1d {z27.d}, p0/z, [x1, #3, MUL VL]
ld1rd {z28.d}, p0/z, [x2]
ld1rd {z29.d}, p0/z, [x2, #8]
ld1rd {z30.d}, p0/z, [x2, #16]
ld1rd {z31.d}, p0/z, [x2, #24]
decb x2, ALL, MUL #2
incb x1, ALL, MUL #4
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.d,p0/m,p0/m,z22.d,z20.d
fmopa za1.d,p0/m,p0/m,z22.d,z21.d
fmla z0.d,p0/m,z22.d,z28.d
fmla z1.d,p0/m,z22.d,z29.d
fmopa za2.d,p0/m,p0/m,z25.d,z20.d
fmopa za3.d,p0/m,p0/m,z25.d,z21.d
fmla z2.d,p0/m,z22.d,z30.d
fmla z3.d,p0/m,z22.d,z31.d
add x2,x2,x20
ld1d {z8.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z26.d,z23.d
fmopa za1.d,p0/m,p0/m,z26.d,z24.d
fmla z6.d,p0/m,z25.d,z28.d
fmla z7.d,p0/m,z25.d,z29.d
ld1d {z20.d}, p0/z, [x2]
fmopa za2.d,p0/m,p0/m,z27.d,z23.d
fmopa za3.d,p0/m,p0/m,z27.d,z24.d
fmla z16.d,p0/m,z25.d,z30.d
fmla z17.d,p0/m,z25.d,z31.d
ld1d {z21.d}, p0/z, [x2, #1, MUL VL]
fmopa za0.d,p0/m,p0/m,z8.d,z20.d
fmopa za1.d,p0/m,p0/m,z8.d,z21.d
add x2,x2,x19
ld1d {z9.d}, p0/z, [x1, #1, MUL VL]
ld1d {z23.d}, p0/z, [x2]
fmopa za2.d,p0/m,p0/m,z9.d,z20.d
fmopa za3.d,p0/m,p0/m,z9.d,z21.d
ld1d {z24.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x9
ld1d {z10.d}, p0/z, [x1, #2, MUL VL]
fmopa za0.d,p0/m,p0/m,z10.d,z23.d
fmopa za1.d,p0/m,p0/m,z10.d,z24.d
ld1rd {z11.d}, p0/z, [x2]
fmla z4.d,p0/m,z22.d,z11.d
fmla z18.d,p0/m,z25.d,z11.d
ld1rd {z12.d}, p0/z, [x2, #8]
fmla z5.d,p0/m,z22.d,z12.d
fmla z19.d,p0/m,z25.d,z12.d
add x2,x2,x17
ld1d {z13.d}, p0/z, [x1, #3, MUL VL]
fmopa za2.d,p0/m,p0/m,z13.d,z23.d
fmopa za3.d,p0/m,p0/m,z13.d,z24.d
ld1rd {z14.d}, p0/z, [x2]
fmla z0.d,p0/m,z26.d,z14.d
fmla z6.d,p0/m,z27.d,z14.d
ld1rd {z15.d}, p0/z, [x2, #8]
ld1rd {z28.d}, p0/z, [x2, #16]
fmla z1.d,p0/m,z26.d,z15.d
fmla z2.d,p0/m,z26.d,z28.d
ld1rd {z29.d}, p0/z, [x2, #24]
ld1rd {z30.d}, p0/z, [x2, #32]
fmla z3.d,p0/m,z26.d,z29.d
fmla z7.d,p0/m,z27.d,z15.d
ld1rd {z31.d}, p0/z, [x2, #40]
add x2,x2,x19
ld1d {z22.d}, p0/z, [x1, #4, MUL VL]
fmla z16.d,p0/m,z27.d,z28.d
fmla z17.d,p0/m,z27.d,z29.d
ld1rd {z11.d}, p0/z, [x2]
ld1rd {z12.d}, p0/z, [x2, #8]
fmla z4.d,p0/m,z26.d,z30.d
fmla z5.d,p0/m,z26.d,z31.d
ld1rd {z14.d}, p0/z, [x2, #16]
ld1rd {z15.d}, p0/z, [x2, #24]
fmla z18.d,p0/m,z27.d,z30.d
fmla z19.d,p0/m,z27.d,z31.d
ld1rd {z28.d}, p0/z, [x2, #32]
ld1rd {z29.d}, p0/z, [x2, #40]
fmla z0.d,p0/m,z8.d,z11.d
fmla z1.d,p0/m,z8.d,z12.d
add x2,x2,x19
ld1d {z25.d}, p0/z, [x1, #5, MUL VL]
ld1rd {z30.d}, p0/z, [x2]
fmla z2.d,p0/m,z8.d,z14.d
fmla z3.d,p0/m,z8.d,z15.d
ld1rd {z31.d}, p0/z, [x2, #8]
ld1d {z26.d}, p0/z, [x1, #6, MUL VL]
fmla z6.d,p0/m,z9.d,z11.d
fmla z7.d,p0/m,z9.d,z12.d
ld1d {z27.d}, p0/z, [x1, #7, MUL VL]
ld1rd {z11.d}, p0/z, [x2, #16]
incb x1, ALL, MUL #8
fmla z16.d,p0/m,z9.d,z14.d
fmla z17.d,p0/m,z9.d,z15.d
ld1rd {z12.d}, p0/z, [x2, #24]
ld1rd {z14.d}, p0/z, [x2, #32]
fmla z4.d,p0/m,z8.d,z28.d
fmla z5.d,p0/m,z8.d,z29.d
ld1rd {z15.d}, p0/z, [x2, #40]
add x2,x2,#48
fmla z18.d,p0/m,z9.d,z28.d
fmla z19.d,p0/m,z9.d,z29.d
ld1d {z20.d}, p0/z, [x2]
fmla z0.d,p0/m,z10.d,z30.d
fmla z1.d,p0/m,z10.d,z31.d
ld1d {z21.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x19
fmla z6.d,p0/m,z13.d,z30.d
fmla z7.d,p0/m,z13.d,z31.d
ld1d {z23.d}, p0/z, [x2]
fmla z2.d,p0/m,z10.d,z11.d
fmla z3.d,p0/m,z10.d,z12.d
ld1d {z24.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,#-48
fmla z4.d,p0/m,z10.d,z14.d
fmla z5.d,p0/m,z10.d,z15.d
ld1rd {z28.d}, p0/z, [x2]
fmla z16.d,p0/m,z13.d,z11.d
fmla z17.d,p0/m,z13.d,z12.d
ld1rd {z29.d}, p0/z, [x2, #8]
ld1rd {z30.d}, p0/z, [x2, #16]
fmla z18.d,p0/m,z13.d,z14.d
fmla z19.d,p0/m,z13.d,z15.d
ld1rd {z31.d}, p0/z, [x2, #24]
decb x2, ALL, MUL #2
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.d,p0/m,p0/m,z22.d,z20.d
fmopa za1.d,p0/m,p0/m,z22.d,z21.d
fmla z0.d,p0/m,z22.d,z28.d
fmla z1.d,p0/m,z22.d,z29.d
fmopa za2.d,p0/m,p0/m,z25.d,z20.d
fmopa za3.d,p0/m,p0/m,z25.d,z21.d
fmla z2.d,p0/m,z22.d,z30.d
fmla z3.d,p0/m,z22.d,z31.d
add x2,x2,x20
ld1d {z8.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z26.d,z23.d
fmopa za1.d,p0/m,p0/m,z26.d,z24.d
fmla z6.d,p0/m,z25.d,z28.d
fmla z7.d,p0/m,z25.d,z29.d
ld1d {z20.d}, p0/z, [x2]
fmopa za2.d,p0/m,p0/m,z27.d,z23.d
fmopa za3.d,p0/m,p0/m,z27.d,z24.d
fmla z16.d,p0/m,z25.d,z30.d
fmla z17.d,p0/m,z25.d,z31.d
ld1d {z21.d}, p0/z, [x2, #1, MUL VL]
fmopa za0.d,p0/m,p0/m,z8.d,z20.d
fmopa za1.d,p0/m,p0/m,z8.d,z21.d
add x2,x2,x19
ld1d {z9.d}, p0/z, [x1, #1, MUL VL]
ld1d {z23.d}, p0/z, [x2]
fmopa za2.d,p0/m,p0/m,z9.d,z20.d
fmopa za3.d,p0/m,p0/m,z9.d,z21.d
ld1d {z24.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x9
ld1d {z10.d}, p0/z, [x1, #2, MUL VL]
fmopa za0.d,p0/m,p0/m,z10.d,z23.d
fmopa za1.d,p0/m,p0/m,z10.d,z24.d
ld1rd {z11.d}, p0/z, [x2]
fmla z4.d,p0/m,z22.d,z11.d
fmla z18.d,p0/m,z25.d,z11.d
ld1rd {z12.d}, p0/z, [x2, #8]
fmla z5.d,p0/m,z22.d,z12.d
fmla z19.d,p0/m,z25.d,z12.d
add x2,x2,x17
ld1d {z13.d}, p0/z, [x1, #3, MUL VL]
fmopa za2.d,p0/m,p0/m,z13.d,z23.d
fmopa za3.d,p0/m,p0/m,z13.d,z24.d
ld1rd {z14.d}, p0/z, [x2]
incb x1, ALL, MUL #4
fmla z0.d,p0/m,z26.d,z14.d
fmla z6.d,p0/m,z27.d,z14.d
ld1rd {z15.d}, p0/z, [x2, #8]
ld1rd {z28.d}, p0/z, [x2, #16]
fmla z1.d,p0/m,z26.d,z15.d
fmla z2.d,p0/m,z26.d,z28.d
ld1rd {z29.d}, p0/z, [x2, #24]
ld1rd {z30.d}, p0/z, [x2, #32]
fmla z3.d,p0/m,z26.d,z29.d
fmla z7.d,p0/m,z27.d,z15.d
ld1rd {z31.d}, p0/z, [x2, #40]
add x2,x2,x19
fmla z16.d,p0/m,z27.d,z28.d
fmla z17.d,p0/m,z27.d,z29.d
ld1rd {z11.d}, p0/z, [x2]
fmla z4.d,p0/m,z26.d,z30.d
fmla z5.d,p0/m,z26.d,z31.d
ld1rd {z12.d}, p0/z, [x2, #8]
ld1rd {z14.d}, p0/z, [x2, #16]
fmla z18.d,p0/m,z27.d,z30.d
fmla z19.d,p0/m,z27.d,z31.d
ld1rd {z15.d}, p0/z, [x2, #24]
ld1rd {z28.d}, p0/z, [x2, #32]
fmla z0.d,p0/m,z8.d,z11.d
fmla z1.d,p0/m,z8.d,z12.d
ld1rd {z29.d}, p0/z, [x2, #40]
add x2,x2,x19
fmla z2.d,p0/m,z8.d,z14.d
fmla z3.d,p0/m,z8.d,z15.d
ld1rd {z30.d}, p0/z, [x2]
fmla z6.d,p0/m,z9.d,z11.d
fmla z7.d,p0/m,z9.d,z12.d
ld1rd {z31.d}, p0/z, [x2, #8]
ld1rd {z11.d}, p0/z, [x2, #16]
fmla z16.d,p0/m,z9.d,z14.d
fmla z17.d,p0/m,z9.d,z15.d
ld1rd {z12.d}, p0/z, [x2, #24]
ld1rd {z14.d}, p0/z, [x2, #32]
fmla z4.d,p0/m,z8.d,z28.d
fmla z5.d,p0/m,z8.d,z29.d
ld1rd {z15.d}, p0/z, [x2, #40]
add x2,x2,x10
fmla z18.d,p0/m,z9.d,z28.d
fmla z19.d,p0/m,z9.d,z29.d
add x2,x2,x21
fmla z0.d,p0/m,z10.d,z30.d
fmla z1.d,p0/m,z10.d,z31.d
fmla z2.d,p0/m,z10.d,z11.d
fmla z3.d,p0/m,z10.d,z12.d
fmla z4.d,p0/m,z10.d,z14.d
fmla z5.d,p0/m,z10.d,z15.d
fmla z6.d,p0/m,z13.d,z30.d
fmla z7.d,p0/m,z13.d,z31.d
fmla z16.d,p0/m,z13.d,z11.d
fmla z17.d,p0/m,z13.d,z12.d
fmla z18.d,p0/m,z13.d,z14.d
fmla z19.d,p0/m,z13.d,z15.d
.ukr7_done:
cbz x24,.ukr7_taildone
.ukr7_tail:
add x24,x24,#-1
ld1d {z20.d}, p0/z, [x2]
ld1d {z21.d}, p0/z, [x2, #1, MUL VL]
incb x2, ALL, MUL #2
ld1d {z22.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z22.d,z20.d
fmopa za1.d,p0/m,p0/m,z22.d,z21.d
ld1d {z25.d}, p0/z, [x1, #1, MUL VL]
fmopa za2.d,p0/m,p0/m,z25.d,z20.d
fmopa za3.d,p0/m,p0/m,z25.d,z21.d
ld1rd {z28.d}, p0/z, [x2]
fmla z0.d,p0/m,z22.d,z28.d
fmla z6.d,p0/m,z25.d,z28.d
ld1rd {z29.d}, p0/z, [x2, #8]
fmla z1.d,p0/m,z22.d,z29.d
fmla z7.d,p0/m,z25.d,z29.d
ld1rd {z30.d}, p0/z, [x2, #16]
ld1rd {z31.d}, p0/z, [x2, #24]
fmla z2.d,p0/m,z22.d,z30.d
fmla z3.d,p0/m,z22.d,z31.d
ld1rd {z11.d}, p0/z, [x2, #32]
ld1rd {z12.d}, p0/z, [x2, #40]
fmla z4.d,p0/m,z22.d,z11.d
fmla z16.d,p0/m,z25.d,z30.d
decb x2, ALL, MUL #2
fmla z5.d,p0/m,z22.d,z12.d
fmla z17.d,p0/m,z25.d,z31.d
fmla z18.d,p0/m,z25.d,z11.d
fmla z19.d,p0/m,z25.d,z12.d
incb x1, ALL, MUL #2
add x2,x2,#48
incb x2, ALL, MUL #2
cbnz x24,.ukr7_tail
.ukr7_taildone:
ldr d20, [x5]
fmov d21,xzr
fcmp d20,d21
b.ne .ukr0_try0
ldr d20, [x4]
mov x0,#4607182418800017408
fmov d21,x0
fcmp d20,d21
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr d20, [x5]
mov x0,#4607182418800017408
fmov d21,x0
fcmp d20,d21
b.ne .ukr0_try2
ldr d20, [x4]
mov x0,#4607182418800017408
fmov d21,x0
fcmp d20,d21
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr d20, [x4]
mov x0,#4607182418800017408
fmov d21,x0
fcmp d20,d21
b.ne .ukr0_try4
b .ukr0_case4
.ukr0_try4:
b .ukr0_case5
b .ukr0_cases_end
.ukr0_case0:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr1_slices:
add x1,x1,#-2
st1d {za0v.d[w12, 0]}, p0, [x0]
add x0,x0,x8
st1d {za1v.d[w12, 0]}, p0, [x0]
add x0,x0,x22
st1d {za2v.d[w12, 0]}, p0, [x0]
add x0,x0,x8
st1d {za3v.d[w12, 0]}, p0, [x0]
add x0,x0,x11
st1d {za0v.d[w12, 1]}, p0, [x0]
add x0,x0,x8
st1d {za1v.d[w12, 1]}, p0, [x0]
add x0,x0,x22
st1d {za2v.d[w12, 1]}, p0, [x0]
add x0,x0,x8
st1d {za3v.d[w12, 1]}, p0, [x0]
add x0,x0,x11
add x12,x12,#2
cbnz x1,.ukr1_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1d {z0.d}, p0, [x0]
st1d {z1.d}, p0, [x0, x23, lsl #3]
add x0,x0,x6, LSL #1
st1d {z2.d}, p0, [x0]
st1d {z3.d}, p0, [x0, x23, lsl #3]
add x0,x0,x6, LSL #1
st1d {z4.d}, p0, [x0]
st1d {z5.d}, p0, [x0, x23, lsl #3]
add x0,x3,x8, LSL #1
st1d {z6.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z7.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z16.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z17.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z18.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z19.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
ld1rd {z20.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
fmul z21.d,z0.d,z20.d
fmul z0.d,z1.d,z20.d
.ukr2_slices:
add x1,x1,#-2
mova z1.d,p0/m,za0v.d[w12,0]
mova z22.d,p0/m,za1v.d[w12,0]
fmul z23.d,z1.d,z20.d
fmul z24.d,z22.d,z20.d
st1d {z23.d}, p0, [x0]
mova z25.d,p0/m,za2v.d[w12,0]
mova z26.d,p0/m,za3v.d[w12,0]
fmul z27.d,z25.d,z20.d
fmul z28.d,z26.d,z20.d
add x0,x0,x8
st1d {z24.d}, p0, [x0]
mova z29.d,p0/m,za0v.d[w12,1]
mova z30.d,p0/m,za1v.d[w12,1]
fmul z31.d,z29.d,z20.d
fmul z8.d,z30.d,z20.d
sub x0,x0,x8
st1d {z27.d}, p0, [x0, #1, MUL VL]
mova z9.d,p0/m,za2v.d[w12,1]
mova z10.d,p0/m,za3v.d[w12,1]
fmul z11.d,z9.d,z20.d
fmul z12.d,z10.d,z20.d
add x0,x0,x8
st1d {z28.d}, p0, [x0, #1, MUL VL]
add x0,x0,x16
st1d {z31.d}, p0, [x0]
add x0,x0,x8
st1d {z8.d}, p0, [x0]
sub x0,x0,x8
st1d {z11.d}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1d {z12.d}, p0, [x0, #1, MUL VL]
add x0,x0,x16
add x12,x12,#2
cbnz x1,.ukr2_slices
fmul z1.d,z2.d,z20.d
fmul z2.d,z3.d,z20.d
sub x0,x0,x8
add x0,x0,x8, LSL #1
fmul z3.d,z4.d,z20.d
fmul z4.d,z5.d,z20.d
st1d {z21.d}, p0, [x0]
fmul z5.d,z6.d,z20.d
fmul z6.d,z7.d,z20.d
st1d {z0.d}, p0, [x0, x23, lsl #3]
add x0,x0,x6, LSL #1
fmul z0.d,z16.d,z20.d
fmul z7.d,z17.d,z20.d
st1d {z1.d}, p0, [x0]
fmul z1.d,z18.d,z20.d
fmul z16.d,z19.d,z20.d
st1d {z2.d}, p0, [x0, x23, lsl #3]
add x0,x0,x6, LSL #1
st1d {z3.d}, p0, [x0]
st1d {z4.d}, p0, [x0, x23, lsl #3]
add x0,x3,x8, LSL #1
st1d {z5.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z6.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z0.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z7.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z1.d}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1d {z16.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-2
mova z20.d,p0/m,za0v.d[w12,0]
ld1d {z21.d}, p0/z, [x0]
mova z22.d,p0/m,za1v.d[w12,0]
fadd z21.d,z20.d,z21.d
add x0,x0,x8
mova z23.d,p0/m,za2v.d[w12,0]
st1d {z21.d}, p0, [x3]
mova z24.d,p0/m,za3v.d[w12,0]
mova z25.d,p0/m,za0v.d[w12,1]
ld1d {z26.d}, p0/z, [x0]
add x3,x3,x8
mova z27.d,p0/m,za1v.d[w12,1]
mova z28.d,p0/m,za2v.d[w12,1]
fadd z26.d,z22.d,z26.d
sub x0,x0,x8
mova z29.d,p0/m,za3v.d[w12,1]
st1d {z26.d}, p0, [x3]
ld1d {z30.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fadd z30.d,z23.d,z30.d
add x0,x0,x8
st1d {z30.d}, p0, [x3, #1, MUL VL]
ld1d {z31.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z31.d,z24.d,z31.d
add x0,x0,x16
st1d {z31.d}, p0, [x3, #1, MUL VL]
ld1d {z8.d}, p0/z, [x0]
add x3,x3,x16
fadd z8.d,z25.d,z8.d
add x0,x0,x8
st1d {z8.d}, p0, [x3]
ld1d {z9.d}, p0/z, [x0]
add x3,x3,x8
fadd z9.d,z27.d,z9.d
sub x0,x0,x8
st1d {z9.d}, p0, [x3]
ld1d {z10.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fadd z10.d,z28.d,z10.d
add x0,x0,x8
st1d {z10.d}, p0, [x3, #1, MUL VL]
ld1d {z11.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z11.d,z29.d,z11.d
add x0,x0,x16
st1d {z11.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr3_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
sub x3,x3,x8
ld1d {z20.d}, p0/z, [x0]
fadd z20.d,z0.d,z20.d
ld1d {z0.d}, p0/z, [x0, x23, lsl #3]
mov x3,x0
fadd z0.d,z1.d,z0.d
st1d {z20.d}, p0, [x3]
add x0,x0,x6, LSL #1
st1d {z0.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fadd z0.d,z2.d,z0.d
ld1d {z1.d}, p0/z, [x0, x23, lsl #3]
fadd z1.d,z3.d,z1.d
add x0,x0,x6, LSL #1
st1d {z0.d}, p0, [x3]
st1d {z1.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fadd z0.d,z4.d,z0.d
ld1d {z1.d}, p0/z, [x0, x23, lsl #3]
fadd z1.d,z5.d,z1.d
st1d {z0.d}, p0, [x3]
sub x0,x0,x6, LSL #2
st1d {z1.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fadd z0.d,z6.d,z0.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z7.d,z0.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z16.d,z0.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z17.d,z0.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z18.d,z0.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.d,z19.d,z0.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
ld1rd {z20.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
.ukr4_slices:
add x1,x1,#-2
mova z21.d,p0/m,za0v.d[w12,0]
ld1d {z22.d}, p0/z, [x0]
mova z23.d,p0/m,za1v.d[w12,0]
fmla z22.d,p0/m,z21.d,z20.d
add x0,x0,x8
mova z24.d,p0/m,za2v.d[w12,0]
st1d {z22.d}, p0, [x3]
mova z25.d,p0/m,za3v.d[w12,0]
mova z26.d,p0/m,za0v.d[w12,1]
ld1d {z27.d}, p0/z, [x0]
add x3,x3,x8
mova z28.d,p0/m,za1v.d[w12,1]
mova z29.d,p0/m,za2v.d[w12,1]
fmla z27.d,p0/m,z23.d,z20.d
sub x0,x0,x8
mova z30.d,p0/m,za3v.d[w12,1]
st1d {z27.d}, p0, [x3]
ld1d {z31.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fmla z31.d,p0/m,z24.d,z20.d
add x0,x0,x8
st1d {z31.d}, p0, [x3, #1, MUL VL]
ld1d {z8.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z8.d,p0/m,z25.d,z20.d
add x0,x0,x16
st1d {z8.d}, p0, [x3, #1, MUL VL]
ld1d {z9.d}, p0/z, [x0]
add x3,x3,x16
fmla z9.d,p0/m,z26.d,z20.d
add x0,x0,x8
st1d {z9.d}, p0, [x3]
ld1d {z10.d}, p0/z, [x0]
add x3,x3,x8
fmla z10.d,p0/m,z28.d,z20.d
sub x0,x0,x8
st1d {z10.d}, p0, [x3]
ld1d {z11.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fmla z11.d,p0/m,z29.d,z20.d
add x0,x0,x8
st1d {z11.d}, p0, [x3, #1, MUL VL]
ld1d {z12.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z12.d,p0/m,z30.d,z20.d
add x0,x0,x16
st1d {z12.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr4_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
sub x3,x3,x8
ld1d {z21.d}, p0/z, [x0]
fmla z21.d,p0/m,z0.d,z20.d
ld1d {z0.d}, p0/z, [x0, x23, lsl #3]
mov x3,x0
fmla z0.d,p0/m,z1.d,z20.d
st1d {z21.d}, p0, [x3]
add x0,x0,x6, LSL #1
st1d {z0.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fmla z0.d,p0/m,z2.d,z20.d
ld1d {z1.d}, p0/z, [x0, x23, lsl #3]
fmla z1.d,p0/m,z3.d,z20.d
add x0,x0,x6, LSL #1
st1d {z0.d}, p0, [x3]
st1d {z1.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fmla z0.d,p0/m,z4.d,z20.d
ld1d {z1.d}, p0/z, [x0, x23, lsl #3]
fmla z1.d,p0/m,z5.d,z20.d
st1d {z0.d}, p0, [x3]
sub x0,x0,x6, LSL #2
st1d {z1.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmla z0.d,p0/m,z6.d,z20.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z7.d,z20.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z16.d,z20.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z17.d,z20.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z18.d,z20.d
add x0,x0,x6
st1d {z0.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.d,p0/m,z19.d,z20.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
ld1rd {z20.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
.ukr5_slices:
add x1,x1,#-2
mova z21.d,p0/m,za0v.d[w12,0]
ld1d {z22.d}, p0/z, [x0]
mova z23.d,p0/m,za1v.d[w12,0]
fmla z21.d,p0/m,z22.d,z20.d
add x0,x0,x8
mova z24.d,p0/m,za2v.d[w12,0]
st1d {z21.d}, p0, [x3]
mova z25.d,p0/m,za3v.d[w12,0]
mova za0v.d[w12,0],p0/m,z21.d
ld1d {z26.d}, p0/z, [x0]
add x3,x3,x8
mova z27.d,p0/m,za0v.d[w12,1]
fmla z23.d,p0/m,z26.d,z20.d
sub x0,x0,x8
st1d {z23.d}, p0, [x3]
mova za1v.d[w12,0],p0/m,z23.d
ld1d {z28.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
mova z29.d,p0/m,za1v.d[w12,1]
fmla z24.d,p0/m,z28.d,z20.d
add x0,x0,x8
st1d {z24.d}, p0, [x3, #1, MUL VL]
mova za2v.d[w12,0],p0/m,z24.d
ld1d {z30.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
mova z31.d,p0/m,za2v.d[w12,1]
fmla z25.d,p0/m,z30.d,z20.d
add x0,x0,x16
st1d {z25.d}, p0, [x3, #1, MUL VL]
mova za3v.d[w12,0],p0/m,z25.d
ld1d {z8.d}, p0/z, [x0]
add x3,x3,x16
mova z9.d,p0/m,za3v.d[w12,1]
fmla z27.d,p0/m,z8.d,z20.d
add x0,x0,x8
ld1d {z10.d}, p0/z, [x0]
mova za0v.d[w12,1],p0/m,z27.d
fmla z29.d,p0/m,z10.d,z20.d
st1d {z27.d}, p0, [x3]
sub x0,x0,x8
add x3,x3,x8
ld1d {z11.d}, p0/z, [x0, #1, MUL VL]
mova za1v.d[w12,1],p0/m,z29.d
fmla z31.d,p0/m,z11.d,z20.d
st1d {z29.d}, p0, [x3]
add x0,x0,x8
sub x3,x3,x8
ld1d {z12.d}, p0/z, [x0, #1, MUL VL]
mova za2v.d[w12,1],p0/m,z31.d
fmla z9.d,p0/m,z12.d,z20.d
st1d {z31.d}, p0, [x3, #1, MUL VL]
add x0,x0,x16
add x3,x3,x8
mova za3v.d[w12,1],p0/m,z9.d
st1d {z9.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr5_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
sub x3,x3,x8
ld1d {z21.d}, p0/z, [x0]
fmla z0.d,p0/m,z21.d,z20.d
ld1d {z21.d}, p0/z, [x0, x23, lsl #3]
mov x3,x0
fmla z1.d,p0/m,z21.d,z20.d
st1d {z0.d}, p0, [x3]
add x0,x0,x6, LSL #1
st1d {z1.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fmla z2.d,p0/m,z0.d,z20.d
ld1d {z0.d}, p0/z, [x0, x23, lsl #3]
fmla z3.d,p0/m,z0.d,z20.d
add x0,x0,x6, LSL #1
st1d {z2.d}, p0, [x3]
st1d {z3.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0]
mov x3,x0
fmla z4.d,p0/m,z0.d,z20.d
ld1d {z0.d}, p0/z, [x0, x23, lsl #3]
fmla z5.d,p0/m,z0.d,z20.d
st1d {z4.d}, p0, [x3]
sub x0,x0,x6, LSL #2
st1d {z5.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmla z6.d,p0/m,z0.d,z20.d
add x0,x0,x6
st1d {z6.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z7.d,p0/m,z0.d,z20.d
add x0,x0,x6
st1d {z7.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z16.d,p0/m,z0.d,z20.d
add x0,x0,x6
st1d {z16.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z17.d,p0/m,z0.d,z20.d
add x0,x0,x6
st1d {z17.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z18.d,p0/m,z0.d,z20.d
add x0,x0,x6
st1d {z18.d}, p0, [x3, #1, MUL VL]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z19.d,p0/m,z0.d,z20.d
st1d {z19.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
ld1rd {z20.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
ld1rd {z21.d}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-2
ld1d {z22.d}, p0/z, [x0]
mova z23.d,p0/m,za0v.d[w12,0]
mova z24.d,p0/m,za1v.d[w12,0]
fmul z22.d,z22.d,z20.d
add x0,x0,x8
mova z25.d,p0/m,za2v.d[w12,0]
fmla z22.d,p0/m,z23.d,z21.d
ld1d {z26.d}, p0/z, [x0]
mova z27.d,p0/m,za3v.d[w12,0]
st1d {z22.d}, p0, [x3]
sub x0,x0,x8
mova z28.d,p0/m,za0v.d[w12,1]
mova z29.d,p0/m,za1v.d[w12,1]
fmul z26.d,z26.d,z20.d
add x3,x3,x8
ld1d {z30.d}, p0/z, [x0, #1, MUL VL]
mova z31.d,p0/m,za2v.d[w12,1]
add x0,x0,x8
mova z8.d,p0/m,za3v.d[w12,1]
fmla z26.d,p0/m,z24.d,z21.d
st1d {z26.d}, p0, [x3]
fmul z30.d,z30.d,z20.d
sub x3,x3,x8
ld1d {z9.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x16
fmla z30.d,p0/m,z25.d,z21.d
fmul z9.d,z9.d,z20.d
st1d {z30.d}, p0, [x3, #1, MUL VL]
fmla z9.d,p0/m,z27.d,z21.d
add x3,x3,x8
ld1d {z10.d}, p0/z, [x0]
st1d {z9.d}, p0, [x3, #1, MUL VL]
add x0,x0,x8
fmul z10.d,z10.d,z20.d
add x3,x3,x16
ld1d {z11.d}, p0/z, [x0]
fmla z10.d,p0/m,z28.d,z21.d
st1d {z10.d}, p0, [x3]
sub x0,x0,x8
fmul z11.d,z11.d,z20.d
add x3,x3,x8
ld1d {z12.d}, p0/z, [x0, #1, MUL VL]
fmla z11.d,p0/m,z29.d,z21.d
st1d {z11.d}, p0, [x3]
add x0,x0,x8
fmul z12.d,z12.d,z20.d
sub x3,x3,x8
ld1d {z13.d}, p0/z, [x0, #1, MUL VL]
fmla z12.d,p0/m,z31.d,z21.d
st1d {z12.d}, p0, [x3, #1, MUL VL]
add x0,x0,x16
fmul z13.d,z13.d,z20.d
add x3,x3,x8
fmla z13.d,p0/m,z8.d,z21.d
st1d {z13.d}, p0, [x3, #1, MUL VL]
add x3,x3,x16
add x12,x12,#2
cbnz x1,.ukr6_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
ld1d {z22.d}, p0/z, [x0]
sub x3,x3,x8
fmul z22.d,z22.d,z20.d
ld1d {z23.d}, p0/z, [x0, x23, lsl #3]
mov x3,x0
fmul z23.d,z23.d,z20.d
fmla z22.d,p0/m,z0.d,z21.d
add x0,x0,x6, LSL #1
st1d {z22.d}, p0, [x3]
fmla z23.d,p0/m,z1.d,z21.d
ld1d {z0.d}, p0/z, [x0]
st1d {z23.d}, p0, [x3, x23, lsl #3]
fmul z0.d,z0.d,z20.d
mov x3,x0
ld1d {z1.d}, p0/z, [x0, x23, lsl #3]
add x0,x0,x6, LSL #1
fmul z1.d,z1.d,z20.d
fmla z0.d,p0/m,z2.d,z21.d
ld1d {z2.d}, p0/z, [x0]
fmla z1.d,p0/m,z3.d,z21.d
fmul z2.d,z2.d,z20.d
ld1d {z3.d}, p0/z, [x0, x23, lsl #3]
st1d {z0.d}, p0, [x3]
fmul z3.d,z3.d,z20.d
fmla z2.d,p0/m,z4.d,z21.d
st1d {z1.d}, p0, [x3, x23, lsl #3]
mov x3,x0
fmla z3.d,p0/m,z5.d,z21.d
st1d {z2.d}, p0, [x3]
sub x0,x0,x6, LSL #2
st1d {z3.d}, p0, [x3, x23, lsl #3]
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmul z0.d,z0.d,z20.d
add x0,x0,x6
fmla z0.d,p0/m,z6.d,z21.d
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
st1d {z0.d}, p0, [x3, #1, MUL VL]
add x0,x0,x6
fmul z1.d,z1.d,z20.d
add x3,x3,x6
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
fmla z1.d,p0/m,z7.d,z21.d
st1d {z1.d}, p0, [x3, #1, MUL VL]
add x0,x0,x6
fmul z0.d,z0.d,z20.d
add x3,x3,x6
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
fmla z0.d,p0/m,z16.d,z21.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
add x0,x0,x6
fmul z1.d,z1.d,z20.d
add x3,x3,x6
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
fmla z1.d,p0/m,z17.d,z21.d
st1d {z1.d}, p0, [x3, #1, MUL VL]
add x0,x0,x6
fmul z0.d,z0.d,z20.d
add x3,x3,x6
ld1d {z1.d}, p0/z, [x0, #1, MUL VL]
fmla z0.d,p0/m,z18.d,z21.d
st1d {z0.d}, p0, [x3, #1, MUL VL]
fmul z1.d,z1.d,z20.d
add x3,x3,x6
fmla z1.d,p0/m,z19.d,z21.d
st1d {z1.d}, p0, [x3, #1, MUL VL]
.ukr0_cases_end:
smstop
ldr x19, [sp]
.cfi_restore x19
ldr x20, [sp, #8]
.cfi_restore x20
ldr x21, [sp, #16]
.cfi_restore x21
ldr x22, [sp, #24]
.cfi_restore x22
ldr x23, [sp, #32]
.cfi_restore x23
ldr x24, [sp, #40]
.cfi_restore x24
ldr x25, [sp, #48]
.cfi_restore x25
ldr d8, [sp, #56]
.cfi_restore d8
ldr d9, [sp, #64]
.cfi_restore d9
ldr d10, [sp, #72]
.cfi_restore d10
ldr d11, [sp, #80]
.cfi_restore d11
ldr d12, [sp, #88]
.cfi_restore d12
ldr d13, [sp, #96]
.cfi_restore d13
ldr d14, [sp, #104]
.cfi_restore d14
ldr d15, [sp, #112]
.cfi_restore d15
add sp,sp,#128
.cfi_adjust_cfa_offset -128
ret
.cfi_endproc
.size bli_dgemm_ukrgen_sme_sf_2vx2v_2vx6_asm, .-bli_dgemm_ukrgen_sme_sf_2vx2v_2vx6_asm
.section .note.GNU-stack,"",%progbits


### bli_dgemm_ukrgen_sme_sf_2vx2v_2vx1
.text
.global bli_dgemm_ukrgen_sme_sf_2vx2v_2vx1_asm
.type bli_dgemm_ukrgen_sme_sf_2vx2v_2vx1_asm, %function
bli_dgemm_ukrgen_sme_sf_2vx2v_2vx1_asm:
.cfi_startproc
add sp,sp,#-128
.cfi_adjust_cfa_offset 128
str x19, [sp]
.cfi_rel_offset x19, 0
str x20, [sp, #8]
.cfi_rel_offset x20, 8
str x21, [sp, #16]
.cfi_rel_offset x21, 16
str x22, [sp, #24]
.cfi_rel_offset x22, 24
str x23, [sp, #32]
.cfi_rel_offset x23, 32
str x24, [sp, #40]
.cfi_rel_offset x24, 40
str x25, [sp, #48]
.cfi_rel_offset x25, 48
str d8, [sp, #56]
.cfi_rel_offset d8, 56
str d9, [sp, #64]
.cfi_rel_offset d9, 64
str d10, [sp, #72]
.cfi_rel_offset d10, 72
str d11, [sp, #80]
.cfi_rel_offset d11, 80
str d12, [sp, #88]
.cfi_rel_offset d12, 88
str d13, [sp, #96]
.cfi_rel_offset d13, 96
str d14, [sp, #104]
.cfi_rel_offset d14, 104
str d15, [sp, #112]
.cfi_rel_offset d15, 112
# x0 = k
# x1 = base(A)
# x2 = base(B)
# x3 = base(C)
# x4 = base(alpha)
# x5 = base(beta)
# x6 = stride(C,n)
smstart
ptrue p0.d
cntd x7
mul x8,x7,x6
mov x9,#-8
decb x9, ALL, MUL #2
mov x10,#-16
decb x10, ALL, MUL #4
mov x11,#-8
decb x11, ALL, MUL #4
mov x16,#-24
decb x16, ALL, MUL #8
mov x17,x6
decb x17, ALL, MUL #1
sub x17,x17,x8
mov x19,x6
sub x19,x19,x8
mov x20,#8
incb x20, ALL, MUL #2
mov x21,#16
incb x21, ALL, MUL #4
mov x22,#32
incb x22, ALL, MUL #8
mov x23,#0
incb x23, ALL, MUL #1
sub x23,x23,x8
and x24,x0,#3
lsr x0,x0,#2
zero {za0.d}
zero {za1.d}
zero {za2.d}
zero {za3.d}
dup z0.d,#0
dup z1.d,#0
cbz x0,.ukr7_done
ld1d {z2.d}, p0/z, [x2]
ld1d {z3.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x20
ld1d {z4.d}, p0/z, [x1]
ld1d {z5.d}, p0/z, [x2]
ld1d {z6.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,#-8
ld1d {z7.d}, p0/z, [x1, #1, MUL VL]
ld1rd {z16.d}, p0/z, [x2]
add x2,x2,x20
ld1d {z17.d}, p0/z, [x1, #2, MUL VL]
ld1rd {z18.d}, p0/z, [x2]
add x2,x2,x20
ld1d {z19.d}, p0/z, [x1, #3, MUL VL]
ld1rd {z20.d}, p0/z, [x2]
incb x1, ALL, MUL #4
add x2,x2,x20
ld1rd {z21.d}, p0/z, [x2]
add x2,x2,x16
add x2,x2,x21
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.d,p0/m,p0/m,z4.d,z2.d
fmopa za1.d,p0/m,p0/m,z4.d,z3.d
fmla z0.d,p0/m,z4.d,z16.d
fmla z1.d,p0/m,z7.d,z16.d
fmopa za2.d,p0/m,p0/m,z7.d,z2.d
fmopa za3.d,p0/m,p0/m,z7.d,z3.d
fmla z0.d,p0/m,z17.d,z18.d
fmla z1.d,p0/m,z19.d,z18.d
ld1d {z22.d}, p0/z, [x2]
fmopa za0.d,p0/m,p0/m,z17.d,z5.d
fmopa za1.d,p0/m,p0/m,z17.d,z6.d
ld1d {z23.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x20
ld1d {z24.d}, p0/z, [x1]
fmopa za2.d,p0/m,p0/m,z19.d,z5.d
fmopa za3.d,p0/m,p0/m,z19.d,z6.d
fmla z0.d,p0/m,z24.d,z20.d
ld1d {z25.d}, p0/z, [x2]
ld1d {z26.d}, p0/z, [x2, #1, MUL VL]
fmopa za0.d,p0/m,p0/m,z24.d,z22.d
fmopa za1.d,p0/m,p0/m,z24.d,z23.d
add x2,x2,x20
ld1d {z27.d}, p0/z, [x1, #1, MUL VL]
fmla z1.d,p0/m,z27.d,z20.d
ld1d {z2.d}, p0/z, [x2]
fmopa za2.d,p0/m,p0/m,z27.d,z22.d
fmopa za3.d,p0/m,p0/m,z27.d,z23.d
ld1d {z3.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x20
ld1d {z28.d}, p0/z, [x1, #2, MUL VL]
fmla z0.d,p0/m,z28.d,z21.d
fmopa za0.d,p0/m,p0/m,z28.d,z25.d
fmopa za1.d,p0/m,p0/m,z28.d,z26.d
ld1d {z5.d}, p0/z, [x2]
ld1d {z6.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,#-8
ld1d {z29.d}, p0/z, [x1, #3, MUL VL]
fmla z1.d,p0/m,z29.d,z21.d
fmopa za2.d,p0/m,p0/m,z29.d,z25.d
fmopa za3.d,p0/m,p0/m,z29.d,z26.d
ld1rd {z16.d}, p0/z, [x2]
add x2,x2,x20
ld1d {z4.d}, p0/z, [x1, #4, MUL VL]
ld1rd {z18.d}, p0/z, [x2]
add x2,x2,x20
ld1d {z7.d}, p0/z, [x1, #5, MUL VL]
ld1rd {z20.d}, p0/z, [x2]
add x2,x2,x20
ld1d {z17.d}, p0/z, [x1, #6, MUL VL]
ld1d {z19.d}, p0/z, [x1, #7, MUL VL]
ld1rd {z21.d}, p0/z, [x2]
incb x1, ALL, MUL #8
add x2,x2,x11
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.d,p0/m,p0/m,z4.d,z2.d
fmopa za1.d,p0/m,p0/m,z4.d,z3.d
fmla z0.d,p0/m,z4.d,z16.d
fmla z1.d,p0/m,z7.d,z16.d
fmopa za2.d,p0/m,p0/m,z7.d,z2.d
fmopa za3.d,p0/m,p0/m,z7.d,z3.d
fmla z0.d,p0/m,z17.d,z18.d
fmla z1.d,p0/m,z19.d,z18.d
ld1d {z22.d}, p0/z, [x2]
fmopa za0.d,p0/m,p0/m,z17.d,z5.d
fmopa za1.d,p0/m,p0/m,z17.d,z6.d
ld1d {z23.d}, p0/z, [x2, #1, MUL VL]
add x2,x2,x20
ld1d {z24.d}, p0/z, [x1]
fmopa za2.d,p0/m,p0/m,z19.d,z5.d
fmopa za3.d,p0/m,p0/m,z19.d,z6.d
fmla z0.d,p0/m,z24.d,z20.d
ld1d {z25.d}, p0/z, [x2]
ld1d {z26.d}, p0/z, [x2, #1, MUL VL]
fmopa za0.d,p0/m,p0/m,z24.d,z22.d
fmopa za1.d,p0/m,p0/m,z24.d,z23.d
ld1d {z27.d}, p0/z, [x1, #1, MUL VL]
add x2,x2,x9
fmla z1.d,p0/m,z27.d,z20.d
ld1d {z28.d}, p0/z, [x1, #2, MUL VL]
add x2,x2,x22
fmopa za2.d,p0/m,p0/m,z27.d,z22.d
fmopa za3.d,p0/m,p0/m,z27.d,z23.d
fmla z0.d,p0/m,z28.d,z21.d
ld1d {z29.d}, p0/z, [x1, #3, MUL VL]
incb x1, ALL, MUL #4
fmopa za0.d,p0/m,p0/m,z28.d,z25.d
fmopa za1.d,p0/m,p0/m,z28.d,z26.d
fmla z1.d,p0/m,z29.d,z21.d
add x2,x2,x10
fmopa za2.d,p0/m,p0/m,z29.d,z25.d
fmopa za3.d,p0/m,p0/m,z29.d,z26.d
.ukr7_done:
cbz x24,.ukr7_taildone
.ukr7_tail:
add x24,x24,#-1
ld1d {z2.d}, p0/z, [x2]
ld1d {z3.d}, p0/z, [x2, #1, MUL VL]
incb x2, ALL, MUL #2
ld1d {z4.d}, p0/z, [x1]
fmopa za0.d,p0/m,p0/m,z4.d,z2.d
fmopa za1.d,p0/m,p0/m,z4.d,z3.d
ld1d {z7.d}, p0/z, [x1, #1, MUL VL]
fmopa za2.d,p0/m,p0/m,z7.d,z2.d
fmopa za3.d,p0/m,p0/m,z7.d,z3.d
ld1rd {z16.d}, p0/z, [x2]
fmla z0.d,p0/m,z4.d,z16.d
fmla z1.d,p0/m,z7.d,z16.d
decb x2, ALL, MUL #2
incb x1, ALL, MUL #2
add x2,x2,#8
incb x2, ALL, MUL #2
cbnz x24,.ukr7_tail
.ukr7_taildone:
ldr d2, [x5]
fmov d3,xzr
fcmp d2,d3
b.ne .ukr0_try0
ldr d2, [x4]
mov x0,#4607182418800017408
fmov d3,x0
fcmp d2,d3
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr d2, [x5]
mov x0,#4607182418800017408
fmov d3,x0
fcmp d2,d3
b.ne .ukr0_try2
ldr d2, [x4]
mov x0,#4607182418800017408
fmov d3,x0
fcmp d2,d3
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr d2, [x4]
mov x0,#4607182418800017408
fmov d3,x0
fcmp d2,d3
b.ne .ukr0_try4
b .ukr0_case4
.ukr0_try4:
b .ukr0_case5
b .ukr0_cases_end
.ukr0_case0:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr1_slices:
add x1,x1,#-2
st1d {za0v.d[w12, 0]}, p0, [x0]
add x0,x0,x8
st1d {za1v.d[w12, 0]}, p0, [x0]
add x0,x0,x23
st1d {za2v.d[w12, 0]}, p0, [x0]
add x0,x0,x8
st1d {za3v.d[w12, 0]}, p0, [x0]
add x0,x0,x17
st1d {za0v.d[w12, 1]}, p0, [x0]
add x0,x0,x8
st1d {za1v.d[w12, 1]}, p0, [x0]
add x0,x0,x23
st1d {za2v.d[w12, 1]}, p0, [x0]
add x0,x0,x8
st1d {za3v.d[w12, 1]}, p0, [x0]
add x0,x0,x17
add x12,x12,#2
cbnz x1,.ukr1_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1d {z0.d}, p0, [x0]
st1d {z1.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
ld1rd {z2.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
fmul z3.d,z0.d,z2.d
fmul z0.d,z1.d,z2.d
.ukr2_slices:
add x1,x1,#-2
mova z1.d,p0/m,za0v.d[w12,0]
mova z4.d,p0/m,za1v.d[w12,0]
fmul z5.d,z1.d,z2.d
fmul z6.d,z4.d,z2.d
st1d {z5.d}, p0, [x0]
mova z7.d,p0/m,za2v.d[w12,0]
mova z16.d,p0/m,za3v.d[w12,0]
fmul z17.d,z7.d,z2.d
fmul z18.d,z16.d,z2.d
add x0,x0,x8
st1d {z6.d}, p0, [x0]
mova z19.d,p0/m,za0v.d[w12,1]
mova z20.d,p0/m,za1v.d[w12,1]
fmul z21.d,z19.d,z2.d
fmul z22.d,z20.d,z2.d
sub x0,x0,x8
st1d {z17.d}, p0, [x0, #1, MUL VL]
mova z23.d,p0/m,za2v.d[w12,1]
mova z24.d,p0/m,za3v.d[w12,1]
fmul z25.d,z23.d,z2.d
fmul z26.d,z24.d,z2.d
add x0,x0,x8
st1d {z18.d}, p0, [x0, #1, MUL VL]
add x0,x0,x19
st1d {z21.d}, p0, [x0]
add x0,x0,x8
st1d {z22.d}, p0, [x0]
sub x0,x0,x8
st1d {z25.d}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1d {z26.d}, p0, [x0, #1, MUL VL]
add x0,x0,x19
add x12,x12,#2
cbnz x1,.ukr2_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1d {z3.d}, p0, [x0]
st1d {z0.d}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-2
mova z2.d,p0/m,za0v.d[w12,0]
ld1d {z3.d}, p0/z, [x0]
mova z4.d,p0/m,za1v.d[w12,0]
fadd z3.d,z2.d,z3.d
add x0,x0,x8
mova z5.d,p0/m,za2v.d[w12,0]
st1d {z3.d}, p0, [x3]
mova z6.d,p0/m,za3v.d[w12,0]
mova z7.d,p0/m,za0v.d[w12,1]
ld1d {z16.d}, p0/z, [x0]
add x3,x3,x8
mova z17.d,p0/m,za1v.d[w12,1]
mova z18.d,p0/m,za2v.d[w12,1]
fadd z16.d,z4.d,z16.d
sub x0,x0,x8
mova z19.d,p0/m,za3v.d[w12,1]
st1d {z16.d}, p0, [x3]
ld1d {z20.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fadd z20.d,z5.d,z20.d
add x0,x0,x8
st1d {z20.d}, p0, [x3, #1, MUL VL]
ld1d {z21.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z21.d,z6.d,z21.d
add x0,x0,x19
st1d {z21.d}, p0, [x3, #1, MUL VL]
ld1d {z22.d}, p0/z, [x0]
add x3,x3,x19
fadd z22.d,z7.d,z22.d
add x0,x0,x8
st1d {z22.d}, p0, [x3]
ld1d {z23.d}, p0/z, [x0]
add x3,x3,x8
fadd z23.d,z17.d,z23.d
sub x0,x0,x8
st1d {z23.d}, p0, [x3]
ld1d {z24.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fadd z24.d,z18.d,z24.d
add x0,x0,x8
st1d {z24.d}, p0, [x3, #1, MUL VL]
ld1d {z25.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z25.d,z19.d,z25.d
add x0,x0,x19
st1d {z25.d}, p0, [x3, #1, MUL VL]
add x3,x3,x19
add x12,x12,#2
cbnz x1,.ukr3_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
sub x3,x3,x8
ld1d {z2.d}, p0/z, [x0]
fadd z2.d,z0.d,z2.d
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fadd z0.d,z1.d,z0.d
st1d {z2.d}, p0, [x3]
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
ld1rd {z2.d}, p0/z, [x4]
mov x1,x7
mov x12,#0
.ukr4_slices:
add x1,x1,#-2
mova z3.d,p0/m,za0v.d[w12,0]
ld1d {z4.d}, p0/z, [x0]
mova z5.d,p0/m,za1v.d[w12,0]
fmla z4.d,p0/m,z3.d,z2.d
add x0,x0,x8
mova z6.d,p0/m,za2v.d[w12,0]
st1d {z4.d}, p0, [x3]
mova z7.d,p0/m,za3v.d[w12,0]
mova z16.d,p0/m,za0v.d[w12,1]
ld1d {z17.d}, p0/z, [x0]
add x3,x3,x8
mova z18.d,p0/m,za1v.d[w12,1]
mova z19.d,p0/m,za2v.d[w12,1]
fmla z17.d,p0/m,z5.d,z2.d
sub x0,x0,x8
mova z20.d,p0/m,za3v.d[w12,1]
st1d {z17.d}, p0, [x3]
ld1d {z21.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fmla z21.d,p0/m,z6.d,z2.d
add x0,x0,x8
st1d {z21.d}, p0, [x3, #1, MUL VL]
ld1d {z22.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z22.d,p0/m,z7.d,z2.d
add x0,x0,x19
st1d {z22.d}, p0, [x3, #1, MUL VL]
ld1d {z23.d}, p0/z, [x0]
add x3,x3,x19
fmla z23.d,p0/m,z16.d,z2.d
add x0,x0,x8
st1d {z23.d}, p0, [x3]
ld1d {z24.d}, p0/z, [x0]
add x3,x3,x8
fmla z24.d,p0/m,z18.d,z2.d
sub x0,x0,x8
st1d {z24.d}, p0, [x3]
ld1d {z25.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fmla z25.d,p0/m,z19.d,z2.d
add x0,x0,x8
st1d {z25.d}, p0, [x3, #1, MUL VL]
ld1d {z26.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z26.d,p0/m,z20.d,z2.d
add x0,x0,x19
st1d {z26.d}, p0, [x3, #1, MUL VL]
add x3,x3,x19
add x12,x12,#2
cbnz x1,.ukr4_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
sub x3,x3,x8
ld1d {z3.d}, p0/z, [x0]
fmla z3.d,p0/m,z0.d,z2.d
ld1d {z0.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmla z0.d,p0/m,z1.d,z2.d
st1d {z3.d}, p0, [x3]
st1d {z0.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
ld1rd {z2.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
.ukr5_slices:
add x1,x1,#-2
mova z3.d,p0/m,za0v.d[w12,0]
ld1d {z4.d}, p0/z, [x0]
mova z5.d,p0/m,za1v.d[w12,0]
fmla z3.d,p0/m,z4.d,z2.d
add x0,x0,x8
mova z6.d,p0/m,za2v.d[w12,0]
st1d {z3.d}, p0, [x3]
mova z7.d,p0/m,za3v.d[w12,0]
mova za0v.d[w12,0],p0/m,z3.d
ld1d {z16.d}, p0/z, [x0]
add x3,x3,x8
mova z17.d,p0/m,za0v.d[w12,1]
fmla z5.d,p0/m,z16.d,z2.d
sub x0,x0,x8
st1d {z5.d}, p0, [x3]
mova za1v.d[w12,0],p0/m,z5.d
ld1d {z18.d}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
mova z19.d,p0/m,za1v.d[w12,1]
fmla z6.d,p0/m,z18.d,z2.d
add x0,x0,x8
st1d {z6.d}, p0, [x3, #1, MUL VL]
mova za2v.d[w12,0],p0/m,z6.d
ld1d {z20.d}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
mova z21.d,p0/m,za2v.d[w12,1]
fmla z7.d,p0/m,z20.d,z2.d
add x0,x0,x19
st1d {z7.d}, p0, [x3, #1, MUL VL]
mova za3v.d[w12,0],p0/m,z7.d
ld1d {z22.d}, p0/z, [x0]
add x3,x3,x19
mova z23.d,p0/m,za3v.d[w12,1]
fmla z17.d,p0/m,z22.d,z2.d
add x0,x0,x8
ld1d {z24.d}, p0/z, [x0]
mova za0v.d[w12,1],p0/m,z17.d
fmla z19.d,p0/m,z24.d,z2.d
st1d {z17.d}, p0, [x3]
sub x0,x0,x8
add x3,x3,x8
ld1d {z25.d}, p0/z, [x0, #1, MUL VL]
mova za1v.d[w12,1],p0/m,z19.d
fmla z21.d,p0/m,z25.d,z2.d
st1d {z19.d}, p0, [x3]
add x0,x0,x8
sub x3,x3,x8
ld1d {z26.d}, p0/z, [x0, #1, MUL VL]
mova za2v.d[w12,1],p0/m,z21.d
fmla z23.d,p0/m,z26.d,z2.d
st1d {z21.d}, p0, [x3, #1, MUL VL]
add x0,x0,x19
add x3,x3,x8
mova za3v.d[w12,1],p0/m,z23.d
st1d {z23.d}, p0, [x3, #1, MUL VL]
add x3,x3,x19
add x12,x12,#2
cbnz x1,.ukr5_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
sub x3,x3,x8
ld1d {z3.d}, p0/z, [x0]
fmla z0.d,p0/m,z3.d,z2.d
ld1d {z3.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmla z1.d,p0/m,z3.d,z2.d
st1d {z0.d}, p0, [x3]
st1d {z1.d}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
ld1rd {z2.d}, p0/z, [x5]
mov x1,x7
mov x12,#0
ld1rd {z3.d}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-2
ld1d {z4.d}, p0/z, [x0]
mova z5.d,p0/m,za0v.d[w12,0]
mova z6.d,p0/m,za1v.d[w12,0]
fmul z4.d,z4.d,z2.d
add x0,x0,x8
mova z7.d,p0/m,za2v.d[w12,0]
fmla z4.d,p0/m,z5.d,z3.d
ld1d {z16.d}, p0/z, [x0]
mova z17.d,p0/m,za3v.d[w12,0]
st1d {z4.d}, p0, [x3]
sub x0,x0,x8
mova z18.d,p0/m,za0v.d[w12,1]
mova z19.d,p0/m,za1v.d[w12,1]
fmul z16.d,z16.d,z2.d
add x3,x3,x8
ld1d {z20.d}, p0/z, [x0, #1, MUL VL]
mova z21.d,p0/m,za2v.d[w12,1]
add x0,x0,x8
mova z22.d,p0/m,za3v.d[w12,1]
fmla z16.d,p0/m,z6.d,z3.d
st1d {z16.d}, p0, [x3]
fmul z20.d,z20.d,z2.d
sub x3,x3,x8
ld1d {z23.d}, p0/z, [x0, #1, MUL VL]
add x0,x0,x19
fmla z20.d,p0/m,z7.d,z3.d
fmul z23.d,z23.d,z2.d
st1d {z20.d}, p0, [x3, #1, MUL VL]
fmla z23.d,p0/m,z17.d,z3.d
add x3,x3,x8
ld1d {z24.d}, p0/z, [x0]
st1d {z23.d}, p0, [x3, #1, MUL VL]
add x0,x0,x8
fmul z24.d,z24.d,z2.d
add x3,x3,x19
ld1d {z25.d}, p0/z, [x0]
fmla z24.d,p0/m,z18.d,z3.d
st1d {z24.d}, p0, [x3]
sub x0,x0,x8
fmul z25.d,z25.d,z2.d
add x3,x3,x8
ld1d {z26.d}, p0/z, [x0, #1, MUL VL]
fmla z25.d,p0/m,z19.d,z3.d
st1d {z25.d}, p0, [x3]
add x0,x0,x8
fmul z26.d,z26.d,z2.d
sub x3,x3,x8
ld1d {z27.d}, p0/z, [x0, #1, MUL VL]
fmla z26.d,p0/m,z21.d,z3.d
st1d {z26.d}, p0, [x3, #1, MUL VL]
add x0,x0,x19
fmul z27.d,z27.d,z2.d
add x3,x3,x8
fmla z27.d,p0/m,z22.d,z3.d
st1d {z27.d}, p0, [x3, #1, MUL VL]
add x3,x3,x19
add x12,x12,#2
cbnz x1,.ukr6_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
ld1d {z4.d}, p0/z, [x0]
sub x3,x3,x8
fmul z4.d,z4.d,z2.d
ld1d {z5.d}, p0/z, [x0, #1, MUL VL]
mov x3,x0
fmul z5.d,z5.d,z2.d
fmla z4.d,p0/m,z0.d,z3.d
st1d {z4.d}, p0, [x3]
fmla z5.d,p0/m,z1.d,z3.d
st1d {z5.d}, p0, [x3, #1, MUL VL]
.ukr0_cases_end:
smstop
ldr x19, [sp]
.cfi_restore x19
ldr x20, [sp, #8]
.cfi_restore x20
ldr x21, [sp, #16]
.cfi_restore x21
ldr x22, [sp, #24]
.cfi_restore x22
ldr x23, [sp, #32]
.cfi_restore x23
ldr x24, [sp, #40]
.cfi_restore x24
ldr x25, [sp, #48]
.cfi_restore x25
ldr d8, [sp, #56]
.cfi_restore d8
ldr d9, [sp, #64]
.cfi_restore d9
ldr d10, [sp, #72]
.cfi_restore d10
ldr d11, [sp, #80]
.cfi_restore d11
ldr d12, [sp, #88]
.cfi_restore d12
ldr d13, [sp, #96]
.cfi_restore d13
ldr d14, [sp, #104]
.cfi_restore d14
ldr d15, [sp, #112]
.cfi_restore d15
add sp,sp,#128
.cfi_adjust_cfa_offset -128
ret
.cfi_endproc
.size bli_dgemm_ukrgen_sme_sf_2vx2v_2vx1_asm, .-bli_dgemm_ukrgen_sme_sf_2vx2v_2vx1_asm
.section .note.GNU-stack,"",%progbits
