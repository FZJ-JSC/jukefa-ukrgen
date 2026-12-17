### bli_sgemm_ukrgen_sme_sf_1vx2v_1x2v
.text
.global bli_sgemm_ukrgen_sme_sf_1vx2v_1x2v_asm
.type bli_sgemm_ukrgen_sme_sf_1vx2v_1x2v_asm, %function
bli_sgemm_ukrgen_sme_sf_1vx2v_1x2v_asm:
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
# x6 = stride(C,m)
smstart
ptrue p0.s
cntw x7
mul x8,x7,x6
mov x9,#-12
decb x9, ALL, MUL #4
mov x10,#-16
decb x10, ALL, MUL #4
mov x11,x6
decb x11, ALL, MUL #1
mov x16,#-12
decb x16, ALL, MUL #2
mov x17,#16
incb x17, ALL, MUL #4
mov x19,#4
incb x19, ALL, MUL #1
and x20,x0,#3
lsr x0,x0,#2
zero {za0.s}
zero {za1.s}
dup z0.s,#0
dup z1.s,#0
cbz x0,.ukr7_done
ld1w {z2.s}, p0/z, [x1]
add x1,x1,x19
ld1w {z3.s}, p0/z, [x2]
ld1w {z4.s}, p0/z, [x1]
add x1,x1,x19
ld1w {z5.s}, p0/z, [x2, #1, MUL VL]
ld1w {z6.s}, p0/z, [x1]
add x1,x1,x19
ld1w {z7.s}, p0/z, [x2, #2, MUL VL]
ld1w {z16.s}, p0/z, [x1]
add x1,x1,x16
ld1w {z17.s}, p0/z, [x2, #3, MUL VL]
ld1rw {z18.s}, p0/z, [x1]
incb x2, ALL, MUL #4
add x1,x1,x19
ld1rw {z19.s}, p0/z, [x1]
add x1,x1,x19
ld1rw {z20.s}, p0/z, [x1]
add x1,x1,x19
ld1rw {z21.s}, p0/z, [x1]
add x1,x1,x9
add x1,x1,x17
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.s,p0/m,p0/m,z2.s,z3.s
fmopa za1.s,p0/m,p0/m,z2.s,z5.s
fmla z0.s,p0/m,z3.s,z18.s
fmla z1.s,p0/m,z5.s,z18.s
fmopa za0.s,p0/m,p0/m,z4.s,z7.s
fmopa za1.s,p0/m,p0/m,z4.s,z17.s
fmla z0.s,p0/m,z7.s,z19.s
fmla z1.s,p0/m,z17.s,z19.s
ld1w {z2.s}, p0/z, [x1]
add x1,x1,x19
ld1w {z22.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z6.s,z22.s
fmla z0.s,p0/m,z22.s,z20.s
ld1w {z23.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z6.s,z23.s
fmla z1.s,p0/m,z23.s,z20.s
ld1w {z4.s}, p0/z, [x1]
add x1,x1,x19
ld1w {z24.s}, p0/z, [x2, #2, MUL VL]
fmopa za0.s,p0/m,p0/m,z16.s,z24.s
fmla z0.s,p0/m,z24.s,z21.s
ld1w {z25.s}, p0/z, [x2, #3, MUL VL]
ld1w {z6.s}, p0/z, [x1]
fmopa za1.s,p0/m,p0/m,z16.s,z25.s
fmla z1.s,p0/m,z25.s,z21.s
add x1,x1,x19
ld1w {z3.s}, p0/z, [x2, #4, MUL VL]
ld1w {z16.s}, p0/z, [x1]
add x1,x1,x16
ld1w {z5.s}, p0/z, [x2, #5, MUL VL]
ld1rw {z18.s}, p0/z, [x1]
add x1,x1,x19
ld1w {z7.s}, p0/z, [x2, #6, MUL VL]
ld1rw {z19.s}, p0/z, [x1]
add x1,x1,x19
ld1w {z17.s}, p0/z, [x2, #7, MUL VL]
ld1rw {z20.s}, p0/z, [x1]
incb x2, ALL, MUL #8
add x1,x1,x19
ld1rw {z21.s}, p0/z, [x1]
add x1,x1,#4
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.s,p0/m,p0/m,z2.s,z3.s
fmopa za1.s,p0/m,p0/m,z2.s,z5.s
fmla z0.s,p0/m,z3.s,z18.s
fmla z1.s,p0/m,z5.s,z18.s
fmopa za0.s,p0/m,p0/m,z4.s,z7.s
fmopa za1.s,p0/m,p0/m,z4.s,z17.s
fmla z0.s,p0/m,z7.s,z19.s
fmla z1.s,p0/m,z17.s,z19.s
ld1w {z22.s}, p0/z, [x2]
add x1,x1,x17
fmopa za0.s,p0/m,p0/m,z6.s,z22.s
fmla z0.s,p0/m,z22.s,z20.s
ld1w {z23.s}, p0/z, [x2, #1, MUL VL]
add x1,x1,x10
ld1w {z24.s}, p0/z, [x2, #2, MUL VL]
fmopa za1.s,p0/m,p0/m,z6.s,z23.s
fmla z1.s,p0/m,z23.s,z20.s
fmopa za0.s,p0/m,p0/m,z16.s,z24.s
fmla z0.s,p0/m,z24.s,z21.s
ld1w {z25.s}, p0/z, [x2, #3, MUL VL]
fmopa za1.s,p0/m,p0/m,z16.s,z25.s
fmla z1.s,p0/m,z25.s,z21.s
incb x2, ALL, MUL #4
.ukr7_done:
cbz x20,.ukr7_taildone
.ukr7_tail:
add x20,x20,#-1
ld1w {z2.s}, p0/z, [x1]
incb x1, ALL, MUL #1
ld1w {z3.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z2.s,z3.s
ld1w {z5.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z2.s,z5.s
ld1rw {z18.s}, p0/z, [x1]
fmla z0.s,p0/m,z3.s,z18.s
fmla z1.s,p0/m,z5.s,z18.s
decb x1, ALL, MUL #1
add x1,x1,#4
incb x1, ALL, MUL #1
incb x2, ALL, MUL #2
cbnz x20,.ukr7_tail
.ukr7_taildone:
ldr s2, [x5]
fmov s3,wzr
fcmp s2,s3
b.ne .ukr0_try0
ldr s2, [x4]
mov x0,#1065353216
fmov s3,w0
fcmp s2,s3
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr s2, [x5]
mov x0,#1065353216
fmov s3,w0
fcmp s2,s3
b.ne .ukr0_try2
ldr s2, [x4]
mov x0,#1065353216
fmov s3,w0
fcmp s2,s3
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr s2, [x4]
mov x0,#1065353216
fmov s3,w0
fcmp s2,s3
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
add x1,x1,#-4
st1w {za0h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 0]}, p0, [x0]
add x0,x0,x11
st1w {za0h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 1]}, p0, [x0]
add x0,x0,x11
st1w {za0h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 2]}, p0, [x0]
add x0,x0,x11
st1w {za0h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 3]}, p0, [x0]
add x0,x0,x11
add x12,x12,#4
cbnz x1,.ukr1_slices
st1w {z0.s}, p0, [x0]
st1w {z1.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
ld1rw {z2.s}, p0/z, [x4]
mov x1,x7
mov x12,#0
fmul z3.s,z0.s,z2.s
fmul z0.s,z1.s,z2.s
.ukr2_slices:
add x1,x1,#-4
mova z1.s,p0/m,za0h.s[w12,0]
mova z4.s,p0/m,za1h.s[w12,0]
fmul z5.s,z1.s,z2.s
fmul z6.s,z4.s,z2.s
st1w {z5.s}, p0, [x0]
mova z7.s,p0/m,za0h.s[w12,1]
mova z16.s,p0/m,za1h.s[w12,1]
fmul z17.s,z7.s,z2.s
fmul z18.s,z16.s,z2.s
st1w {z6.s}, p0, [x0, #1, MUL VL]
add x0,x0,x6
mova z19.s,p0/m,za0h.s[w12,2]
mova z20.s,p0/m,za1h.s[w12,2]
fmul z21.s,z19.s,z2.s
fmul z22.s,z20.s,z2.s
st1w {z17.s}, p0, [x0]
st1w {z18.s}, p0, [x0, #1, MUL VL]
mova z23.s,p0/m,za0h.s[w12,3]
mova z24.s,p0/m,za1h.s[w12,3]
fmul z25.s,z23.s,z2.s
fmul z26.s,z24.s,z2.s
add x0,x0,x6
st1w {z21.s}, p0, [x0]
st1w {z22.s}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1w {z25.s}, p0, [x0]
st1w {z26.s}, p0, [x0, #1, MUL VL]
add x0,x0,x6
add x12,x12,#4
cbnz x1,.ukr2_slices
sub x0,x0,x8
add x0,x0,x8
st1w {z3.s}, p0, [x0]
st1w {z0.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-4
mova z2.s,p0/m,za0h.s[w12,0]
ld1w {z3.s}, p0/z, [x0]
mova z4.s,p0/m,za1h.s[w12,0]
fadd z3.s,z2.s,z3.s
ld1w {z5.s}, p0/z, [x0, #1, MUL VL]
mova z6.s,p0/m,za0h.s[w12,1]
fadd z5.s,z4.s,z5.s
add x0,x0,x6
st1w {z3.s}, p0, [x3]
mova z7.s,p0/m,za1h.s[w12,1]
st1w {z5.s}, p0, [x3, #1, MUL VL]
mova z16.s,p0/m,za0h.s[w12,2]
mova z17.s,p0/m,za1h.s[w12,2]
ld1w {z18.s}, p0/z, [x0]
add x3,x3,x6
mova z19.s,p0/m,za0h.s[w12,3]
mova z20.s,p0/m,za1h.s[w12,3]
fadd z18.s,z6.s,z18.s
ld1w {z21.s}, p0/z, [x0, #1, MUL VL]
fadd z21.s,z7.s,z21.s
add x0,x0,x6
st1w {z18.s}, p0, [x3]
st1w {z21.s}, p0, [x3, #1, MUL VL]
ld1w {z22.s}, p0/z, [x0]
add x3,x3,x6
fadd z22.s,z16.s,z22.s
ld1w {z23.s}, p0/z, [x0, #1, MUL VL]
fadd z23.s,z17.s,z23.s
add x0,x0,x6
st1w {z22.s}, p0, [x3]
st1w {z23.s}, p0, [x3, #1, MUL VL]
ld1w {z24.s}, p0/z, [x0]
add x3,x3,x6
fadd z24.s,z19.s,z24.s
ld1w {z25.s}, p0/z, [x0, #1, MUL VL]
fadd z25.s,z20.s,z25.s
st1w {z24.s}, p0, [x3]
add x0,x0,x6
st1w {z25.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr3_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1w {z2.s}, p0/z, [x0]
fadd z2.s,z0.s,z2.s
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z0.s,z1.s,z0.s
st1w {z2.s}, p0, [x3]
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
ld1rw {z2.s}, p0/z, [x4]
mov x1,x7
mov x12,#0
.ukr4_slices:
add x1,x1,#-4
mova z3.s,p0/m,za0h.s[w12,0]
ld1w {z4.s}, p0/z, [x0]
mova z5.s,p0/m,za1h.s[w12,0]
fmla z4.s,p0/m,z3.s,z2.s
ld1w {z6.s}, p0/z, [x0, #1, MUL VL]
mova z7.s,p0/m,za0h.s[w12,1]
fmla z6.s,p0/m,z5.s,z2.s
add x0,x0,x6
st1w {z4.s}, p0, [x3]
mova z16.s,p0/m,za1h.s[w12,1]
st1w {z6.s}, p0, [x3, #1, MUL VL]
mova z17.s,p0/m,za0h.s[w12,2]
mova z18.s,p0/m,za1h.s[w12,2]
ld1w {z19.s}, p0/z, [x0]
add x3,x3,x6
mova z20.s,p0/m,za0h.s[w12,3]
mova z21.s,p0/m,za1h.s[w12,3]
fmla z19.s,p0/m,z7.s,z2.s
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
fmla z22.s,p0/m,z16.s,z2.s
add x0,x0,x6
st1w {z19.s}, p0, [x3]
st1w {z22.s}, p0, [x3, #1, MUL VL]
ld1w {z23.s}, p0/z, [x0]
add x3,x3,x6
fmla z23.s,p0/m,z17.s,z2.s
ld1w {z24.s}, p0/z, [x0, #1, MUL VL]
fmla z24.s,p0/m,z18.s,z2.s
add x0,x0,x6
st1w {z23.s}, p0, [x3]
st1w {z24.s}, p0, [x3, #1, MUL VL]
ld1w {z25.s}, p0/z, [x0]
add x3,x3,x6
fmla z25.s,p0/m,z20.s,z2.s
ld1w {z26.s}, p0/z, [x0, #1, MUL VL]
fmla z26.s,p0/m,z21.s,z2.s
st1w {z25.s}, p0, [x3]
add x0,x0,x6
st1w {z26.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr4_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1w {z3.s}, p0/z, [x0]
fmla z3.s,p0/m,z0.s,z2.s
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z0.s,p0/m,z1.s,z2.s
st1w {z3.s}, p0, [x3]
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
ld1rw {z2.s}, p0/z, [x5]
mov x1,x7
mov x12,#0
.ukr5_slices:
add x1,x1,#-4
mova z3.s,p0/m,za0h.s[w12,0]
ld1w {z4.s}, p0/z, [x0]
mova z5.s,p0/m,za1h.s[w12,0]
fmla z3.s,p0/m,z4.s,z2.s
ld1w {z6.s}, p0/z, [x0, #1, MUL VL]
fmla z5.s,p0/m,z6.s,z2.s
mova za0h.s[w12,0],p0/m,z3.s
add x0,x0,x6
st1w {z3.s}, p0, [x3]
mova za1h.s[w12,0],p0/m,z5.s
mova z7.s,p0/m,za0h.s[w12,1]
ld1w {z16.s}, p0/z, [x0]
fmla z7.s,p0/m,z16.s,z2.s
mova z17.s,p0/m,za1h.s[w12,1]
ld1w {z18.s}, p0/z, [x0, #1, MUL VL]
st1w {z5.s}, p0, [x3, #1, MUL VL]
mova za0h.s[w12,1],p0/m,z7.s
add x0,x0,x6
fmla z17.s,p0/m,z18.s,z2.s
mova za1h.s[w12,1],p0/m,z17.s
add x3,x3,x6
mova z19.s,p0/m,za0h.s[w12,2]
ld1w {z20.s}, p0/z, [x0]
fmla z19.s,p0/m,z20.s,z2.s
mova z21.s,p0/m,za1h.s[w12,2]
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
st1w {z7.s}, p0, [x3]
mova za0h.s[w12,2],p0/m,z19.s
add x0,x0,x6
fmla z21.s,p0/m,z22.s,z2.s
st1w {z17.s}, p0, [x3, #1, MUL VL]
mova z23.s,p0/m,za0h.s[w12,3]
add x3,x3,x6
mova za1h.s[w12,2],p0/m,z21.s
ld1w {z24.s}, p0/z, [x0]
fmla z23.s,p0/m,z24.s,z2.s
st1w {z19.s}, p0, [x3]
mova z25.s,p0/m,za1h.s[w12,3]
st1w {z21.s}, p0, [x3, #1, MUL VL]
mova za0h.s[w12,3],p0/m,z23.s
ld1w {z26.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z25.s,p0/m,z26.s,z2.s
st1w {z23.s}, p0, [x3]
add x0,x0,x6
st1w {z25.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,3],p0/m,z25.s
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr5_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1w {z3.s}, p0/z, [x0]
fmla z0.s,p0/m,z3.s,z2.s
ld1w {z3.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z1.s,p0/m,z3.s,z2.s
st1w {z0.s}, p0, [x3]
st1w {z1.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
ld1rw {z2.s}, p0/z, [x5]
mov x1,x7
mov x12,#0
ld1rw {z3.s}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-4
ld1w {z4.s}, p0/z, [x0]
mova z5.s,p0/m,za0h.s[w12,0]
mova z6.s,p0/m,za1h.s[w12,0]
fmul z4.s,z4.s,z2.s
ld1w {z7.s}, p0/z, [x0, #1, MUL VL]
mova z16.s,p0/m,za0h.s[w12,1]
fmul z7.s,z7.s,z2.s
fmla z4.s,p0/m,z5.s,z3.s
add x0,x0,x6
ld1w {z17.s}, p0/z, [x0]
mova z18.s,p0/m,za1h.s[w12,1]
mova z19.s,p0/m,za0h.s[w12,2]
fmla z7.s,p0/m,z6.s,z3.s
fmul z17.s,z17.s,z2.s
ld1w {z20.s}, p0/z, [x0, #1, MUL VL]
st1w {z4.s}, p0, [x3]
add x0,x0,x6
mova z21.s,p0/m,za1h.s[w12,2]
mova z22.s,p0/m,za0h.s[w12,3]
fmul z20.s,z20.s,z2.s
fmla z17.s,p0/m,z16.s,z3.s
st1w {z7.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
ld1w {z23.s}, p0/z, [x0]
mova z24.s,p0/m,za1h.s[w12,3]
fmla z20.s,p0/m,z18.s,z3.s
fmul z23.s,z23.s,z2.s
ld1w {z25.s}, p0/z, [x0, #1, MUL VL]
st1w {z17.s}, p0, [x3]
add x0,x0,x6
fmul z25.s,z25.s,z2.s
fmla z23.s,p0/m,z19.s,z3.s
st1w {z20.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
ld1w {z26.s}, p0/z, [x0]
fmla z25.s,p0/m,z21.s,z3.s
fmul z26.s,z26.s,z2.s
ld1w {z27.s}, p0/z, [x0, #1, MUL VL]
st1w {z23.s}, p0, [x3]
add x0,x0,x6
fmul z27.s,z27.s,z2.s
fmla z26.s,p0/m,z22.s,z3.s
st1w {z25.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
fmla z27.s,p0/m,z24.s,z3.s
st1w {z26.s}, p0, [x3]
st1w {z27.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr6_slices
sub x0,x0,x8
add x0,x0,x8
ld1w {z4.s}, p0/z, [x0]
sub x3,x3,x8
fmul z4.s,z4.s,z2.s
ld1w {z5.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmul z5.s,z5.s,z2.s
fmla z4.s,p0/m,z0.s,z3.s
st1w {z4.s}, p0, [x3]
fmla z5.s,p0/m,z1.s,z3.s
st1w {z5.s}, p0, [x3, #1, MUL VL]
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
.size bli_sgemm_ukrgen_sme_sf_1vx2v_1x2v_asm, .-bli_sgemm_ukrgen_sme_sf_1vx2v_1x2v_asm
.section .note.GNU-stack,"",%progbits


### bli_sgemm_ukrgen_sme_sf_1vx2v_2x2v
.text
.global bli_sgemm_ukrgen_sme_sf_1vx2v_2x2v_asm
.type bli_sgemm_ukrgen_sme_sf_1vx2v_2x2v_asm, %function
bli_sgemm_ukrgen_sme_sf_1vx2v_2x2v_asm:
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
# x6 = stride(C,m)
smstart
ptrue p0.s
cntw x7
mul x8,x7,x6
mov x9,#-16
decb x9, ALL, MUL #3
mov x10,x6
decb x10, ALL, MUL #1
mov x11,#-8
decb x11, ALL, MUL #1
mov x16,#-24
decb x16, ALL, MUL #2
mov x17,#-8
decb x17, ALL, MUL #2
mov x19,#16
incb x19, ALL, MUL #3
mov x20,#32
incb x20, ALL, MUL #4
mov x21,#8
incb x21, ALL, MUL #1
lsr x22,x6,#2
and x23,x0,#3
lsr x0,x0,#2
zero {za0.s}
zero {za1.s}
dup z0.s,#0
dup z1.s,#0
dup z2.s,#0
dup z3.s,#0
cbz x0,.ukr7_done
ld1w {z4.s}, p0/z, [x1]
add x1,x1,x21
ld1w {z5.s}, p0/z, [x2]
ld1w {z6.s}, p0/z, [x1]
add x1,x1,x21
ld1w {z7.s}, p0/z, [x2, #1, MUL VL]
ld1w {z16.s}, p0/z, [x1]
add x1,x1,x21
ld1w {z17.s}, p0/z, [x2, #2, MUL VL]
ld1w {z18.s}, p0/z, [x1]
add x1,x1,x16
ld1w {z19.s}, p0/z, [x2, #3, MUL VL]
ld1rw {z20.s}, p0/z, [x1]
ld1rw {z21.s}, p0/z, [x1, #4]
add x1,x1,x21
ld1rw {z22.s}, p0/z, [x1]
incb x2, ALL, MUL #4
ld1rw {z23.s}, p0/z, [x1, #4]
add x1,x1,x17
add x1,x1,x19
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.s,p0/m,p0/m,z4.s,z5.s
fmopa za1.s,p0/m,p0/m,z4.s,z7.s
fmla z0.s,p0/m,z5.s,z20.s
fmla z1.s,p0/m,z7.s,z20.s
fmopa za0.s,p0/m,p0/m,z6.s,z17.s
fmopa za1.s,p0/m,p0/m,z6.s,z19.s
fmla z2.s,p0/m,z5.s,z21.s
fmla z3.s,p0/m,z7.s,z21.s
ld1rw {z24.s}, p0/z, [x1]
fmla z0.s,p0/m,z17.s,z22.s
fmla z1.s,p0/m,z19.s,z22.s
ld1rw {z25.s}, p0/z, [x1, #4]
add x1,x1,x21
ld1w {z26.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z16.s,z26.s
fmla z2.s,p0/m,z17.s,z23.s
fmla z3.s,p0/m,z19.s,z23.s
ld1rw {z27.s}, p0/z, [x1]
ld1rw {z28.s}, p0/z, [x1, #4]
fmla z0.s,p0/m,z26.s,z24.s
fmla z2.s,p0/m,z26.s,z25.s
add x1,x1,#8
ld1w {z29.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z16.s,z29.s
ld1w {z4.s}, p0/z, [x1]
fmla z1.s,p0/m,z29.s,z24.s
fmla z3.s,p0/m,z29.s,z25.s
add x1,x1,x21
ld1w {z30.s}, p0/z, [x2, #2, MUL VL]
fmopa za0.s,p0/m,p0/m,z18.s,z30.s
ld1w {z6.s}, p0/z, [x1]
fmla z0.s,p0/m,z30.s,z27.s
fmla z2.s,p0/m,z30.s,z28.s
add x1,x1,x21
ld1w {z31.s}, p0/z, [x2, #3, MUL VL]
fmopa za1.s,p0/m,p0/m,z18.s,z31.s
ld1w {z16.s}, p0/z, [x1]
fmla z1.s,p0/m,z31.s,z27.s
fmla z3.s,p0/m,z31.s,z28.s
add x1,x1,x21
ld1w {z5.s}, p0/z, [x2, #4, MUL VL]
ld1w {z18.s}, p0/z, [x1]
add x1,x1,x16
ld1w {z7.s}, p0/z, [x2, #5, MUL VL]
ld1rw {z20.s}, p0/z, [x1]
ld1rw {z21.s}, p0/z, [x1, #4]
add x1,x1,x21
ld1w {z17.s}, p0/z, [x2, #6, MUL VL]
ld1w {z19.s}, p0/z, [x2, #7, MUL VL]
ld1rw {z22.s}, p0/z, [x1]
incb x2, ALL, MUL #8
ld1rw {z23.s}, p0/z, [x1, #4]
add x1,x1,x21
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.s,p0/m,p0/m,z4.s,z5.s
fmopa za1.s,p0/m,p0/m,z4.s,z7.s
fmla z0.s,p0/m,z5.s,z20.s
fmla z1.s,p0/m,z7.s,z20.s
fmla z2.s,p0/m,z5.s,z21.s
fmla z3.s,p0/m,z7.s,z21.s
fmopa za0.s,p0/m,p0/m,z6.s,z17.s
fmopa za1.s,p0/m,p0/m,z6.s,z19.s
ld1rw {z24.s}, p0/z, [x1]
fmla z0.s,p0/m,z17.s,z22.s
fmla z1.s,p0/m,z19.s,z22.s
ld1rw {z25.s}, p0/z, [x1, #4]
add x1,x1,x21
ld1w {z26.s}, p0/z, [x2]
fmla z2.s,p0/m,z17.s,z23.s
fmla z3.s,p0/m,z19.s,z23.s
fmopa za0.s,p0/m,p0/m,z16.s,z26.s
ld1rw {z27.s}, p0/z, [x1]
ld1rw {z28.s}, p0/z, [x1, #4]
fmla z0.s,p0/m,z26.s,z24.s
fmla z2.s,p0/m,z26.s,z25.s
ld1w {z29.s}, p0/z, [x2, #1, MUL VL]
add x1,x1,x11
fmopa za1.s,p0/m,p0/m,z16.s,z29.s
ld1w {z30.s}, p0/z, [x2, #2, MUL VL]
add x1,x1,x20
fmla z1.s,p0/m,z29.s,z24.s
fmla z3.s,p0/m,z29.s,z25.s
fmopa za0.s,p0/m,p0/m,z18.s,z30.s
ld1w {z31.s}, p0/z, [x2, #3, MUL VL]
incb x2, ALL, MUL #4
fmopa za1.s,p0/m,p0/m,z18.s,z31.s
fmla z0.s,p0/m,z30.s,z27.s
fmla z1.s,p0/m,z31.s,z27.s
add x1,x1,x9
fmla z2.s,p0/m,z30.s,z28.s
fmla z3.s,p0/m,z31.s,z28.s
.ukr7_done:
cbz x23,.ukr7_taildone
.ukr7_tail:
add x23,x23,#-1
ld1w {z4.s}, p0/z, [x1]
incb x1, ALL, MUL #1
ld1w {z5.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z4.s,z5.s
ld1w {z7.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z4.s,z7.s
ld1rw {z20.s}, p0/z, [x1]
fmla z0.s,p0/m,z5.s,z20.s
fmla z1.s,p0/m,z7.s,z20.s
ld1rw {z21.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z5.s,z21.s
fmla z3.s,p0/m,z7.s,z21.s
decb x1, ALL, MUL #1
add x1,x1,#8
incb x1, ALL, MUL #1
incb x2, ALL, MUL #2
cbnz x23,.ukr7_tail
.ukr7_taildone:
ldr s4, [x5]
fmov s5,wzr
fcmp s4,s5
b.ne .ukr0_try0
ldr s4, [x4]
mov x0,#1065353216
fmov s5,w0
fcmp s4,s5
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr s4, [x5]
mov x0,#1065353216
fmov s5,w0
fcmp s4,s5
b.ne .ukr0_try2
ldr s4, [x4]
mov x0,#1065353216
fmov s5,w0
fcmp s4,s5
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr s4, [x4]
mov x0,#1065353216
fmov s5,w0
fcmp s4,s5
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
add x1,x1,#-4
st1w {za0h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 0]}, p0, [x0]
add x0,x0,x10
st1w {za0h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 1]}, p0, [x0]
add x0,x0,x10
st1w {za0h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 2]}, p0, [x0]
add x0,x0,x10
st1w {za0h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 3]}, p0, [x0]
add x0,x0,x10
add x12,x12,#4
cbnz x1,.ukr1_slices
st1w {z0.s}, p0, [x0]
st1w {z1.s}, p0, [x0, #1, MUL VL]
st1w {z2.s}, p0, [x0, x22, lsl #2]
add x0,x0,x6
st1w {z3.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
ld1rw {z4.s}, p0/z, [x4]
mov x1,x7
mov x12,#0
fmul z5.s,z0.s,z4.s
fmul z0.s,z1.s,z4.s
.ukr2_slices:
add x1,x1,#-4
mova z1.s,p0/m,za0h.s[w12,0]
mova z6.s,p0/m,za1h.s[w12,0]
fmul z7.s,z1.s,z4.s
fmul z16.s,z6.s,z4.s
st1w {z7.s}, p0, [x0]
mova z17.s,p0/m,za0h.s[w12,1]
mova z18.s,p0/m,za1h.s[w12,1]
fmul z19.s,z17.s,z4.s
fmul z20.s,z18.s,z4.s
st1w {z16.s}, p0, [x0, #1, MUL VL]
add x0,x0,x6
mova z21.s,p0/m,za0h.s[w12,2]
mova z22.s,p0/m,za1h.s[w12,2]
fmul z23.s,z21.s,z4.s
fmul z24.s,z22.s,z4.s
st1w {z19.s}, p0, [x0]
st1w {z20.s}, p0, [x0, #1, MUL VL]
mova z25.s,p0/m,za0h.s[w12,3]
mova z26.s,p0/m,za1h.s[w12,3]
fmul z27.s,z25.s,z4.s
fmul z28.s,z26.s,z4.s
add x0,x0,x6
st1w {z23.s}, p0, [x0]
st1w {z24.s}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1w {z27.s}, p0, [x0]
st1w {z28.s}, p0, [x0, #1, MUL VL]
add x0,x0,x6
add x12,x12,#4
cbnz x1,.ukr2_slices
fmul z1.s,z2.s,z4.s
fmul z2.s,z3.s,z4.s
sub x0,x0,x8
add x0,x0,x8
st1w {z5.s}, p0, [x0]
st1w {z0.s}, p0, [x0, #1, MUL VL]
st1w {z1.s}, p0, [x0, x22, lsl #2]
add x0,x0,x6
st1w {z2.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-4
mova z4.s,p0/m,za0h.s[w12,0]
ld1w {z5.s}, p0/z, [x0]
mova z6.s,p0/m,za1h.s[w12,0]
fadd z5.s,z4.s,z5.s
ld1w {z7.s}, p0/z, [x0, #1, MUL VL]
mova z16.s,p0/m,za0h.s[w12,1]
fadd z7.s,z6.s,z7.s
add x0,x0,x6
st1w {z5.s}, p0, [x3]
mova z17.s,p0/m,za1h.s[w12,1]
st1w {z7.s}, p0, [x3, #1, MUL VL]
mova z18.s,p0/m,za0h.s[w12,2]
mova z19.s,p0/m,za1h.s[w12,2]
ld1w {z20.s}, p0/z, [x0]
add x3,x3,x6
mova z21.s,p0/m,za0h.s[w12,3]
mova z22.s,p0/m,za1h.s[w12,3]
fadd z20.s,z16.s,z20.s
ld1w {z23.s}, p0/z, [x0, #1, MUL VL]
fadd z23.s,z17.s,z23.s
add x0,x0,x6
st1w {z20.s}, p0, [x3]
st1w {z23.s}, p0, [x3, #1, MUL VL]
ld1w {z24.s}, p0/z, [x0]
add x3,x3,x6
fadd z24.s,z18.s,z24.s
ld1w {z25.s}, p0/z, [x0, #1, MUL VL]
fadd z25.s,z19.s,z25.s
add x0,x0,x6
st1w {z24.s}, p0, [x3]
st1w {z25.s}, p0, [x3, #1, MUL VL]
ld1w {z26.s}, p0/z, [x0]
add x3,x3,x6
fadd z26.s,z21.s,z26.s
ld1w {z27.s}, p0/z, [x0, #1, MUL VL]
fadd z27.s,z22.s,z27.s
st1w {z26.s}, p0, [x3]
add x0,x0,x6
st1w {z27.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr3_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1w {z4.s}, p0/z, [x0]
fadd z4.s,z0.s,z4.s
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z0.s,z1.s,z0.s
ld1w {z1.s}, p0/z, [x0, x22, lsl #2]
add x0,x0,x6
st1w {z4.s}, p0, [x3]
fadd z1.s,z2.s,z1.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x22, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.s,z3.s,z0.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
ld1rw {z4.s}, p0/z, [x4]
mov x1,x7
mov x12,#0
.ukr4_slices:
add x1,x1,#-4
mova z5.s,p0/m,za0h.s[w12,0]
ld1w {z6.s}, p0/z, [x0]
mova z7.s,p0/m,za1h.s[w12,0]
fmla z6.s,p0/m,z5.s,z4.s
ld1w {z16.s}, p0/z, [x0, #1, MUL VL]
mova z17.s,p0/m,za0h.s[w12,1]
fmla z16.s,p0/m,z7.s,z4.s
add x0,x0,x6
st1w {z6.s}, p0, [x3]
mova z18.s,p0/m,za1h.s[w12,1]
st1w {z16.s}, p0, [x3, #1, MUL VL]
mova z19.s,p0/m,za0h.s[w12,2]
mova z20.s,p0/m,za1h.s[w12,2]
ld1w {z21.s}, p0/z, [x0]
add x3,x3,x6
mova z22.s,p0/m,za0h.s[w12,3]
mova z23.s,p0/m,za1h.s[w12,3]
fmla z21.s,p0/m,z17.s,z4.s
ld1w {z24.s}, p0/z, [x0, #1, MUL VL]
fmla z24.s,p0/m,z18.s,z4.s
add x0,x0,x6
st1w {z21.s}, p0, [x3]
st1w {z24.s}, p0, [x3, #1, MUL VL]
ld1w {z25.s}, p0/z, [x0]
add x3,x3,x6
fmla z25.s,p0/m,z19.s,z4.s
ld1w {z26.s}, p0/z, [x0, #1, MUL VL]
fmla z26.s,p0/m,z20.s,z4.s
add x0,x0,x6
st1w {z25.s}, p0, [x3]
st1w {z26.s}, p0, [x3, #1, MUL VL]
ld1w {z27.s}, p0/z, [x0]
add x3,x3,x6
fmla z27.s,p0/m,z22.s,z4.s
ld1w {z28.s}, p0/z, [x0, #1, MUL VL]
fmla z28.s,p0/m,z23.s,z4.s
st1w {z27.s}, p0, [x3]
add x0,x0,x6
st1w {z28.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr4_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1w {z5.s}, p0/z, [x0]
fmla z5.s,p0/m,z0.s,z4.s
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z0.s,p0/m,z1.s,z4.s
ld1w {z1.s}, p0/z, [x0, x22, lsl #2]
add x0,x0,x6
st1w {z5.s}, p0, [x3]
fmla z1.s,p0/m,z2.s,z4.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x22, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.s,p0/m,z3.s,z4.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
ld1rw {z4.s}, p0/z, [x5]
mov x1,x7
mov x12,#0
.ukr5_slices:
add x1,x1,#-4
mova z5.s,p0/m,za0h.s[w12,0]
ld1w {z6.s}, p0/z, [x0]
mova z7.s,p0/m,za1h.s[w12,0]
fmla z5.s,p0/m,z6.s,z4.s
ld1w {z16.s}, p0/z, [x0, #1, MUL VL]
fmla z7.s,p0/m,z16.s,z4.s
mova za0h.s[w12,0],p0/m,z5.s
add x0,x0,x6
st1w {z5.s}, p0, [x3]
mova za1h.s[w12,0],p0/m,z7.s
mova z17.s,p0/m,za0h.s[w12,1]
ld1w {z18.s}, p0/z, [x0]
fmla z17.s,p0/m,z18.s,z4.s
mova z19.s,p0/m,za1h.s[w12,1]
ld1w {z20.s}, p0/z, [x0, #1, MUL VL]
st1w {z7.s}, p0, [x3, #1, MUL VL]
mova za0h.s[w12,1],p0/m,z17.s
add x0,x0,x6
fmla z19.s,p0/m,z20.s,z4.s
mova za1h.s[w12,1],p0/m,z19.s
add x3,x3,x6
mova z21.s,p0/m,za0h.s[w12,2]
ld1w {z22.s}, p0/z, [x0]
fmla z21.s,p0/m,z22.s,z4.s
mova z23.s,p0/m,za1h.s[w12,2]
ld1w {z24.s}, p0/z, [x0, #1, MUL VL]
st1w {z17.s}, p0, [x3]
mova za0h.s[w12,2],p0/m,z21.s
add x0,x0,x6
fmla z23.s,p0/m,z24.s,z4.s
st1w {z19.s}, p0, [x3, #1, MUL VL]
mova z25.s,p0/m,za0h.s[w12,3]
add x3,x3,x6
mova za1h.s[w12,2],p0/m,z23.s
ld1w {z26.s}, p0/z, [x0]
fmla z25.s,p0/m,z26.s,z4.s
st1w {z21.s}, p0, [x3]
mova z27.s,p0/m,za1h.s[w12,3]
st1w {z23.s}, p0, [x3, #1, MUL VL]
mova za0h.s[w12,3],p0/m,z25.s
ld1w {z28.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z27.s,p0/m,z28.s,z4.s
st1w {z25.s}, p0, [x3]
add x0,x0,x6
st1w {z27.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,3],p0/m,z27.s
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr5_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1w {z5.s}, p0/z, [x0]
fmla z0.s,p0/m,z5.s,z4.s
ld1w {z5.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z1.s,p0/m,z5.s,z4.s
ld1w {z5.s}, p0/z, [x0, x22, lsl #2]
add x0,x0,x6
st1w {z0.s}, p0, [x3]
fmla z2.s,p0/m,z5.s,z4.s
st1w {z1.s}, p0, [x3, #1, MUL VL]
st1w {z2.s}, p0, [x3, x22, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z3.s,p0/m,z0.s,z4.s
st1w {z3.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
ld1rw {z4.s}, p0/z, [x5]
mov x1,x7
mov x12,#0
ld1rw {z5.s}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-4
ld1w {z6.s}, p0/z, [x0]
mova z7.s,p0/m,za0h.s[w12,0]
mova z16.s,p0/m,za1h.s[w12,0]
fmul z6.s,z6.s,z4.s
ld1w {z17.s}, p0/z, [x0, #1, MUL VL]
mova z18.s,p0/m,za0h.s[w12,1]
fmul z17.s,z17.s,z4.s
fmla z6.s,p0/m,z7.s,z5.s
add x0,x0,x6
ld1w {z19.s}, p0/z, [x0]
mova z20.s,p0/m,za1h.s[w12,1]
mova z21.s,p0/m,za0h.s[w12,2]
fmla z17.s,p0/m,z16.s,z5.s
fmul z19.s,z19.s,z4.s
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
st1w {z6.s}, p0, [x3]
add x0,x0,x6
mova z23.s,p0/m,za1h.s[w12,2]
mova z24.s,p0/m,za0h.s[w12,3]
fmul z22.s,z22.s,z4.s
fmla z19.s,p0/m,z18.s,z5.s
st1w {z17.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
ld1w {z25.s}, p0/z, [x0]
mova z26.s,p0/m,za1h.s[w12,3]
fmla z22.s,p0/m,z20.s,z5.s
fmul z25.s,z25.s,z4.s
ld1w {z27.s}, p0/z, [x0, #1, MUL VL]
st1w {z19.s}, p0, [x3]
add x0,x0,x6
fmul z27.s,z27.s,z4.s
fmla z25.s,p0/m,z21.s,z5.s
st1w {z22.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
ld1w {z28.s}, p0/z, [x0]
fmla z27.s,p0/m,z23.s,z5.s
fmul z28.s,z28.s,z4.s
ld1w {z29.s}, p0/z, [x0, #1, MUL VL]
st1w {z25.s}, p0, [x3]
add x0,x0,x6
fmul z29.s,z29.s,z4.s
fmla z28.s,p0/m,z24.s,z5.s
st1w {z27.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
fmla z29.s,p0/m,z26.s,z5.s
st1w {z28.s}, p0, [x3]
st1w {z29.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr6_slices
sub x0,x0,x8
add x0,x0,x8
ld1w {z6.s}, p0/z, [x0]
sub x3,x3,x8
fmul z6.s,z6.s,z4.s
ld1w {z7.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmul z7.s,z7.s,z4.s
fmla z6.s,p0/m,z0.s,z5.s
ld1w {z0.s}, p0/z, [x0, x22, lsl #2]
add x0,x0,x6
st1w {z6.s}, p0, [x3]
fmul z0.s,z0.s,z4.s
fmla z7.s,p0/m,z1.s,z5.s
ld1w {z1.s}, p0/z, [x0, #1, MUL VL]
fmla z0.s,p0/m,z2.s,z5.s
fmul z1.s,z1.s,z4.s
st1w {z7.s}, p0, [x3, #1, MUL VL]
st1w {z0.s}, p0, [x3, x22, lsl #2]
fmla z1.s,p0/m,z3.s,z5.s
add x3,x3,x6
st1w {z1.s}, p0, [x3, #1, MUL VL]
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
.size bli_sgemm_ukrgen_sme_sf_1vx2v_2x2v_asm, .-bli_sgemm_ukrgen_sme_sf_1vx2v_2x2v_asm
.section .note.GNU-stack,"",%progbits


### bli_sgemm_ukrgen_sme_sf_1vx2v_3x2v
.text
.global bli_sgemm_ukrgen_sme_sf_1vx2v_3x2v_asm
.type bli_sgemm_ukrgen_sme_sf_1vx2v_3x2v_asm, %function
bli_sgemm_ukrgen_sme_sf_1vx2v_3x2v_asm:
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
# x6 = stride(C,m)
smstart
ptrue p0.s
cntw x7
mul x8,x7,x6
mov x9,x6
decb x9, ALL, MUL #1
mov x10,#-12
decb x10, ALL, MUL #2
mov x11,#-16
decb x11, ALL, MUL #2
mov x16,#-20
decb x16, ALL, MUL #2
mov x17,#-36
decb x17, ALL, MUL #2
mov x19,#48
incb x19, ALL, MUL #4
mov x20,#12
incb x20, ALL, MUL #1
mov x21,#8
incb x21, ALL, MUL #1
mov x22,#16
incb x22, ALL, MUL #2
lsr x23,x6,#2
and x24,x0,#3
lsr x0,x0,#2
zero {za0.s}
zero {za1.s}
dup z0.s,#0
dup z1.s,#0
dup z2.s,#0
dup z3.s,#0
dup z4.s,#0
dup z5.s,#0
cbz x0,.ukr7_done
ld1w {z6.s}, p0/z, [x1]
add x1,x1,x20
ld1w {z7.s}, p0/z, [x2]
ld1w {z16.s}, p0/z, [x1]
add x1,x1,x20
ld1w {z17.s}, p0/z, [x2, #1, MUL VL]
ld1w {z18.s}, p0/z, [x1]
add x1,x1,x20
ld1w {z19.s}, p0/z, [x2, #2, MUL VL]
ld1w {z20.s}, p0/z, [x1]
add x1,x1,x17
ld1w {z21.s}, p0/z, [x2, #3, MUL VL]
ld1rw {z22.s}, p0/z, [x1]
ld1rw {z23.s}, p0/z, [x1, #4]
ld1rw {z24.s}, p0/z, [x1, #8]
add x1,x1,x20
ld1rw {z25.s}, p0/z, [x1]
add x1,x1,x10
incb x2, ALL, MUL #4
add x1,x1,x22
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.s,p0/m,p0/m,z6.s,z7.s
fmopa za1.s,p0/m,p0/m,z6.s,z17.s
fmla z0.s,p0/m,z7.s,z22.s
fmla z1.s,p0/m,z17.s,z22.s
fmopa za0.s,p0/m,p0/m,z16.s,z19.s
fmopa za1.s,p0/m,p0/m,z16.s,z21.s
fmla z2.s,p0/m,z7.s,z23.s
fmla z3.s,p0/m,z17.s,z23.s
ld1rw {z26.s}, p0/z, [x1]
fmla z4.s,p0/m,z7.s,z24.s
fmla z5.s,p0/m,z17.s,z24.s
ld1rw {z27.s}, p0/z, [x1, #4]
add x1,x1,x21
ld1w {z28.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z18.s,z28.s
fmla z0.s,p0/m,z19.s,z25.s
fmla z1.s,p0/m,z21.s,z25.s
ld1rw {z29.s}, p0/z, [x1]
ld1rw {z30.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z19.s,z26.s
fmla z3.s,p0/m,z21.s,z26.s
ld1rw {z31.s}, p0/z, [x1, #8]
add x1,x1,x20
ld1w {z8.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z18.s,z8.s
fmla z4.s,p0/m,z19.s,z27.s
fmla z5.s,p0/m,z21.s,z27.s
ld1rw {z9.s}, p0/z, [x1]
ld1rw {z10.s}, p0/z, [x1, #4]
fmla z0.s,p0/m,z28.s,z29.s
fmla z1.s,p0/m,z8.s,z29.s
ld1rw {z11.s}, p0/z, [x1, #8]
add x1,x1,#12
ld1w {z12.s}, p0/z, [x2, #2, MUL VL]
fmopa za0.s,p0/m,p0/m,z20.s,z12.s
fmla z2.s,p0/m,z28.s,z30.s
fmla z3.s,p0/m,z8.s,z30.s
ld1w {z6.s}, p0/z, [x1]
add x1,x1,x20
ld1w {z13.s}, p0/z, [x2, #3, MUL VL]
fmopa za1.s,p0/m,p0/m,z20.s,z13.s
fmla z4.s,p0/m,z28.s,z31.s
fmla z5.s,p0/m,z8.s,z31.s
ld1w {z16.s}, p0/z, [x1]
add x1,x1,x20
ld1w {z7.s}, p0/z, [x2, #4, MUL VL]
fmla z0.s,p0/m,z12.s,z9.s
fmla z1.s,p0/m,z13.s,z9.s
ld1w {z18.s}, p0/z, [x1]
add x1,x1,x20
ld1w {z17.s}, p0/z, [x2, #5, MUL VL]
fmla z2.s,p0/m,z12.s,z10.s
fmla z3.s,p0/m,z13.s,z10.s
ld1w {z20.s}, p0/z, [x1]
add x1,x1,x17
ld1w {z19.s}, p0/z, [x2, #6, MUL VL]
fmla z4.s,p0/m,z12.s,z11.s
fmla z5.s,p0/m,z13.s,z11.s
ld1rw {z22.s}, p0/z, [x1]
ld1rw {z23.s}, p0/z, [x1, #4]
ld1rw {z24.s}, p0/z, [x1, #8]
add x1,x1,x20
ld1w {z21.s}, p0/z, [x2, #7, MUL VL]
ld1rw {z25.s}, p0/z, [x1]
incb x2, ALL, MUL #8
add x1,x1,#4
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.s,p0/m,p0/m,z6.s,z7.s
fmopa za1.s,p0/m,p0/m,z6.s,z17.s
fmla z0.s,p0/m,z7.s,z22.s
fmla z1.s,p0/m,z17.s,z22.s
fmla z2.s,p0/m,z7.s,z23.s
fmla z3.s,p0/m,z17.s,z23.s
fmopa za0.s,p0/m,p0/m,z16.s,z19.s
fmopa za1.s,p0/m,p0/m,z16.s,z21.s
ld1rw {z26.s}, p0/z, [x1]
fmla z4.s,p0/m,z7.s,z24.s
fmla z5.s,p0/m,z17.s,z24.s
ld1rw {z27.s}, p0/z, [x1, #4]
add x1,x1,x21
ld1w {z28.s}, p0/z, [x2]
fmla z0.s,p0/m,z19.s,z25.s
fmla z1.s,p0/m,z21.s,z25.s
fmopa za0.s,p0/m,p0/m,z18.s,z28.s
ld1rw {z29.s}, p0/z, [x1]
ld1rw {z30.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z19.s,z26.s
fmla z3.s,p0/m,z21.s,z26.s
ld1rw {z31.s}, p0/z, [x1, #8]
add x1,x1,x20
ld1w {z8.s}, p0/z, [x2, #1, MUL VL]
fmla z4.s,p0/m,z19.s,z27.s
fmla z5.s,p0/m,z21.s,z27.s
fmopa za1.s,p0/m,p0/m,z18.s,z8.s
ld1rw {z9.s}, p0/z, [x1]
ld1rw {z10.s}, p0/z, [x1, #4]
fmla z0.s,p0/m,z28.s,z29.s
fmla z1.s,p0/m,z8.s,z29.s
ld1rw {z11.s}, p0/z, [x1, #8]
add x1,x1,x16
ld1w {z12.s}, p0/z, [x2, #2, MUL VL]
fmla z2.s,p0/m,z28.s,z30.s
fmla z3.s,p0/m,z8.s,z30.s
fmopa za0.s,p0/m,p0/m,z20.s,z12.s
ld1w {z13.s}, p0/z, [x2, #3, MUL VL]
fmopa za1.s,p0/m,p0/m,z20.s,z13.s
add x1,x1,x19
fmla z4.s,p0/m,z28.s,z31.s
fmla z5.s,p0/m,z8.s,z31.s
incb x2, ALL, MUL #4
add x1,x1,x11
fmla z0.s,p0/m,z12.s,z9.s
fmla z1.s,p0/m,z13.s,z9.s
fmla z2.s,p0/m,z12.s,z10.s
fmla z3.s,p0/m,z13.s,z10.s
fmla z4.s,p0/m,z12.s,z11.s
fmla z5.s,p0/m,z13.s,z11.s
.ukr7_done:
cbz x24,.ukr7_taildone
.ukr7_tail:
add x24,x24,#-1
ld1w {z6.s}, p0/z, [x1]
incb x1, ALL, MUL #1
ld1w {z7.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z6.s,z7.s
ld1w {z17.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z6.s,z17.s
ld1rw {z22.s}, p0/z, [x1]
fmla z0.s,p0/m,z7.s,z22.s
fmla z1.s,p0/m,z17.s,z22.s
ld1rw {z23.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z7.s,z23.s
fmla z3.s,p0/m,z17.s,z23.s
ld1rw {z24.s}, p0/z, [x1, #8]
decb x1, ALL, MUL #1
fmla z4.s,p0/m,z7.s,z24.s
fmla z5.s,p0/m,z17.s,z24.s
add x1,x1,#12
incb x1, ALL, MUL #1
incb x2, ALL, MUL #2
cbnz x24,.ukr7_tail
.ukr7_taildone:
ldr s6, [x5]
fmov s7,wzr
fcmp s6,s7
b.ne .ukr0_try0
ldr s6, [x4]
mov x0,#1065353216
fmov s7,w0
fcmp s6,s7
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr s6, [x5]
mov x0,#1065353216
fmov s7,w0
fcmp s6,s7
b.ne .ukr0_try2
ldr s6, [x4]
mov x0,#1065353216
fmov s7,w0
fcmp s6,s7
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr s6, [x4]
mov x0,#1065353216
fmov s7,w0
fcmp s6,s7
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
add x1,x1,#-4
st1w {za0h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 0]}, p0, [x0]
add x0,x0,x9
st1w {za0h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 1]}, p0, [x0]
add x0,x0,x9
st1w {za0h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 2]}, p0, [x0]
add x0,x0,x9
st1w {za0h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 3]}, p0, [x0]
add x0,x0,x9
add x12,x12,#4
cbnz x1,.ukr1_slices
st1w {z0.s}, p0, [x0]
st1w {z1.s}, p0, [x0, #1, MUL VL]
st1w {z2.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z3.s}, p0, [x0, #1, MUL VL]
st1w {z4.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z5.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
ld1rw {z6.s}, p0/z, [x4]
mov x1,x7
mov x12,#0
fmul z7.s,z0.s,z6.s
fmul z0.s,z1.s,z6.s
.ukr2_slices:
add x1,x1,#-4
mova z1.s,p0/m,za0h.s[w12,0]
mova z16.s,p0/m,za1h.s[w12,0]
fmul z17.s,z1.s,z6.s
fmul z18.s,z16.s,z6.s
st1w {z17.s}, p0, [x0]
mova z19.s,p0/m,za0h.s[w12,1]
mova z20.s,p0/m,za1h.s[w12,1]
fmul z21.s,z19.s,z6.s
fmul z22.s,z20.s,z6.s
st1w {z18.s}, p0, [x0, #1, MUL VL]
add x0,x0,x6
mova z23.s,p0/m,za0h.s[w12,2]
mova z24.s,p0/m,za1h.s[w12,2]
fmul z25.s,z23.s,z6.s
fmul z26.s,z24.s,z6.s
st1w {z21.s}, p0, [x0]
st1w {z22.s}, p0, [x0, #1, MUL VL]
mova z27.s,p0/m,za0h.s[w12,3]
mova z28.s,p0/m,za1h.s[w12,3]
fmul z29.s,z27.s,z6.s
fmul z30.s,z28.s,z6.s
add x0,x0,x6
st1w {z25.s}, p0, [x0]
st1w {z26.s}, p0, [x0, #1, MUL VL]
add x0,x0,x6
st1w {z29.s}, p0, [x0]
st1w {z30.s}, p0, [x0, #1, MUL VL]
add x0,x0,x6
add x12,x12,#4
cbnz x1,.ukr2_slices
fmul z1.s,z2.s,z6.s
fmul z2.s,z3.s,z6.s
sub x0,x0,x8
add x0,x0,x8
fmul z3.s,z4.s,z6.s
fmul z4.s,z5.s,z6.s
st1w {z7.s}, p0, [x0]
st1w {z0.s}, p0, [x0, #1, MUL VL]
st1w {z1.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z2.s}, p0, [x0, #1, MUL VL]
st1w {z3.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z4.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-4
mova z6.s,p0/m,za0h.s[w12,0]
ld1w {z7.s}, p0/z, [x0]
mova z16.s,p0/m,za1h.s[w12,0]
fadd z7.s,z6.s,z7.s
ld1w {z17.s}, p0/z, [x0, #1, MUL VL]
mova z18.s,p0/m,za0h.s[w12,1]
fadd z17.s,z16.s,z17.s
add x0,x0,x6
st1w {z7.s}, p0, [x3]
mova z19.s,p0/m,za1h.s[w12,1]
st1w {z17.s}, p0, [x3, #1, MUL VL]
mova z20.s,p0/m,za0h.s[w12,2]
mova z21.s,p0/m,za1h.s[w12,2]
ld1w {z22.s}, p0/z, [x0]
add x3,x3,x6
mova z23.s,p0/m,za0h.s[w12,3]
mova z24.s,p0/m,za1h.s[w12,3]
fadd z22.s,z18.s,z22.s
ld1w {z25.s}, p0/z, [x0, #1, MUL VL]
fadd z25.s,z19.s,z25.s
add x0,x0,x6
st1w {z22.s}, p0, [x3]
st1w {z25.s}, p0, [x3, #1, MUL VL]
ld1w {z26.s}, p0/z, [x0]
add x3,x3,x6
fadd z26.s,z20.s,z26.s
ld1w {z27.s}, p0/z, [x0, #1, MUL VL]
fadd z27.s,z21.s,z27.s
add x0,x0,x6
st1w {z26.s}, p0, [x3]
st1w {z27.s}, p0, [x3, #1, MUL VL]
ld1w {z28.s}, p0/z, [x0]
add x3,x3,x6
fadd z28.s,z23.s,z28.s
ld1w {z29.s}, p0/z, [x0, #1, MUL VL]
fadd z29.s,z24.s,z29.s
st1w {z28.s}, p0, [x3]
add x0,x0,x6
st1w {z29.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr3_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1w {z6.s}, p0/z, [x0]
fadd z6.s,z0.s,z6.s
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fadd z0.s,z1.s,z0.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z6.s}, p0, [x3]
fadd z1.s,z2.s,z1.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.s,z3.s,z0.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fadd z1.s,z4.s,z1.s
add x0,x0,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.s,z5.s,z0.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
ld1rw {z6.s}, p0/z, [x4]
mov x1,x7
mov x12,#0
.ukr4_slices:
add x1,x1,#-4
mova z7.s,p0/m,za0h.s[w12,0]
ld1w {z16.s}, p0/z, [x0]
mova z17.s,p0/m,za1h.s[w12,0]
fmla z16.s,p0/m,z7.s,z6.s
ld1w {z18.s}, p0/z, [x0, #1, MUL VL]
mova z19.s,p0/m,za0h.s[w12,1]
fmla z18.s,p0/m,z17.s,z6.s
add x0,x0,x6
st1w {z16.s}, p0, [x3]
mova z20.s,p0/m,za1h.s[w12,1]
st1w {z18.s}, p0, [x3, #1, MUL VL]
mova z21.s,p0/m,za0h.s[w12,2]
mova z22.s,p0/m,za1h.s[w12,2]
ld1w {z23.s}, p0/z, [x0]
add x3,x3,x6
mova z24.s,p0/m,za0h.s[w12,3]
mova z25.s,p0/m,za1h.s[w12,3]
fmla z23.s,p0/m,z19.s,z6.s
ld1w {z26.s}, p0/z, [x0, #1, MUL VL]
fmla z26.s,p0/m,z20.s,z6.s
add x0,x0,x6
st1w {z23.s}, p0, [x3]
st1w {z26.s}, p0, [x3, #1, MUL VL]
ld1w {z27.s}, p0/z, [x0]
add x3,x3,x6
fmla z27.s,p0/m,z21.s,z6.s
ld1w {z28.s}, p0/z, [x0, #1, MUL VL]
fmla z28.s,p0/m,z22.s,z6.s
add x0,x0,x6
st1w {z27.s}, p0, [x3]
st1w {z28.s}, p0, [x3, #1, MUL VL]
ld1w {z29.s}, p0/z, [x0]
add x3,x3,x6
fmla z29.s,p0/m,z24.s,z6.s
ld1w {z30.s}, p0/z, [x0, #1, MUL VL]
fmla z30.s,p0/m,z25.s,z6.s
st1w {z29.s}, p0, [x3]
add x0,x0,x6
st1w {z30.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr4_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1w {z7.s}, p0/z, [x0]
fmla z7.s,p0/m,z0.s,z6.s
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z0.s,p0/m,z1.s,z6.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z7.s}, p0, [x3]
fmla z1.s,p0/m,z2.s,z6.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.s,p0/m,z3.s,z6.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmla z1.s,p0/m,z4.s,z6.s
add x0,x0,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.s,p0/m,z5.s,z6.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
ld1rw {z6.s}, p0/z, [x5]
mov x1,x7
mov x12,#0
.ukr5_slices:
add x1,x1,#-4
mova z7.s,p0/m,za0h.s[w12,0]
ld1w {z16.s}, p0/z, [x0]
mova z17.s,p0/m,za1h.s[w12,0]
fmla z7.s,p0/m,z16.s,z6.s
ld1w {z18.s}, p0/z, [x0, #1, MUL VL]
fmla z17.s,p0/m,z18.s,z6.s
mova za0h.s[w12,0],p0/m,z7.s
add x0,x0,x6
st1w {z7.s}, p0, [x3]
mova za1h.s[w12,0],p0/m,z17.s
mova z19.s,p0/m,za0h.s[w12,1]
ld1w {z20.s}, p0/z, [x0]
fmla z19.s,p0/m,z20.s,z6.s
mova z21.s,p0/m,za1h.s[w12,1]
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
st1w {z17.s}, p0, [x3, #1, MUL VL]
mova za0h.s[w12,1],p0/m,z19.s
add x0,x0,x6
fmla z21.s,p0/m,z22.s,z6.s
mova za1h.s[w12,1],p0/m,z21.s
add x3,x3,x6
mova z23.s,p0/m,za0h.s[w12,2]
ld1w {z24.s}, p0/z, [x0]
fmla z23.s,p0/m,z24.s,z6.s
mova z25.s,p0/m,za1h.s[w12,2]
ld1w {z26.s}, p0/z, [x0, #1, MUL VL]
st1w {z19.s}, p0, [x3]
mova za0h.s[w12,2],p0/m,z23.s
add x0,x0,x6
fmla z25.s,p0/m,z26.s,z6.s
st1w {z21.s}, p0, [x3, #1, MUL VL]
mova z27.s,p0/m,za0h.s[w12,3]
add x3,x3,x6
mova za1h.s[w12,2],p0/m,z25.s
ld1w {z28.s}, p0/z, [x0]
fmla z27.s,p0/m,z28.s,z6.s
st1w {z23.s}, p0, [x3]
mova z29.s,p0/m,za1h.s[w12,3]
st1w {z25.s}, p0, [x3, #1, MUL VL]
mova za0h.s[w12,3],p0/m,z27.s
ld1w {z30.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z29.s,p0/m,z30.s,z6.s
st1w {z27.s}, p0, [x3]
add x0,x0,x6
st1w {z29.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,3],p0/m,z29.s
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr5_slices
sub x0,x0,x8
add x0,x0,x8
sub x3,x3,x8
ld1w {z7.s}, p0/z, [x0]
fmla z0.s,p0/m,z7.s,z6.s
ld1w {z7.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmla z1.s,p0/m,z7.s,z6.s
ld1w {z7.s}, p0/z, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z0.s}, p0, [x3]
fmla z2.s,p0/m,z7.s,z6.s
st1w {z1.s}, p0, [x3, #1, MUL VL]
st1w {z2.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z3.s,p0/m,z0.s,z6.s
ld1w {z0.s}, p0/z, [x0, x23, lsl #2]
fmla z4.s,p0/m,z0.s,z6.s
add x0,x0,x6
st1w {z3.s}, p0, [x3, #1, MUL VL]
st1w {z4.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z5.s,p0/m,z0.s,z6.s
st1w {z5.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
ld1rw {z6.s}, p0/z, [x5]
mov x1,x7
mov x12,#0
ld1rw {z7.s}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-4
ld1w {z16.s}, p0/z, [x0]
mova z17.s,p0/m,za0h.s[w12,0]
mova z18.s,p0/m,za1h.s[w12,0]
fmul z16.s,z16.s,z6.s
ld1w {z19.s}, p0/z, [x0, #1, MUL VL]
mova z20.s,p0/m,za0h.s[w12,1]
fmul z19.s,z19.s,z6.s
fmla z16.s,p0/m,z17.s,z7.s
add x0,x0,x6
ld1w {z21.s}, p0/z, [x0]
mova z22.s,p0/m,za1h.s[w12,1]
mova z23.s,p0/m,za0h.s[w12,2]
fmla z19.s,p0/m,z18.s,z7.s
fmul z21.s,z21.s,z6.s
ld1w {z24.s}, p0/z, [x0, #1, MUL VL]
st1w {z16.s}, p0, [x3]
add x0,x0,x6
mova z25.s,p0/m,za1h.s[w12,2]
mova z26.s,p0/m,za0h.s[w12,3]
fmul z24.s,z24.s,z6.s
fmla z21.s,p0/m,z20.s,z7.s
st1w {z19.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
ld1w {z27.s}, p0/z, [x0]
mova z28.s,p0/m,za1h.s[w12,3]
fmla z24.s,p0/m,z22.s,z7.s
fmul z27.s,z27.s,z6.s
ld1w {z29.s}, p0/z, [x0, #1, MUL VL]
st1w {z21.s}, p0, [x3]
add x0,x0,x6
fmul z29.s,z29.s,z6.s
fmla z27.s,p0/m,z23.s,z7.s
st1w {z24.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
ld1w {z30.s}, p0/z, [x0]
fmla z29.s,p0/m,z25.s,z7.s
fmul z30.s,z30.s,z6.s
ld1w {z31.s}, p0/z, [x0, #1, MUL VL]
st1w {z27.s}, p0, [x3]
add x0,x0,x6
fmul z31.s,z31.s,z6.s
fmla z30.s,p0/m,z26.s,z7.s
st1w {z29.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
fmla z31.s,p0/m,z28.s,z7.s
st1w {z30.s}, p0, [x3]
st1w {z31.s}, p0, [x3, #1, MUL VL]
add x3,x3,x6
add x12,x12,#4
cbnz x1,.ukr6_slices
sub x0,x0,x8
add x0,x0,x8
ld1w {z16.s}, p0/z, [x0]
sub x3,x3,x8
fmul z16.s,z16.s,z6.s
ld1w {z17.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x8
fmul z17.s,z17.s,z6.s
fmla z16.s,p0/m,z0.s,z7.s
ld1w {z0.s}, p0/z, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z16.s}, p0, [x3]
fmul z0.s,z0.s,z6.s
fmla z17.s,p0/m,z1.s,z7.s
ld1w {z1.s}, p0/z, [x0, #1, MUL VL]
fmla z0.s,p0/m,z2.s,z7.s
fmul z1.s,z1.s,z6.s
ld1w {z2.s}, p0/z, [x0, x23, lsl #2]
st1w {z17.s}, p0, [x3, #1, MUL VL]
add x0,x0,x6
fmul z2.s,z2.s,z6.s
fmla z1.s,p0/m,z3.s,z7.s
st1w {z0.s}, p0, [x3, x23, lsl #2]
add x3,x3,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z2.s,p0/m,z4.s,z7.s
st1w {z1.s}, p0, [x3, #1, MUL VL]
fmul z0.s,z0.s,z6.s
st1w {z2.s}, p0, [x3, x23, lsl #2]
add x3,x3,x6
fmla z0.s,p0/m,z5.s,z7.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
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
.size bli_sgemm_ukrgen_sme_sf_1vx2v_3x2v_asm, .-bli_sgemm_ukrgen_sme_sf_1vx2v_3x2v_asm
.section .note.GNU-stack,"",%progbits


### bli_sgemm_ukrgen_sme_sf_2vx2v_2x2v
.text
.global bli_sgemm_ukrgen_sme_sf_2vx2v_2x2v_asm
.type bli_sgemm_ukrgen_sme_sf_2vx2v_2x2v_asm, %function
bli_sgemm_ukrgen_sme_sf_2vx2v_2x2v_asm:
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
# x6 = stride(C,m)
smstart
ptrue p0.s
cntw x7
mul x8,x7,x6
mov x9,#-16
decb x9, ALL, MUL #4
mov x10,#-8
decb x10, ALL, MUL #4
mov x11,#0
decb x11, ALL, MUL #1
add x11,x11,x8
mov x16,x6
decb x16, ALL, MUL #1
sub x16,x16,x8
mov x17,x6
sub x17,x17,x8
mov x19,#16
incb x19, ALL, MUL #4
mov x20,#32
incb x20, ALL, MUL #8
mov x21,#8
incb x21, ALL, MUL #2
lsr x22,x6,#2
and x23,x0,#3
lsr x0,x0,#2
zero {za0.s}
zero {za1.s}
zero {za2.s}
zero {za3.s}
dup z0.s,#0
dup z1.s,#0
dup z2.s,#0
dup z3.s,#0
cbz x0,.ukr7_done
ld1w {z4.s}, p0/z, [x1]
ld1w {z5.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x21
ld1w {z6.s}, p0/z, [x2]
ld1w {z7.s}, p0/z, [x1]
ld1w {z16.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,#-8
ld1w {z17.s}, p0/z, [x2, #1, MUL VL]
ld1rw {z18.s}, p0/z, [x1]
ld1rw {z19.s}, p0/z, [x1, #4]
add x1,x1,x21
ld1w {z20.s}, p0/z, [x2, #2, MUL VL]
ld1rw {z21.s}, p0/z, [x1]
ld1rw {z22.s}, p0/z, [x1, #4]
ld1w {z23.s}, p0/z, [x2, #3, MUL VL]
add x1,x1,x10
add x1,x1,x19
incb x2, ALL, MUL #4
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.s,p0/m,p0/m,z4.s,z6.s
fmopa za1.s,p0/m,p0/m,z4.s,z17.s
fmla z0.s,p0/m,z6.s,z18.s
fmla z1.s,p0/m,z17.s,z18.s
fmopa za2.s,p0/m,p0/m,z5.s,z6.s
fmopa za3.s,p0/m,p0/m,z5.s,z17.s
fmla z2.s,p0/m,z6.s,z19.s
fmla z3.s,p0/m,z17.s,z19.s
ld1w {z24.s}, p0/z, [x1]
fmopa za0.s,p0/m,p0/m,z7.s,z20.s
fmopa za1.s,p0/m,p0/m,z7.s,z23.s
fmla z0.s,p0/m,z20.s,z21.s
fmla z1.s,p0/m,z23.s,z21.s
ld1w {z25.s}, p0/z, [x1, #1, MUL VL]
fmopa za2.s,p0/m,p0/m,z16.s,z20.s
fmopa za3.s,p0/m,p0/m,z16.s,z23.s
fmla z2.s,p0/m,z20.s,z22.s
fmla z3.s,p0/m,z23.s,z22.s
add x1,x1,x21
ld1w {z26.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z24.s,z26.s
fmopa za2.s,p0/m,p0/m,z25.s,z26.s
ld1w {z27.s}, p0/z, [x1]
ld1w {z28.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,#-8
ld1w {z29.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z24.s,z29.s
fmopa za3.s,p0/m,p0/m,z25.s,z29.s
ld1rw {z30.s}, p0/z, [x1]
fmla z0.s,p0/m,z26.s,z30.s
fmla z1.s,p0/m,z29.s,z30.s
ld1rw {z31.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z26.s,z31.s
fmla z3.s,p0/m,z29.s,z31.s
add x1,x1,x21
ld1w {z8.s}, p0/z, [x2, #2, MUL VL]
fmopa za0.s,p0/m,p0/m,z27.s,z8.s
fmopa za2.s,p0/m,p0/m,z28.s,z8.s
ld1rw {z9.s}, p0/z, [x1]
fmla z0.s,p0/m,z8.s,z9.s
ld1rw {z10.s}, p0/z, [x1, #4]
add x1,x1,#8
ld1w {z11.s}, p0/z, [x2, #3, MUL VL]
fmopa za1.s,p0/m,p0/m,z27.s,z11.s
fmopa za3.s,p0/m,p0/m,z28.s,z11.s
fmla z1.s,p0/m,z11.s,z9.s
fmla z2.s,p0/m,z8.s,z10.s
ld1w {z4.s}, p0/z, [x1]
fmla z3.s,p0/m,z11.s,z10.s
ld1w {z5.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x21
ld1w {z6.s}, p0/z, [x2, #4, MUL VL]
ld1w {z7.s}, p0/z, [x1]
ld1w {z16.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,#-8
ld1w {z17.s}, p0/z, [x2, #5, MUL VL]
ld1rw {z18.s}, p0/z, [x1]
ld1rw {z19.s}, p0/z, [x1, #4]
add x1,x1,x21
ld1w {z20.s}, p0/z, [x2, #6, MUL VL]
ld1w {z23.s}, p0/z, [x2, #7, MUL VL]
ld1rw {z21.s}, p0/z, [x1]
incb x2, ALL, MUL #8
ld1rw {z22.s}, p0/z, [x1, #4]
add x1,x1,#8
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.s,p0/m,p0/m,z4.s,z6.s
fmopa za1.s,p0/m,p0/m,z4.s,z17.s
fmla z0.s,p0/m,z6.s,z18.s
fmla z1.s,p0/m,z17.s,z18.s
fmopa za2.s,p0/m,p0/m,z5.s,z6.s
fmopa za3.s,p0/m,p0/m,z5.s,z17.s
fmla z2.s,p0/m,z6.s,z19.s
fmla z3.s,p0/m,z17.s,z19.s
ld1w {z24.s}, p0/z, [x1]
fmopa za0.s,p0/m,p0/m,z7.s,z20.s
fmopa za1.s,p0/m,p0/m,z7.s,z23.s
fmla z0.s,p0/m,z20.s,z21.s
fmla z1.s,p0/m,z23.s,z21.s
ld1w {z25.s}, p0/z, [x1, #1, MUL VL]
fmopa za2.s,p0/m,p0/m,z16.s,z20.s
fmopa za3.s,p0/m,p0/m,z16.s,z23.s
fmla z2.s,p0/m,z20.s,z22.s
fmla z3.s,p0/m,z23.s,z22.s
add x1,x1,x21
ld1w {z26.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z24.s,z26.s
fmopa za2.s,p0/m,p0/m,z25.s,z26.s
ld1w {z27.s}, p0/z, [x1]
ld1w {z28.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,#-8
ld1w {z29.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z24.s,z29.s
fmopa za3.s,p0/m,p0/m,z25.s,z29.s
ld1rw {z30.s}, p0/z, [x1]
fmla z0.s,p0/m,z26.s,z30.s
fmla z1.s,p0/m,z29.s,z30.s
ld1rw {z31.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z26.s,z31.s
fmla z3.s,p0/m,z29.s,z31.s
add x1,x1,x21
ld1w {z8.s}, p0/z, [x2, #2, MUL VL]
fmopa za0.s,p0/m,p0/m,z27.s,z8.s
fmopa za2.s,p0/m,p0/m,z28.s,z8.s
ld1rw {z9.s}, p0/z, [x1]
fmla z0.s,p0/m,z8.s,z9.s
ld1rw {z10.s}, p0/z, [x1, #4]
add x1,x1,x10
ld1w {z11.s}, p0/z, [x2, #3, MUL VL]
fmla z2.s,p0/m,z8.s,z10.s
fmopa za1.s,p0/m,p0/m,z27.s,z11.s
fmopa za3.s,p0/m,p0/m,z28.s,z11.s
add x1,x1,x20
fmla z1.s,p0/m,z11.s,z9.s
fmla z3.s,p0/m,z11.s,z10.s
incb x2, ALL, MUL #4
add x1,x1,x9
.ukr7_done:
cbz x23,.ukr7_taildone
.ukr7_tail:
add x23,x23,#-1
ld1w {z4.s}, p0/z, [x1]
ld1w {z5.s}, p0/z, [x1, #1, MUL VL]
incb x1, ALL, MUL #2
ld1w {z6.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z4.s,z6.s
fmopa za2.s,p0/m,p0/m,z5.s,z6.s
ld1w {z17.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z4.s,z17.s
fmopa za3.s,p0/m,p0/m,z5.s,z17.s
ld1rw {z18.s}, p0/z, [x1]
fmla z0.s,p0/m,z6.s,z18.s
fmla z1.s,p0/m,z17.s,z18.s
ld1rw {z19.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z6.s,z19.s
fmla z3.s,p0/m,z17.s,z19.s
decb x1, ALL, MUL #2
add x1,x1,#8
incb x1, ALL, MUL #2
incb x2, ALL, MUL #2
cbnz x23,.ukr7_tail
.ukr7_taildone:
ldr s4, [x5]
fmov s5,wzr
fcmp s4,s5
b.ne .ukr0_try0
ldr s4, [x4]
mov x0,#1065353216
fmov s5,w0
fcmp s4,s5
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr s4, [x5]
mov x0,#1065353216
fmov s5,w0
fcmp s4,s5
b.ne .ukr0_try2
ldr s4, [x4]
mov x0,#1065353216
fmov s5,w0
fcmp s4,s5
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr s4, [x4]
mov x0,#1065353216
fmov s5,w0
fcmp s4,s5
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
add x1,x1,#-4
st1w {za0h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 0]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 0]}, p0, [x0]
add x0,x0,x16
st1w {za0h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 1]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 1]}, p0, [x0]
add x0,x0,x16
st1w {za0h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 2]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 2]}, p0, [x0]
add x0,x0,x16
st1w {za0h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 3]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 3]}, p0, [x0]
add x0,x0,x16
add x12,x12,#4
cbnz x1,.ukr1_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1w {z0.s}, p0, [x0]
st1w {z1.s}, p0, [x0, #1, MUL VL]
st1w {z2.s}, p0, [x0, x22, lsl #2]
add x0,x0,x6
st1w {z3.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z4.s}, p0/z, [x4]
.ukr2_slices:
add x1,x1,#-4
mova z5.s,p0/m,za0h.s[w12,0]
mova z6.s,p0/m,za1h.s[w12,0]
fmul z7.s,z5.s,z4.s
fmul z16.s,z6.s,z4.s
st1w {z7.s}, p0, [x0]
mova z17.s,p0/m,za2h.s[w12,0]
mova z18.s,p0/m,za3h.s[w12,0]
fmul z19.s,z17.s,z4.s
fmul z20.s,z18.s,z4.s
st1w {z16.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
mova z21.s,p0/m,za0h.s[w12,1]
mova z22.s,p0/m,za1h.s[w12,1]
fmul z23.s,z21.s,z4.s
fmul z24.s,z22.s,z4.s
st1w {z19.s}, p0, [x0]
st1w {z20.s}, p0, [x0, #1, MUL VL]
mova z25.s,p0/m,za2h.s[w12,1]
mova z26.s,p0/m,za3h.s[w12,1]
fmul z27.s,z25.s,z4.s
fmul z28.s,z26.s,z4.s
add x0,x0,x17
st1w {z23.s}, p0, [x0]
mova z29.s,p0/m,za0h.s[w12,2]
mova z30.s,p0/m,za1h.s[w12,2]
fmul z31.s,z29.s,z4.s
fmul z8.s,z30.s,z4.s
st1w {z24.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
mova z9.s,p0/m,za2h.s[w12,2]
mova z10.s,p0/m,za3h.s[w12,2]
fmul z11.s,z9.s,z4.s
fmul z12.s,z10.s,z4.s
st1w {z27.s}, p0, [x0]
st1w {z28.s}, p0, [x0, #1, MUL VL]
mova z13.s,p0/m,za0h.s[w12,3]
mova z14.s,p0/m,za1h.s[w12,3]
fmul z15.s,z13.s,z4.s
fmul z7.s,z14.s,z4.s
add x0,x0,x17
st1w {z31.s}, p0, [x0]
mova z5.s,p0/m,za2h.s[w12,3]
mova z6.s,p0/m,za3h.s[w12,3]
fmul z16.s,z5.s,z4.s
fmul z19.s,z6.s,z4.s
st1w {z8.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1w {z11.s}, p0, [x0]
st1w {z12.s}, p0, [x0, #1, MUL VL]
add x0,x0,x17
st1w {z15.s}, p0, [x0]
st1w {z7.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1w {z16.s}, p0, [x0]
st1w {z19.s}, p0, [x0, #1, MUL VL]
add x0,x0,x17
add x12,x12,#4
cbnz x1,.ukr2_slices
fmul z5.s,z0.s,z4.s
fmul z0.s,z1.s,z4.s
fmul z1.s,z2.s,z4.s
fmul z2.s,z3.s,z4.s
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1w {z5.s}, p0, [x0]
st1w {z0.s}, p0, [x0, #1, MUL VL]
st1w {z1.s}, p0, [x0, x22, lsl #2]
add x0,x0,x6
st1w {z2.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-4
mova z4.s,p0/m,za0h.s[w12,0]
ld1w {z5.s}, p0/z, [x0]
mova z6.s,p0/m,za1h.s[w12,0]
fadd z5.s,z4.s,z5.s
ld1w {z7.s}, p0/z, [x0, #1, MUL VL]
mova z16.s,p0/m,za2h.s[w12,0]
fadd z7.s,z6.s,z7.s
add x0,x0,x8
st1w {z5.s}, p0, [x3]
mova z17.s,p0/m,za3h.s[w12,0]
st1w {z7.s}, p0, [x3, #1, MUL VL]
mova z18.s,p0/m,za0h.s[w12,1]
mova z19.s,p0/m,za1h.s[w12,1]
ld1w {z20.s}, p0/z, [x0]
add x3,x3,x8
mova z21.s,p0/m,za2h.s[w12,1]
mova z22.s,p0/m,za3h.s[w12,1]
fadd z20.s,z16.s,z20.s
ld1w {z23.s}, p0/z, [x0, #1, MUL VL]
mova z24.s,p0/m,za0h.s[w12,2]
fadd z23.s,z17.s,z23.s
add x0,x0,x17
st1w {z20.s}, p0, [x3]
mova z25.s,p0/m,za1h.s[w12,2]
st1w {z23.s}, p0, [x3, #1, MUL VL]
mova z26.s,p0/m,za2h.s[w12,2]
mova z27.s,p0/m,za3h.s[w12,2]
ld1w {z28.s}, p0/z, [x0]
add x3,x3,x17
mova z29.s,p0/m,za0h.s[w12,3]
mova z30.s,p0/m,za1h.s[w12,3]
fadd z28.s,z18.s,z28.s
ld1w {z31.s}, p0/z, [x0, #1, MUL VL]
mova z4.s,p0/m,za2h.s[w12,3]
fadd z31.s,z19.s,z31.s
add x0,x0,x8
st1w {z28.s}, p0, [x3]
mova z6.s,p0/m,za3h.s[w12,3]
st1w {z31.s}, p0, [x3, #1, MUL VL]
ld1w {z8.s}, p0/z, [x0]
add x3,x3,x8
fadd z8.s,z21.s,z8.s
ld1w {z9.s}, p0/z, [x0, #1, MUL VL]
fadd z9.s,z22.s,z9.s
add x0,x0,x17
st1w {z8.s}, p0, [x3]
st1w {z9.s}, p0, [x3, #1, MUL VL]
ld1w {z10.s}, p0/z, [x0]
add x3,x3,x17
fadd z10.s,z24.s,z10.s
ld1w {z11.s}, p0/z, [x0, #1, MUL VL]
fadd z11.s,z25.s,z11.s
add x0,x0,x8
st1w {z10.s}, p0, [x3]
st1w {z11.s}, p0, [x3, #1, MUL VL]
ld1w {z12.s}, p0/z, [x0]
add x3,x3,x8
fadd z12.s,z26.s,z12.s
ld1w {z13.s}, p0/z, [x0, #1, MUL VL]
fadd z13.s,z27.s,z13.s
add x0,x0,x17
st1w {z12.s}, p0, [x3]
st1w {z13.s}, p0, [x3, #1, MUL VL]
ld1w {z14.s}, p0/z, [x0]
add x3,x3,x17
fadd z14.s,z29.s,z14.s
ld1w {z15.s}, p0/z, [x0, #1, MUL VL]
fadd z15.s,z30.s,z15.s
add x0,x0,x8
st1w {z14.s}, p0, [x3]
st1w {z15.s}, p0, [x3, #1, MUL VL]
ld1w {z5.s}, p0/z, [x0]
add x3,x3,x8
fadd z5.s,z4.s,z5.s
ld1w {z7.s}, p0/z, [x0, #1, MUL VL]
fadd z7.s,z6.s,z7.s
st1w {z5.s}, p0, [x3]
add x0,x0,x17
st1w {z7.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr3_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z4.s}, p0/z, [x0]
fadd z4.s,z0.s,z4.s
mov x3,x0
st1w {z4.s}, p0, [x3]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fadd z0.s,z1.s,z0.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
ld1w {z0.s}, p0/z, [x0, x22, lsl #2]
fadd z0.s,z2.s,z0.s
add x0,x0,x6
st1w {z0.s}, p0, [x3, x22, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.s,z3.s,z0.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z4.s}, p0/z, [x4]
.ukr4_slices:
add x1,x1,#-4
mova z5.s,p0/m,za0h.s[w12,0]
ld1w {z6.s}, p0/z, [x0]
mova z7.s,p0/m,za1h.s[w12,0]
fmla z6.s,p0/m,z5.s,z4.s
ld1w {z16.s}, p0/z, [x0, #1, MUL VL]
mova z17.s,p0/m,za2h.s[w12,0]
fmla z16.s,p0/m,z7.s,z4.s
add x0,x0,x8
st1w {z6.s}, p0, [x3]
mova z18.s,p0/m,za3h.s[w12,0]
st1w {z16.s}, p0, [x3, #1, MUL VL]
mova z19.s,p0/m,za0h.s[w12,1]
mova z20.s,p0/m,za1h.s[w12,1]
ld1w {z21.s}, p0/z, [x0]
add x3,x3,x8
mova z22.s,p0/m,za2h.s[w12,1]
mova z23.s,p0/m,za3h.s[w12,1]
fmla z21.s,p0/m,z17.s,z4.s
ld1w {z24.s}, p0/z, [x0, #1, MUL VL]
mova z25.s,p0/m,za0h.s[w12,2]
fmla z24.s,p0/m,z18.s,z4.s
add x0,x0,x17
st1w {z21.s}, p0, [x3]
mova z26.s,p0/m,za1h.s[w12,2]
st1w {z24.s}, p0, [x3, #1, MUL VL]
mova z27.s,p0/m,za2h.s[w12,2]
mova z28.s,p0/m,za3h.s[w12,2]
ld1w {z29.s}, p0/z, [x0]
add x3,x3,x17
mova z30.s,p0/m,za0h.s[w12,3]
mova z31.s,p0/m,za1h.s[w12,3]
fmla z29.s,p0/m,z19.s,z4.s
ld1w {z8.s}, p0/z, [x0, #1, MUL VL]
mova z5.s,p0/m,za2h.s[w12,3]
fmla z8.s,p0/m,z20.s,z4.s
add x0,x0,x8
st1w {z29.s}, p0, [x3]
mova z7.s,p0/m,za3h.s[w12,3]
st1w {z8.s}, p0, [x3, #1, MUL VL]
ld1w {z9.s}, p0/z, [x0]
add x3,x3,x8
fmla z9.s,p0/m,z22.s,z4.s
ld1w {z10.s}, p0/z, [x0, #1, MUL VL]
fmla z10.s,p0/m,z23.s,z4.s
add x0,x0,x17
st1w {z9.s}, p0, [x3]
st1w {z10.s}, p0, [x3, #1, MUL VL]
ld1w {z11.s}, p0/z, [x0]
add x3,x3,x17
fmla z11.s,p0/m,z25.s,z4.s
ld1w {z12.s}, p0/z, [x0, #1, MUL VL]
fmla z12.s,p0/m,z26.s,z4.s
add x0,x0,x8
st1w {z11.s}, p0, [x3]
st1w {z12.s}, p0, [x3, #1, MUL VL]
ld1w {z13.s}, p0/z, [x0]
add x3,x3,x8
fmla z13.s,p0/m,z27.s,z4.s
ld1w {z14.s}, p0/z, [x0, #1, MUL VL]
fmla z14.s,p0/m,z28.s,z4.s
add x0,x0,x17
st1w {z13.s}, p0, [x3]
st1w {z14.s}, p0, [x3, #1, MUL VL]
ld1w {z15.s}, p0/z, [x0]
add x3,x3,x17
fmla z15.s,p0/m,z30.s,z4.s
ld1w {z6.s}, p0/z, [x0, #1, MUL VL]
fmla z6.s,p0/m,z31.s,z4.s
add x0,x0,x8
st1w {z15.s}, p0, [x3]
st1w {z6.s}, p0, [x3, #1, MUL VL]
ld1w {z16.s}, p0/z, [x0]
add x3,x3,x8
fmla z16.s,p0/m,z5.s,z4.s
ld1w {z21.s}, p0/z, [x0, #1, MUL VL]
fmla z21.s,p0/m,z7.s,z4.s
st1w {z16.s}, p0, [x3]
add x0,x0,x17
st1w {z21.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr4_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z5.s}, p0/z, [x0]
fmla z5.s,p0/m,z0.s,z4.s
mov x3,x0
st1w {z5.s}, p0, [x3]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z0.s,p0/m,z1.s,z4.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
ld1w {z0.s}, p0/z, [x0, x22, lsl #2]
fmla z0.s,p0/m,z2.s,z4.s
add x0,x0,x6
st1w {z0.s}, p0, [x3, x22, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.s,p0/m,z3.s,z4.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z4.s}, p0/z, [x5]
.ukr5_slices:
add x1,x1,#-4
mova z5.s,p0/m,za0h.s[w12,0]
ld1w {z6.s}, p0/z, [x0]
mova z7.s,p0/m,za1h.s[w12,0]
fmla z5.s,p0/m,z6.s,z4.s
ld1w {z16.s}, p0/z, [x0, #1, MUL VL]
mova z17.s,p0/m,za2h.s[w12,0]
fmla z7.s,p0/m,z16.s,z4.s
add x0,x0,x8
st1w {z5.s}, p0, [x3]
mova z18.s,p0/m,za3h.s[w12,0]
st1w {z7.s}, p0, [x3, #1, MUL VL]
mova za0h.s[w12,0],p0/m,z5.s
mova za1h.s[w12,0],p0/m,z7.s
ld1w {z19.s}, p0/z, [x0]
add x3,x3,x8
mova z20.s,p0/m,za0h.s[w12,1]
mova z21.s,p0/m,za1h.s[w12,1]
fmla z17.s,p0/m,z19.s,z4.s
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
fmla z18.s,p0/m,z22.s,z4.s
add x0,x0,x17
st1w {z17.s}, p0, [x3]
mova za2h.s[w12,0],p0/m,z17.s
st1w {z18.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,0],p0/m,z18.s
mova z23.s,p0/m,za2h.s[w12,1]
ld1w {z24.s}, p0/z, [x0]
add x3,x3,x17
mova z25.s,p0/m,za3h.s[w12,1]
fmla z20.s,p0/m,z24.s,z4.s
ld1w {z26.s}, p0/z, [x0, #1, MUL VL]
fmla z21.s,p0/m,z26.s,z4.s
add x0,x0,x8
st1w {z20.s}, p0, [x3]
mova za0h.s[w12,1],p0/m,z20.s
st1w {z21.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,1],p0/m,z21.s
mova z27.s,p0/m,za0h.s[w12,2]
ld1w {z28.s}, p0/z, [x0]
add x3,x3,x8
mova z29.s,p0/m,za1h.s[w12,2]
fmla z23.s,p0/m,z28.s,z4.s
ld1w {z30.s}, p0/z, [x0, #1, MUL VL]
fmla z25.s,p0/m,z30.s,z4.s
add x0,x0,x17
st1w {z23.s}, p0, [x3]
mova za2h.s[w12,1],p0/m,z23.s
st1w {z25.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,1],p0/m,z25.s
mova z31.s,p0/m,za2h.s[w12,2]
ld1w {z8.s}, p0/z, [x0]
add x3,x3,x17
mova z9.s,p0/m,za3h.s[w12,2]
fmla z27.s,p0/m,z8.s,z4.s
ld1w {z10.s}, p0/z, [x0, #1, MUL VL]
fmla z29.s,p0/m,z10.s,z4.s
add x0,x0,x8
st1w {z27.s}, p0, [x3]
mova za0h.s[w12,2],p0/m,z27.s
st1w {z29.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,2],p0/m,z29.s
mova z11.s,p0/m,za0h.s[w12,3]
ld1w {z12.s}, p0/z, [x0]
add x3,x3,x8
mova z13.s,p0/m,za1h.s[w12,3]
fmla z31.s,p0/m,z12.s,z4.s
ld1w {z14.s}, p0/z, [x0, #1, MUL VL]
fmla z9.s,p0/m,z14.s,z4.s
add x0,x0,x17
st1w {z31.s}, p0, [x3]
mova za2h.s[w12,2],p0/m,z31.s
st1w {z9.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,2],p0/m,z9.s
mova z5.s,p0/m,za2h.s[w12,3]
ld1w {z15.s}, p0/z, [x0]
add x3,x3,x17
mova z7.s,p0/m,za3h.s[w12,3]
fmla z11.s,p0/m,z15.s,z4.s
ld1w {z6.s}, p0/z, [x0, #1, MUL VL]
fmla z13.s,p0/m,z6.s,z4.s
add x0,x0,x8
st1w {z11.s}, p0, [x3]
mova za0h.s[w12,3],p0/m,z11.s
ld1w {z16.s}, p0/z, [x0]
mova za1h.s[w12,3],p0/m,z13.s
fmla z5.s,p0/m,z16.s,z4.s
ld1w {z19.s}, p0/z, [x0, #1, MUL VL]
st1w {z13.s}, p0, [x3, #1, MUL VL]
mova za2h.s[w12,3],p0/m,z5.s
add x0,x0,x17
fmla z7.s,p0/m,z19.s,z4.s
add x3,x3,x8
mova za3h.s[w12,3],p0/m,z7.s
st1w {z5.s}, p0, [x3]
st1w {z7.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr5_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z5.s}, p0/z, [x0]
mov x3,x0
ld1w {z6.s}, p0/z, [x0, #1, MUL VL]
ld1w {z7.s}, p0/z, [x0, x22, lsl #2]
fmla z0.s,p0/m,z5.s,z4.s
st1w {z0.s}, p0, [x3]
fmla z1.s,p0/m,z6.s,z4.s
st1w {z1.s}, p0, [x3, #1, MUL VL]
fmla z2.s,p0/m,z7.s,z4.s
st1w {z2.s}, p0, [x3, x22, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z3.s,p0/m,z0.s,z4.s
add x3,x3,x6
st1w {z3.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z4.s}, p0/z, [x5]
ld1rw {z5.s}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-4
ld1w {z6.s}, p0/z, [x0]
mova z7.s,p0/m,za0h.s[w12,0]
mova z16.s,p0/m,za1h.s[w12,0]
fmul z6.s,z6.s,z4.s
ld1w {z17.s}, p0/z, [x0, #1, MUL VL]
mova z18.s,p0/m,za2h.s[w12,0]
fmul z17.s,z17.s,z4.s
fmla z6.s,p0/m,z7.s,z5.s
add x0,x0,x8
ld1w {z19.s}, p0/z, [x0]
mova z20.s,p0/m,za3h.s[w12,0]
mova z21.s,p0/m,za0h.s[w12,1]
fmla z17.s,p0/m,z16.s,z5.s
fmul z19.s,z19.s,z4.s
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
st1w {z6.s}, p0, [x3]
add x0,x0,x17
mova z23.s,p0/m,za1h.s[w12,1]
mova z24.s,p0/m,za2h.s[w12,1]
fmul z22.s,z22.s,z4.s
fmla z19.s,p0/m,z18.s,z5.s
st1w {z17.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z25.s}, p0/z, [x0]
mova z26.s,p0/m,za3h.s[w12,1]
mova z27.s,p0/m,za0h.s[w12,2]
fmla z22.s,p0/m,z20.s,z5.s
fmul z25.s,z25.s,z4.s
ld1w {z28.s}, p0/z, [x0, #1, MUL VL]
st1w {z19.s}, p0, [x3]
add x0,x0,x8
mova z29.s,p0/m,za1h.s[w12,2]
mova z30.s,p0/m,za2h.s[w12,2]
fmul z28.s,z28.s,z4.s
fmla z25.s,p0/m,z21.s,z5.s
st1w {z22.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
ld1w {z31.s}, p0/z, [x0]
mova z8.s,p0/m,za3h.s[w12,2]
mova z9.s,p0/m,za0h.s[w12,3]
fmla z28.s,p0/m,z23.s,z5.s
fmul z31.s,z31.s,z4.s
ld1w {z10.s}, p0/z, [x0, #1, MUL VL]
st1w {z25.s}, p0, [x3]
add x0,x0,x17
mova z7.s,p0/m,za1h.s[w12,3]
mova z16.s,p0/m,za2h.s[w12,3]
fmul z10.s,z10.s,z4.s
fmla z31.s,p0/m,z24.s,z5.s
st1w {z28.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z11.s}, p0/z, [x0]
mova z18.s,p0/m,za3h.s[w12,3]
fmla z10.s,p0/m,z26.s,z5.s
fmul z11.s,z11.s,z4.s
ld1w {z12.s}, p0/z, [x0, #1, MUL VL]
st1w {z31.s}, p0, [x3]
add x0,x0,x8
fmul z12.s,z12.s,z4.s
fmla z11.s,p0/m,z27.s,z5.s
st1w {z10.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
ld1w {z13.s}, p0/z, [x0]
fmla z12.s,p0/m,z29.s,z5.s
fmul z13.s,z13.s,z4.s
ld1w {z14.s}, p0/z, [x0, #1, MUL VL]
st1w {z11.s}, p0, [x3]
add x0,x0,x17
fmul z14.s,z14.s,z4.s
fmla z13.s,p0/m,z30.s,z5.s
st1w {z12.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z15.s}, p0/z, [x0]
fmla z14.s,p0/m,z8.s,z5.s
fmul z15.s,z15.s,z4.s
ld1w {z6.s}, p0/z, [x0, #1, MUL VL]
st1w {z13.s}, p0, [x3]
add x0,x0,x8
fmul z6.s,z6.s,z4.s
fmla z15.s,p0/m,z9.s,z5.s
st1w {z14.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
ld1w {z17.s}, p0/z, [x0]
fmla z6.s,p0/m,z7.s,z5.s
fmul z17.s,z17.s,z4.s
ld1w {z19.s}, p0/z, [x0, #1, MUL VL]
st1w {z15.s}, p0, [x3]
add x0,x0,x17
fmul z19.s,z19.s,z4.s
fmla z17.s,p0/m,z16.s,z5.s
st1w {z6.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
fmla z19.s,p0/m,z18.s,z5.s
st1w {z17.s}, p0, [x3]
st1w {z19.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr6_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z6.s}, p0/z, [x0]
mov x3,x0
ld1w {z7.s}, p0/z, [x0, #1, MUL VL]
ld1w {z16.s}, p0/z, [x0, x22, lsl #2]
fmul z6.s,z6.s,z4.s
fmla z6.s,p0/m,z0.s,z5.s
st1w {z6.s}, p0, [x3]
fmul z7.s,z7.s,z4.s
fmla z7.s,p0/m,z1.s,z5.s
st1w {z7.s}, p0, [x3, #1, MUL VL]
fmul z16.s,z16.s,z4.s
fmla z16.s,p0/m,z2.s,z5.s
st1w {z16.s}, p0, [x3, x22, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmul z0.s,z0.s,z4.s
fmla z0.s,p0/m,z3.s,z5.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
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
.size bli_sgemm_ukrgen_sme_sf_2vx2v_2x2v_asm, .-bli_sgemm_ukrgen_sme_sf_2vx2v_2x2v_asm
.section .note.GNU-stack,"",%progbits


### bli_sgemm_ukrgen_sme_sf_2vx2v_4x2v
.text
.global bli_sgemm_ukrgen_sme_sf_2vx2v_4x2v_asm
.type bli_sgemm_ukrgen_sme_sf_2vx2v_4x2v_asm, %function
bli_sgemm_ukrgen_sme_sf_2vx2v_4x2v_asm:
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
str x26, [sp, #56]
.cfi_rel_offset x26, 56
str d8, [sp, #64]
.cfi_rel_offset d8, 64
str d9, [sp, #72]
.cfi_rel_offset d9, 72
str d10, [sp, #80]
.cfi_rel_offset d10, 80
str d11, [sp, #88]
.cfi_rel_offset d11, 88
str d12, [sp, #96]
.cfi_rel_offset d12, 96
str d13, [sp, #104]
.cfi_rel_offset d13, 104
str d14, [sp, #112]
.cfi_rel_offset d14, 112
str d15, [sp, #120]
.cfi_rel_offset d15, 120
# x0 = k
# x1 = base(A)
# x2 = base(B)
# x3 = base(C)
# x4 = base(alpha)
# x5 = base(beta)
# x6 = stride(C,m)
smstart
ptrue p0.s
cntw x7
mul x8,x7,x6
mov x9,#-32
decb x9, ALL, MUL #3
mov x10,#-48
decb x10, ALL, MUL #8
mov x11,#0
decb x11, ALL, MUL #1
add x11,x11,x8
mov x16,x6
decb x16, ALL, MUL #1
sub x16,x16,x8
mov x17,x6
sub x17,x17,x8
mov x19,#-32
decb x19, ALL, MUL #2
mov x20,#32
incb x20, ALL, MUL #4
mov x21,#32
incb x21, ALL, MUL #5
mov x22,#64
incb x22, ALL, MUL #8
mov x23,#16
incb x23, ALL, MUL #2
lsr x24,x6,#2
and x25,x0,#3
lsr x0,x0,#2
zero {za0.s}
zero {za1.s}
zero {za2.s}
zero {za3.s}
dup z0.s,#0
dup z1.s,#0
dup z2.s,#0
dup z3.s,#0
dup z4.s,#0
dup z5.s,#0
dup z6.s,#0
dup z7.s,#0
cbz x0,.ukr7_done
ld1w {z16.s}, p0/z, [x1]
ld1w {z17.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x23
ld1w {z18.s}, p0/z, [x2]
ld1w {z19.s}, p0/z, [x1]
ld1w {z20.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,#-16
ld1w {z21.s}, p0/z, [x2, #1, MUL VL]
ld1w {z22.s}, p0/z, [x2, #2, MUL VL]
ld1w {z23.s}, p0/z, [x2, #3, MUL VL]
ld1rw {z24.s}, p0/z, [x1]
ld1rw {z25.s}, p0/z, [x1, #4]
ld1rw {z26.s}, p0/z, [x1, #8]
ld1rw {z27.s}, p0/z, [x1, #12]
decb x1, ALL, MUL #2
incb x2, ALL, MUL #4
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmla z0.s,p0/m,z18.s,z24.s
fmla z1.s,p0/m,z21.s,z24.s
fmopa za0.s,p0/m,p0/m,z16.s,z18.s
fmopa za1.s,p0/m,p0/m,z16.s,z21.s
fmla z2.s,p0/m,z18.s,z25.s
fmla z3.s,p0/m,z21.s,z25.s
fmopa za2.s,p0/m,p0/m,z17.s,z18.s
fmopa za3.s,p0/m,p0/m,z17.s,z21.s
add x1,x1,x21
ld1w {z28.s}, p0/z, [x2]
fmla z4.s,p0/m,z18.s,z26.s
fmla z5.s,p0/m,z21.s,z26.s
fmopa za0.s,p0/m,p0/m,z19.s,z22.s
fmopa za1.s,p0/m,p0/m,z19.s,z23.s
ld1w {z29.s}, p0/z, [x1, #-1, MUL VL]
fmla z6.s,p0/m,z18.s,z27.s
fmla z7.s,p0/m,z21.s,z27.s
fmopa za2.s,p0/m,p0/m,z20.s,z22.s
fmopa za3.s,p0/m,p0/m,z20.s,z23.s
ld1w {z30.s}, p0/z, [x1]
fmopa za0.s,p0/m,p0/m,z29.s,z28.s
fmopa za2.s,p0/m,p0/m,z30.s,z28.s
add x1,x1,x23
ld1w {z31.s}, p0/z, [x2, #1, MUL VL]
ld1w {z8.s}, p0/z, [x1, #-1, MUL VL]
fmopa za1.s,p0/m,p0/m,z29.s,z31.s
fmopa za3.s,p0/m,p0/m,z30.s,z31.s
ld1w {z9.s}, p0/z, [x1]
add x1,x1,x9
ld1w {z10.s}, p0/z, [x2, #2, MUL VL]
fmopa za0.s,p0/m,p0/m,z8.s,z10.s
fmopa za2.s,p0/m,p0/m,z9.s,z10.s
ld1rw {z11.s}, p0/z, [x1]
fmla z0.s,p0/m,z22.s,z11.s
fmla z1.s,p0/m,z23.s,z11.s
ld1rw {z12.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z22.s,z12.s
fmla z3.s,p0/m,z23.s,z12.s
ld1rw {z13.s}, p0/z, [x1, #8]
ld1rw {z14.s}, p0/z, [x1, #12]
fmla z4.s,p0/m,z22.s,z13.s
fmla z5.s,p0/m,z23.s,z13.s
add x1,x1,x23
ld1w {z15.s}, p0/z, [x2, #3, MUL VL]
fmopa za1.s,p0/m,p0/m,z8.s,z15.s
fmopa za3.s,p0/m,p0/m,z9.s,z15.s
ld1rw {z24.s}, p0/z, [x1]
fmla z6.s,p0/m,z22.s,z14.s
fmla z7.s,p0/m,z23.s,z14.s
ld1rw {z25.s}, p0/z, [x1, #4]
ld1rw {z26.s}, p0/z, [x1, #8]
fmla z0.s,p0/m,z28.s,z24.s
fmla z1.s,p0/m,z31.s,z24.s
ld1rw {z27.s}, p0/z, [x1, #12]
add x1,x1,x23
ld1w {z18.s}, p0/z, [x2, #4, MUL VL]
fmla z2.s,p0/m,z28.s,z25.s
fmla z3.s,p0/m,z31.s,z25.s
ld1rw {z11.s}, p0/z, [x1]
ld1rw {z12.s}, p0/z, [x1, #4]
fmla z4.s,p0/m,z28.s,z26.s
fmla z5.s,p0/m,z31.s,z26.s
ld1rw {z13.s}, p0/z, [x1, #8]
ld1rw {z14.s}, p0/z, [x1, #12]
fmla z6.s,p0/m,z28.s,z27.s
fmla z7.s,p0/m,z31.s,z27.s
add x1,x1,#16
ld1w {z21.s}, p0/z, [x2, #5, MUL VL]
ld1w {z16.s}, p0/z, [x1]
fmla z0.s,p0/m,z10.s,z11.s
fmla z1.s,p0/m,z15.s,z11.s
ld1w {z17.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x23
ld1w {z22.s}, p0/z, [x2, #6, MUL VL]
fmla z2.s,p0/m,z10.s,z12.s
fmla z3.s,p0/m,z15.s,z12.s
ld1w {z19.s}, p0/z, [x1]
ld1w {z20.s}, p0/z, [x1, #1, MUL VL]
fmla z4.s,p0/m,z10.s,z13.s
fmla z5.s,p0/m,z15.s,z13.s
add x1,x1,#-16
ld1w {z23.s}, p0/z, [x2, #7, MUL VL]
ld1rw {z24.s}, p0/z, [x1]
incb x2, ALL, MUL #8
fmla z6.s,p0/m,z10.s,z14.s
fmla z7.s,p0/m,z15.s,z14.s
ld1rw {z25.s}, p0/z, [x1, #4]
ld1rw {z26.s}, p0/z, [x1, #8]
ld1rw {z27.s}, p0/z, [x1, #12]
decb x1, ALL, MUL #2
cbnz x0,.ukr7_loop
.ukr7_last:
fmla z0.s,p0/m,z18.s,z24.s
fmla z1.s,p0/m,z21.s,z24.s
fmopa za0.s,p0/m,p0/m,z16.s,z18.s
fmopa za1.s,p0/m,p0/m,z16.s,z21.s
fmla z2.s,p0/m,z18.s,z25.s
fmla z3.s,p0/m,z21.s,z25.s
fmopa za2.s,p0/m,p0/m,z17.s,z18.s
fmopa za3.s,p0/m,p0/m,z17.s,z21.s
add x1,x1,x20
ld1w {z28.s}, p0/z, [x2]
fmla z4.s,p0/m,z18.s,z26.s
fmla z5.s,p0/m,z21.s,z26.s
fmopa za0.s,p0/m,p0/m,z19.s,z22.s
fmopa za1.s,p0/m,p0/m,z19.s,z23.s
ld1w {z29.s}, p0/z, [x1]
fmla z6.s,p0/m,z18.s,z27.s
fmla z7.s,p0/m,z21.s,z27.s
fmopa za2.s,p0/m,p0/m,z20.s,z22.s
fmopa za3.s,p0/m,p0/m,z20.s,z23.s
ld1w {z30.s}, p0/z, [x1, #1, MUL VL]
fmopa za0.s,p0/m,p0/m,z29.s,z28.s
fmopa za2.s,p0/m,p0/m,z30.s,z28.s
add x1,x1,x23
ld1w {z31.s}, p0/z, [x2, #1, MUL VL]
ld1w {z8.s}, p0/z, [x1]
fmopa za1.s,p0/m,p0/m,z29.s,z31.s
fmopa za3.s,p0/m,p0/m,z30.s,z31.s
ld1w {z9.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x19
ld1w {z10.s}, p0/z, [x2, #2, MUL VL]
fmopa za0.s,p0/m,p0/m,z8.s,z10.s
fmopa za2.s,p0/m,p0/m,z9.s,z10.s
ld1rw {z11.s}, p0/z, [x1]
fmla z0.s,p0/m,z22.s,z11.s
fmla z1.s,p0/m,z23.s,z11.s
ld1rw {z12.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z22.s,z12.s
fmla z3.s,p0/m,z23.s,z12.s
ld1rw {z13.s}, p0/z, [x1, #8]
ld1rw {z14.s}, p0/z, [x1, #12]
fmla z4.s,p0/m,z22.s,z13.s
fmla z5.s,p0/m,z23.s,z13.s
add x1,x1,x23
ld1w {z15.s}, p0/z, [x2, #3, MUL VL]
fmopa za1.s,p0/m,p0/m,z8.s,z15.s
fmopa za3.s,p0/m,p0/m,z9.s,z15.s
ld1rw {z24.s}, p0/z, [x1]
incb x2, ALL, MUL #4
fmla z6.s,p0/m,z22.s,z14.s
fmla z7.s,p0/m,z23.s,z14.s
ld1rw {z25.s}, p0/z, [x1, #4]
ld1rw {z26.s}, p0/z, [x1, #8]
fmla z0.s,p0/m,z28.s,z24.s
fmla z1.s,p0/m,z31.s,z24.s
ld1rw {z27.s}, p0/z, [x1, #12]
add x1,x1,x23
fmla z2.s,p0/m,z28.s,z25.s
fmla z3.s,p0/m,z31.s,z25.s
ld1rw {z11.s}, p0/z, [x1]
fmla z4.s,p0/m,z28.s,z26.s
fmla z5.s,p0/m,z31.s,z26.s
ld1rw {z12.s}, p0/z, [x1, #4]
ld1rw {z13.s}, p0/z, [x1, #8]
fmla z6.s,p0/m,z28.s,z27.s
fmla z7.s,p0/m,z31.s,z27.s
ld1rw {z14.s}, p0/z, [x1, #12]
add x1,x1,x10
fmla z0.s,p0/m,z10.s,z11.s
fmla z1.s,p0/m,z15.s,z11.s
add x1,x1,x22
fmla z2.s,p0/m,z10.s,z12.s
fmla z3.s,p0/m,z15.s,z12.s
fmla z4.s,p0/m,z10.s,z13.s
fmla z5.s,p0/m,z15.s,z13.s
fmla z6.s,p0/m,z10.s,z14.s
fmla z7.s,p0/m,z15.s,z14.s
.ukr7_done:
cbz x25,.ukr7_taildone
.ukr7_tail:
add x25,x25,#-1
ld1w {z16.s}, p0/z, [x1]
ld1w {z17.s}, p0/z, [x1, #1, MUL VL]
incb x1, ALL, MUL #2
ld1w {z18.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z16.s,z18.s
fmopa za2.s,p0/m,p0/m,z17.s,z18.s
ld1w {z21.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z16.s,z21.s
fmopa za3.s,p0/m,p0/m,z17.s,z21.s
ld1rw {z24.s}, p0/z, [x1]
fmla z0.s,p0/m,z18.s,z24.s
fmla z1.s,p0/m,z21.s,z24.s
ld1rw {z25.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z18.s,z25.s
fmla z3.s,p0/m,z21.s,z25.s
ld1rw {z26.s}, p0/z, [x1, #8]
ld1rw {z27.s}, p0/z, [x1, #12]
fmla z4.s,p0/m,z18.s,z26.s
fmla z5.s,p0/m,z21.s,z26.s
decb x1, ALL, MUL #2
fmla z6.s,p0/m,z18.s,z27.s
fmla z7.s,p0/m,z21.s,z27.s
add x1,x1,#16
incb x1, ALL, MUL #2
incb x2, ALL, MUL #2
cbnz x25,.ukr7_tail
.ukr7_taildone:
ldr s16, [x5]
fmov s17,wzr
fcmp s16,s17
b.ne .ukr0_try0
ldr s16, [x4]
mov x0,#1065353216
fmov s17,w0
fcmp s16,s17
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr s16, [x5]
mov x0,#1065353216
fmov s17,w0
fcmp s16,s17
b.ne .ukr0_try2
ldr s16, [x4]
mov x0,#1065353216
fmov s17,w0
fcmp s16,s17
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr s16, [x4]
mov x0,#1065353216
fmov s17,w0
fcmp s16,s17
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
add x1,x1,#-4
st1w {za0h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 0]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 0]}, p0, [x0]
add x0,x0,x16
st1w {za0h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 1]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 1]}, p0, [x0]
add x0,x0,x16
st1w {za0h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 2]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 2]}, p0, [x0]
add x0,x0,x16
st1w {za0h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 3]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 3]}, p0, [x0]
add x0,x0,x16
add x12,x12,#4
cbnz x1,.ukr1_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1w {z0.s}, p0, [x0]
st1w {z1.s}, p0, [x0, #1, MUL VL]
st1w {z2.s}, p0, [x0, x24, lsl #2]
add x0,x0,x6
st1w {z3.s}, p0, [x0, #1, MUL VL]
st1w {z4.s}, p0, [x0, x24, lsl #2]
add x0,x0,x6
st1w {z5.s}, p0, [x0, #1, MUL VL]
st1w {z6.s}, p0, [x0, x24, lsl #2]
add x0,x0,x6
st1w {z7.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z16.s}, p0/z, [x4]
.ukr2_slices:
add x1,x1,#-4
mova z17.s,p0/m,za0h.s[w12,0]
mova z18.s,p0/m,za1h.s[w12,0]
fmul z19.s,z17.s,z16.s
fmul z20.s,z18.s,z16.s
st1w {z19.s}, p0, [x0]
mova z21.s,p0/m,za2h.s[w12,0]
mova z22.s,p0/m,za3h.s[w12,0]
fmul z23.s,z21.s,z16.s
fmul z24.s,z22.s,z16.s
st1w {z20.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
mova z25.s,p0/m,za0h.s[w12,1]
mova z26.s,p0/m,za1h.s[w12,1]
fmul z27.s,z25.s,z16.s
fmul z28.s,z26.s,z16.s
st1w {z23.s}, p0, [x0]
st1w {z24.s}, p0, [x0, #1, MUL VL]
mova z29.s,p0/m,za2h.s[w12,1]
mova z30.s,p0/m,za3h.s[w12,1]
fmul z31.s,z29.s,z16.s
fmul z8.s,z30.s,z16.s
add x0,x0,x17
st1w {z27.s}, p0, [x0]
mova z9.s,p0/m,za0h.s[w12,2]
mova z10.s,p0/m,za1h.s[w12,2]
fmul z11.s,z9.s,z16.s
fmul z12.s,z10.s,z16.s
st1w {z28.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
mova z13.s,p0/m,za2h.s[w12,2]
mova z14.s,p0/m,za3h.s[w12,2]
fmul z15.s,z13.s,z16.s
fmul z19.s,z14.s,z16.s
st1w {z31.s}, p0, [x0]
st1w {z8.s}, p0, [x0, #1, MUL VL]
mova z17.s,p0/m,za0h.s[w12,3]
mova z18.s,p0/m,za1h.s[w12,3]
fmul z20.s,z17.s,z16.s
fmul z23.s,z18.s,z16.s
add x0,x0,x17
st1w {z11.s}, p0, [x0]
mova z21.s,p0/m,za2h.s[w12,3]
mova z22.s,p0/m,za3h.s[w12,3]
fmul z24.s,z21.s,z16.s
fmul z27.s,z22.s,z16.s
st1w {z12.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1w {z15.s}, p0, [x0]
st1w {z19.s}, p0, [x0, #1, MUL VL]
add x0,x0,x17
st1w {z20.s}, p0, [x0]
st1w {z23.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1w {z24.s}, p0, [x0]
st1w {z27.s}, p0, [x0, #1, MUL VL]
add x0,x0,x17
add x12,x12,#4
cbnz x1,.ukr2_slices
fmul z17.s,z0.s,z16.s
fmul z0.s,z1.s,z16.s
fmul z1.s,z2.s,z16.s
fmul z2.s,z3.s,z16.s
fmul z3.s,z4.s,z16.s
sub x0,x0,x8
fmul z4.s,z5.s,z16.s
add x0,x0,x8, LSL #1
st1w {z17.s}, p0, [x0]
st1w {z0.s}, p0, [x0, #1, MUL VL]
fmul z0.s,z6.s,z16.s
fmul z5.s,z7.s,z16.s
st1w {z1.s}, p0, [x0, x24, lsl #2]
add x0,x0,x6
st1w {z2.s}, p0, [x0, #1, MUL VL]
st1w {z3.s}, p0, [x0, x24, lsl #2]
add x0,x0,x6
st1w {z4.s}, p0, [x0, #1, MUL VL]
st1w {z0.s}, p0, [x0, x24, lsl #2]
add x0,x0,x6
st1w {z5.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-4
mova z16.s,p0/m,za0h.s[w12,0]
ld1w {z17.s}, p0/z, [x0]
mova z18.s,p0/m,za1h.s[w12,0]
fadd z17.s,z16.s,z17.s
ld1w {z19.s}, p0/z, [x0, #1, MUL VL]
mova z20.s,p0/m,za2h.s[w12,0]
fadd z19.s,z18.s,z19.s
add x0,x0,x8
st1w {z17.s}, p0, [x3]
mova z21.s,p0/m,za3h.s[w12,0]
st1w {z19.s}, p0, [x3, #1, MUL VL]
mova z22.s,p0/m,za0h.s[w12,1]
mova z23.s,p0/m,za1h.s[w12,1]
ld1w {z24.s}, p0/z, [x0]
add x3,x3,x8
mova z25.s,p0/m,za2h.s[w12,1]
mova z26.s,p0/m,za3h.s[w12,1]
fadd z24.s,z20.s,z24.s
ld1w {z27.s}, p0/z, [x0, #1, MUL VL]
mova z28.s,p0/m,za0h.s[w12,2]
fadd z27.s,z21.s,z27.s
add x0,x0,x17
st1w {z24.s}, p0, [x3]
mova z29.s,p0/m,za1h.s[w12,2]
st1w {z27.s}, p0, [x3, #1, MUL VL]
mova z30.s,p0/m,za2h.s[w12,2]
mova z31.s,p0/m,za3h.s[w12,2]
ld1w {z8.s}, p0/z, [x0]
add x3,x3,x17
mova z16.s,p0/m,za0h.s[w12,3]
mova z18.s,p0/m,za1h.s[w12,3]
fadd z8.s,z22.s,z8.s
ld1w {z9.s}, p0/z, [x0, #1, MUL VL]
mova z20.s,p0/m,za2h.s[w12,3]
fadd z9.s,z23.s,z9.s
add x0,x0,x8
st1w {z8.s}, p0, [x3]
mova z21.s,p0/m,za3h.s[w12,3]
st1w {z9.s}, p0, [x3, #1, MUL VL]
ld1w {z10.s}, p0/z, [x0]
add x3,x3,x8
fadd z10.s,z25.s,z10.s
ld1w {z11.s}, p0/z, [x0, #1, MUL VL]
fadd z11.s,z26.s,z11.s
add x0,x0,x17
st1w {z10.s}, p0, [x3]
st1w {z11.s}, p0, [x3, #1, MUL VL]
ld1w {z12.s}, p0/z, [x0]
add x3,x3,x17
fadd z12.s,z28.s,z12.s
ld1w {z13.s}, p0/z, [x0, #1, MUL VL]
fadd z13.s,z29.s,z13.s
add x0,x0,x8
st1w {z12.s}, p0, [x3]
st1w {z13.s}, p0, [x3, #1, MUL VL]
ld1w {z14.s}, p0/z, [x0]
add x3,x3,x8
fadd z14.s,z30.s,z14.s
ld1w {z15.s}, p0/z, [x0, #1, MUL VL]
fadd z15.s,z31.s,z15.s
add x0,x0,x17
st1w {z14.s}, p0, [x3]
st1w {z15.s}, p0, [x3, #1, MUL VL]
ld1w {z17.s}, p0/z, [x0]
add x3,x3,x17
fadd z17.s,z16.s,z17.s
ld1w {z19.s}, p0/z, [x0, #1, MUL VL]
fadd z19.s,z18.s,z19.s
add x0,x0,x8
st1w {z17.s}, p0, [x3]
st1w {z19.s}, p0, [x3, #1, MUL VL]
ld1w {z24.s}, p0/z, [x0]
add x3,x3,x8
fadd z24.s,z20.s,z24.s
ld1w {z27.s}, p0/z, [x0, #1, MUL VL]
fadd z27.s,z21.s,z27.s
st1w {z24.s}, p0, [x3]
add x0,x0,x17
st1w {z27.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr3_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z16.s}, p0/z, [x0]
fadd z16.s,z0.s,z16.s
mov x3,x0
st1w {z16.s}, p0, [x3]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fadd z0.s,z1.s,z0.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
ld1w {z0.s}, p0/z, [x0, x24, lsl #2]
fadd z0.s,z2.s,z0.s
st1w {z0.s}, p0, [x3, x24, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fadd z0.s,z3.s,z0.s
ld1w {z1.s}, p0/z, [x0, x24, lsl #2]
fadd z1.s,z4.s,z1.s
add x3,x3,x6
add x0,x0,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x24, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.s,z5.s,z0.s
ld1w {z1.s}, p0/z, [x0, x24, lsl #2]
fadd z1.s,z6.s,z1.s
add x0,x0,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x24, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.s,z7.s,z0.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z16.s}, p0/z, [x4]
.ukr4_slices:
add x1,x1,#-4
mova z17.s,p0/m,za0h.s[w12,0]
ld1w {z18.s}, p0/z, [x0]
mova z19.s,p0/m,za1h.s[w12,0]
fmla z18.s,p0/m,z17.s,z16.s
ld1w {z20.s}, p0/z, [x0, #1, MUL VL]
mova z21.s,p0/m,za2h.s[w12,0]
fmla z20.s,p0/m,z19.s,z16.s
add x0,x0,x8
st1w {z18.s}, p0, [x3]
mova z22.s,p0/m,za3h.s[w12,0]
st1w {z20.s}, p0, [x3, #1, MUL VL]
mova z23.s,p0/m,za0h.s[w12,1]
mova z24.s,p0/m,za1h.s[w12,1]
ld1w {z25.s}, p0/z, [x0]
add x3,x3,x8
mova z26.s,p0/m,za2h.s[w12,1]
mova z27.s,p0/m,za3h.s[w12,1]
fmla z25.s,p0/m,z21.s,z16.s
ld1w {z28.s}, p0/z, [x0, #1, MUL VL]
mova z29.s,p0/m,za0h.s[w12,2]
fmla z28.s,p0/m,z22.s,z16.s
add x0,x0,x17
st1w {z25.s}, p0, [x3]
mova z30.s,p0/m,za1h.s[w12,2]
st1w {z28.s}, p0, [x3, #1, MUL VL]
mova z31.s,p0/m,za2h.s[w12,2]
mova z8.s,p0/m,za3h.s[w12,2]
ld1w {z9.s}, p0/z, [x0]
add x3,x3,x17
mova z17.s,p0/m,za0h.s[w12,3]
mova z19.s,p0/m,za1h.s[w12,3]
fmla z9.s,p0/m,z23.s,z16.s
ld1w {z10.s}, p0/z, [x0, #1, MUL VL]
mova z21.s,p0/m,za2h.s[w12,3]
fmla z10.s,p0/m,z24.s,z16.s
add x0,x0,x8
st1w {z9.s}, p0, [x3]
mova z22.s,p0/m,za3h.s[w12,3]
st1w {z10.s}, p0, [x3, #1, MUL VL]
ld1w {z11.s}, p0/z, [x0]
add x3,x3,x8
fmla z11.s,p0/m,z26.s,z16.s
ld1w {z12.s}, p0/z, [x0, #1, MUL VL]
fmla z12.s,p0/m,z27.s,z16.s
add x0,x0,x17
st1w {z11.s}, p0, [x3]
st1w {z12.s}, p0, [x3, #1, MUL VL]
ld1w {z13.s}, p0/z, [x0]
add x3,x3,x17
fmla z13.s,p0/m,z29.s,z16.s
ld1w {z14.s}, p0/z, [x0, #1, MUL VL]
fmla z14.s,p0/m,z30.s,z16.s
add x0,x0,x8
st1w {z13.s}, p0, [x3]
st1w {z14.s}, p0, [x3, #1, MUL VL]
ld1w {z15.s}, p0/z, [x0]
add x3,x3,x8
fmla z15.s,p0/m,z31.s,z16.s
ld1w {z18.s}, p0/z, [x0, #1, MUL VL]
fmla z18.s,p0/m,z8.s,z16.s
add x0,x0,x17
st1w {z15.s}, p0, [x3]
st1w {z18.s}, p0, [x3, #1, MUL VL]
ld1w {z20.s}, p0/z, [x0]
add x3,x3,x17
fmla z20.s,p0/m,z17.s,z16.s
ld1w {z25.s}, p0/z, [x0, #1, MUL VL]
fmla z25.s,p0/m,z19.s,z16.s
add x0,x0,x8
st1w {z20.s}, p0, [x3]
st1w {z25.s}, p0, [x3, #1, MUL VL]
ld1w {z28.s}, p0/z, [x0]
add x3,x3,x8
fmla z28.s,p0/m,z21.s,z16.s
ld1w {z9.s}, p0/z, [x0, #1, MUL VL]
fmla z9.s,p0/m,z22.s,z16.s
st1w {z28.s}, p0, [x3]
add x0,x0,x17
st1w {z9.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr4_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z17.s}, p0/z, [x0]
fmla z17.s,p0/m,z0.s,z16.s
mov x3,x0
st1w {z17.s}, p0, [x3]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z0.s,p0/m,z1.s,z16.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
ld1w {z0.s}, p0/z, [x0, x24, lsl #2]
fmla z0.s,p0/m,z2.s,z16.s
st1w {z0.s}, p0, [x3, x24, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z0.s,p0/m,z3.s,z16.s
ld1w {z1.s}, p0/z, [x0, x24, lsl #2]
fmla z1.s,p0/m,z4.s,z16.s
add x3,x3,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
add x0,x0,x6
st1w {z1.s}, p0, [x3, x24, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.s,p0/m,z5.s,z16.s
ld1w {z1.s}, p0/z, [x0, x24, lsl #2]
fmla z1.s,p0/m,z6.s,z16.s
add x0,x0,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x24, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.s,p0/m,z7.s,z16.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z16.s}, p0/z, [x5]
.ukr5_slices:
add x1,x1,#-4
mova z17.s,p0/m,za0h.s[w12,0]
ld1w {z18.s}, p0/z, [x0]
mova z19.s,p0/m,za1h.s[w12,0]
fmla z17.s,p0/m,z18.s,z16.s
ld1w {z20.s}, p0/z, [x0, #1, MUL VL]
mova z21.s,p0/m,za2h.s[w12,0]
fmla z19.s,p0/m,z20.s,z16.s
add x0,x0,x8
st1w {z17.s}, p0, [x3]
mova z22.s,p0/m,za3h.s[w12,0]
st1w {z19.s}, p0, [x3, #1, MUL VL]
mova za0h.s[w12,0],p0/m,z17.s
mova za1h.s[w12,0],p0/m,z19.s
ld1w {z23.s}, p0/z, [x0]
add x3,x3,x8
mova z24.s,p0/m,za0h.s[w12,1]
mova z25.s,p0/m,za1h.s[w12,1]
fmla z21.s,p0/m,z23.s,z16.s
ld1w {z26.s}, p0/z, [x0, #1, MUL VL]
fmla z22.s,p0/m,z26.s,z16.s
add x0,x0,x17
st1w {z21.s}, p0, [x3]
mova za2h.s[w12,0],p0/m,z21.s
st1w {z22.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,0],p0/m,z22.s
mova z27.s,p0/m,za2h.s[w12,1]
ld1w {z28.s}, p0/z, [x0]
add x3,x3,x17
mova z29.s,p0/m,za3h.s[w12,1]
fmla z24.s,p0/m,z28.s,z16.s
ld1w {z30.s}, p0/z, [x0, #1, MUL VL]
fmla z25.s,p0/m,z30.s,z16.s
add x0,x0,x8
st1w {z24.s}, p0, [x3]
mova za0h.s[w12,1],p0/m,z24.s
st1w {z25.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,1],p0/m,z25.s
mova z31.s,p0/m,za0h.s[w12,2]
ld1w {z8.s}, p0/z, [x0]
add x3,x3,x8
mova z9.s,p0/m,za1h.s[w12,2]
fmla z27.s,p0/m,z8.s,z16.s
ld1w {z10.s}, p0/z, [x0, #1, MUL VL]
fmla z29.s,p0/m,z10.s,z16.s
add x0,x0,x17
st1w {z27.s}, p0, [x3]
mova za2h.s[w12,1],p0/m,z27.s
st1w {z29.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,1],p0/m,z29.s
mova z11.s,p0/m,za2h.s[w12,2]
ld1w {z12.s}, p0/z, [x0]
add x3,x3,x17
mova z13.s,p0/m,za3h.s[w12,2]
fmla z31.s,p0/m,z12.s,z16.s
ld1w {z14.s}, p0/z, [x0, #1, MUL VL]
fmla z9.s,p0/m,z14.s,z16.s
add x0,x0,x8
st1w {z31.s}, p0, [x3]
mova za0h.s[w12,2],p0/m,z31.s
st1w {z9.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,2],p0/m,z9.s
mova z17.s,p0/m,za0h.s[w12,3]
ld1w {z15.s}, p0/z, [x0]
add x3,x3,x8
mova z19.s,p0/m,za1h.s[w12,3]
fmla z11.s,p0/m,z15.s,z16.s
ld1w {z18.s}, p0/z, [x0, #1, MUL VL]
fmla z13.s,p0/m,z18.s,z16.s
add x0,x0,x17
st1w {z11.s}, p0, [x3]
mova za2h.s[w12,2],p0/m,z11.s
st1w {z13.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,2],p0/m,z13.s
mova z21.s,p0/m,za2h.s[w12,3]
ld1w {z20.s}, p0/z, [x0]
add x3,x3,x17
mova z22.s,p0/m,za3h.s[w12,3]
fmla z17.s,p0/m,z20.s,z16.s
ld1w {z23.s}, p0/z, [x0, #1, MUL VL]
fmla z19.s,p0/m,z23.s,z16.s
add x0,x0,x8
st1w {z17.s}, p0, [x3]
mova za0h.s[w12,3],p0/m,z17.s
ld1w {z26.s}, p0/z, [x0]
mova za1h.s[w12,3],p0/m,z19.s
fmla z21.s,p0/m,z26.s,z16.s
ld1w {z28.s}, p0/z, [x0, #1, MUL VL]
st1w {z19.s}, p0, [x3, #1, MUL VL]
mova za2h.s[w12,3],p0/m,z21.s
add x0,x0,x17
fmla z22.s,p0/m,z28.s,z16.s
add x3,x3,x8
mova za3h.s[w12,3],p0/m,z22.s
st1w {z21.s}, p0, [x3]
st1w {z22.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr5_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z17.s}, p0/z, [x0]
mov x3,x0
ld1w {z18.s}, p0/z, [x0, #1, MUL VL]
ld1w {z19.s}, p0/z, [x0, x24, lsl #2]
fmla z0.s,p0/m,z17.s,z16.s
st1w {z0.s}, p0, [x3]
fmla z1.s,p0/m,z18.s,z16.s
st1w {z1.s}, p0, [x3, #1, MUL VL]
fmla z2.s,p0/m,z19.s,z16.s
st1w {z2.s}, p0, [x3, x24, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
ld1w {z1.s}, p0/z, [x0, x24, lsl #2]
fmla z3.s,p0/m,z0.s,z16.s
add x3,x3,x6
st1w {z3.s}, p0, [x3, #1, MUL VL]
fmla z4.s,p0/m,z1.s,z16.s
st1w {z4.s}, p0, [x3, x24, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
ld1w {z1.s}, p0/z, [x0, x24, lsl #2]
fmla z5.s,p0/m,z0.s,z16.s
add x3,x3,x6
st1w {z5.s}, p0, [x3, #1, MUL VL]
fmla z6.s,p0/m,z1.s,z16.s
st1w {z6.s}, p0, [x3, x24, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z7.s,p0/m,z0.s,z16.s
add x3,x3,x6
st1w {z7.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z16.s}, p0/z, [x5]
ld1rw {z17.s}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-4
ld1w {z18.s}, p0/z, [x0]
mova z19.s,p0/m,za0h.s[w12,0]
mova z20.s,p0/m,za1h.s[w12,0]
fmul z18.s,z18.s,z16.s
ld1w {z21.s}, p0/z, [x0, #1, MUL VL]
mova z22.s,p0/m,za2h.s[w12,0]
fmul z21.s,z21.s,z16.s
fmla z18.s,p0/m,z19.s,z17.s
add x0,x0,x8
ld1w {z23.s}, p0/z, [x0]
mova z24.s,p0/m,za3h.s[w12,0]
mova z25.s,p0/m,za0h.s[w12,1]
fmla z21.s,p0/m,z20.s,z17.s
fmul z23.s,z23.s,z16.s
ld1w {z26.s}, p0/z, [x0, #1, MUL VL]
st1w {z18.s}, p0, [x3]
add x0,x0,x17
mova z27.s,p0/m,za1h.s[w12,1]
mova z28.s,p0/m,za2h.s[w12,1]
fmul z26.s,z26.s,z16.s
fmla z23.s,p0/m,z22.s,z17.s
st1w {z21.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z29.s}, p0/z, [x0]
mova z30.s,p0/m,za3h.s[w12,1]
mova z31.s,p0/m,za0h.s[w12,2]
fmla z26.s,p0/m,z24.s,z17.s
fmul z29.s,z29.s,z16.s
ld1w {z8.s}, p0/z, [x0, #1, MUL VL]
st1w {z23.s}, p0, [x3]
add x0,x0,x8
mova z9.s,p0/m,za1h.s[w12,2]
mova z10.s,p0/m,za2h.s[w12,2]
fmul z8.s,z8.s,z16.s
fmla z29.s,p0/m,z25.s,z17.s
st1w {z26.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
ld1w {z11.s}, p0/z, [x0]
mova z19.s,p0/m,za3h.s[w12,2]
mova z20.s,p0/m,za0h.s[w12,3]
fmla z8.s,p0/m,z27.s,z17.s
fmul z11.s,z11.s,z16.s
ld1w {z12.s}, p0/z, [x0, #1, MUL VL]
st1w {z29.s}, p0, [x3]
add x0,x0,x17
mova z22.s,p0/m,za1h.s[w12,3]
mova z24.s,p0/m,za2h.s[w12,3]
fmul z12.s,z12.s,z16.s
fmla z11.s,p0/m,z28.s,z17.s
st1w {z8.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z13.s}, p0/z, [x0]
mova z25.s,p0/m,za3h.s[w12,3]
fmla z12.s,p0/m,z30.s,z17.s
fmul z13.s,z13.s,z16.s
ld1w {z14.s}, p0/z, [x0, #1, MUL VL]
st1w {z11.s}, p0, [x3]
add x0,x0,x8
fmul z14.s,z14.s,z16.s
fmla z13.s,p0/m,z31.s,z17.s
st1w {z12.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
ld1w {z15.s}, p0/z, [x0]
fmla z14.s,p0/m,z9.s,z17.s
fmul z15.s,z15.s,z16.s
ld1w {z18.s}, p0/z, [x0, #1, MUL VL]
st1w {z13.s}, p0, [x3]
add x0,x0,x17
fmul z18.s,z18.s,z16.s
fmla z15.s,p0/m,z10.s,z17.s
st1w {z14.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z21.s}, p0/z, [x0]
fmla z18.s,p0/m,z19.s,z17.s
fmul z21.s,z21.s,z16.s
ld1w {z23.s}, p0/z, [x0, #1, MUL VL]
st1w {z15.s}, p0, [x3]
add x0,x0,x8
fmul z23.s,z23.s,z16.s
fmla z21.s,p0/m,z20.s,z17.s
st1w {z18.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
ld1w {z26.s}, p0/z, [x0]
fmla z23.s,p0/m,z22.s,z17.s
fmul z26.s,z26.s,z16.s
ld1w {z29.s}, p0/z, [x0, #1, MUL VL]
st1w {z21.s}, p0, [x3]
add x0,x0,x17
fmul z29.s,z29.s,z16.s
fmla z26.s,p0/m,z24.s,z17.s
st1w {z23.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
fmla z29.s,p0/m,z25.s,z17.s
st1w {z26.s}, p0, [x3]
st1w {z29.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr6_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z18.s}, p0/z, [x0]
mov x3,x0
ld1w {z19.s}, p0/z, [x0, #1, MUL VL]
ld1w {z20.s}, p0/z, [x0, x24, lsl #2]
fmul z18.s,z18.s,z16.s
fmla z18.s,p0/m,z0.s,z17.s
st1w {z18.s}, p0, [x3]
fmul z19.s,z19.s,z16.s
fmla z19.s,p0/m,z1.s,z17.s
st1w {z19.s}, p0, [x3, #1, MUL VL]
fmul z20.s,z20.s,z16.s
fmla z20.s,p0/m,z2.s,z17.s
st1w {z20.s}, p0, [x3, x24, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
ld1w {z1.s}, p0/z, [x0, x24, lsl #2]
fmul z0.s,z0.s,z16.s
fmla z0.s,p0/m,z3.s,z17.s
fmul z1.s,z1.s,z16.s
fmla z1.s,p0/m,z4.s,z17.s
add x0,x0,x6
add x3,x3,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x24, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmul z0.s,z0.s,z16.s
ld1w {z1.s}, p0/z, [x0, x24, lsl #2]
fmul z1.s,z1.s,z16.s
fmla z0.s,p0/m,z5.s,z17.s
add x0,x0,x6
ld1w {z2.s}, p0/z, [x0, #1, MUL VL]
fmla z1.s,p0/m,z6.s,z17.s
fmul z2.s,z2.s,z16.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x24, lsl #2]
fmla z2.s,p0/m,z7.s,z17.s
add x3,x3,x6
st1w {z2.s}, p0, [x3, #1, MUL VL]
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
ldr x26, [sp, #56]
.cfi_restore x26
ldr d8, [sp, #64]
.cfi_restore d8
ldr d9, [sp, #72]
.cfi_restore d9
ldr d10, [sp, #80]
.cfi_restore d10
ldr d11, [sp, #88]
.cfi_restore d11
ldr d12, [sp, #96]
.cfi_restore d12
ldr d13, [sp, #104]
.cfi_restore d13
ldr d14, [sp, #112]
.cfi_restore d14
ldr d15, [sp, #120]
.cfi_restore d15
add sp,sp,#128
.cfi_adjust_cfa_offset -128
ret
.cfi_endproc
.size bli_sgemm_ukrgen_sme_sf_2vx2v_4x2v_asm, .-bli_sgemm_ukrgen_sme_sf_2vx2v_4x2v_asm
.section .note.GNU-stack,"",%progbits


### bli_sgemm_ukrgen_sme_sf_2vx2v_6x2v
.text
.global bli_sgemm_ukrgen_sme_sf_2vx2v_6x2v_asm
.type bli_sgemm_ukrgen_sme_sf_2vx2v_6x2v_asm, %function
bli_sgemm_ukrgen_sme_sf_2vx2v_6x2v_asm:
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
# x6 = stride(C,m)
smstart
ptrue p0.s
cntw x7
mul x8,x7,x6
mov x9,#-56
decb x9, ALL, MUL #4
mov x10,#-72
decb x10, ALL, MUL #8
mov x11,#0
decb x11, ALL, MUL #1
add x11,x11,x8
mov x16,x6
decb x16, ALL, MUL #1
sub x16,x16,x8
mov x17,x6
sub x17,x17,x8
mov x19,#48
incb x19, ALL, MUL #4
mov x20,#96
incb x20, ALL, MUL #8
mov x21,#24
incb x21, ALL, MUL #2
mov x22,#8
incb x22, ALL, MUL #2
lsr x23,x6,#2
and x24,x0,#3
lsr x0,x0,#2
zero {za0.s}
zero {za1.s}
zero {za2.s}
zero {za3.s}
dup z0.s,#0
dup z1.s,#0
dup z2.s,#0
dup z3.s,#0
dup z4.s,#0
dup z5.s,#0
dup z6.s,#0
dup z7.s,#0
dup z16.s,#0
dup z17.s,#0
dup z18.s,#0
dup z19.s,#0
cbz x0,.ukr7_done
ld1w {z20.s}, p0/z, [x1]
ld1w {z21.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x21
ld1w {z22.s}, p0/z, [x2]
ld1w {z23.s}, p0/z, [x1]
ld1w {z24.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,#-24
ld1w {z25.s}, p0/z, [x2, #1, MUL VL]
ld1w {z26.s}, p0/z, [x2, #2, MUL VL]
ld1w {z27.s}, p0/z, [x2, #3, MUL VL]
ld1rw {z28.s}, p0/z, [x1]
ld1rw {z29.s}, p0/z, [x1, #4]
ld1rw {z30.s}, p0/z, [x1, #8]
ld1rw {z31.s}, p0/z, [x1, #12]
decb x1, ALL, MUL #2
incb x2, ALL, MUL #4
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.s,p0/m,p0/m,z20.s,z22.s
fmopa za1.s,p0/m,p0/m,z20.s,z25.s
fmla z0.s,p0/m,z22.s,z28.s
fmla z1.s,p0/m,z25.s,z28.s
fmopa za2.s,p0/m,p0/m,z21.s,z22.s
fmopa za3.s,p0/m,p0/m,z21.s,z25.s
fmla z2.s,p0/m,z22.s,z29.s
fmla z3.s,p0/m,z25.s,z29.s
add x1,x1,x19
ld1w {z8.s}, p0/z, [x2]
fmla z4.s,p0/m,z22.s,z30.s
fmla z5.s,p0/m,z25.s,z30.s
fmopa za0.s,p0/m,p0/m,z23.s,z26.s
fmopa za1.s,p0/m,p0/m,z23.s,z27.s
ld1w {z9.s}, p0/z, [x1]
fmla z6.s,p0/m,z22.s,z31.s
fmla z7.s,p0/m,z25.s,z31.s
fmopa za2.s,p0/m,p0/m,z24.s,z26.s
fmopa za3.s,p0/m,p0/m,z24.s,z27.s
ld1w {z10.s}, p0/z, [x1, #1, MUL VL]
fmopa za0.s,p0/m,p0/m,z9.s,z8.s
fmopa za2.s,p0/m,p0/m,z10.s,z8.s
add x1,x1,x21
ld1w {z11.s}, p0/z, [x2, #1, MUL VL]
ld1w {z20.s}, p0/z, [x1]
fmopa za1.s,p0/m,p0/m,z9.s,z11.s
fmopa za3.s,p0/m,p0/m,z10.s,z11.s
ld1w {z21.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x9
ld1w {z12.s}, p0/z, [x2, #2, MUL VL]
fmopa za0.s,p0/m,p0/m,z20.s,z12.s
fmopa za2.s,p0/m,p0/m,z21.s,z12.s
ld1rw {z13.s}, p0/z, [x1]
fmla z16.s,p0/m,z22.s,z13.s
fmla z17.s,p0/m,z25.s,z13.s
ld1rw {z14.s}, p0/z, [x1, #4]
fmla z18.s,p0/m,z22.s,z14.s
fmla z19.s,p0/m,z25.s,z14.s
add x1,x1,x22
ld1w {z15.s}, p0/z, [x2, #3, MUL VL]
fmopa za1.s,p0/m,p0/m,z20.s,z15.s
fmopa za3.s,p0/m,p0/m,z21.s,z15.s
ld1rw {z28.s}, p0/z, [x1]
fmla z0.s,p0/m,z26.s,z28.s
fmla z1.s,p0/m,z27.s,z28.s
ld1rw {z29.s}, p0/z, [x1, #4]
ld1rw {z30.s}, p0/z, [x1, #8]
fmla z2.s,p0/m,z26.s,z29.s
fmla z3.s,p0/m,z27.s,z29.s
ld1rw {z31.s}, p0/z, [x1, #12]
ld1rw {z13.s}, p0/z, [x1, #16]
fmla z4.s,p0/m,z26.s,z30.s
fmla z5.s,p0/m,z27.s,z30.s
ld1rw {z14.s}, p0/z, [x1, #20]
add x1,x1,x21
ld1w {z22.s}, p0/z, [x2, #4, MUL VL]
fmla z6.s,p0/m,z26.s,z31.s
fmla z7.s,p0/m,z27.s,z31.s
ld1rw {z28.s}, p0/z, [x1]
ld1rw {z29.s}, p0/z, [x1, #4]
fmla z16.s,p0/m,z26.s,z13.s
fmla z17.s,p0/m,z27.s,z13.s
ld1rw {z30.s}, p0/z, [x1, #8]
ld1rw {z31.s}, p0/z, [x1, #12]
fmla z18.s,p0/m,z26.s,z14.s
fmla z19.s,p0/m,z27.s,z14.s
ld1rw {z13.s}, p0/z, [x1, #16]
ld1rw {z14.s}, p0/z, [x1, #20]
fmla z0.s,p0/m,z8.s,z28.s
fmla z1.s,p0/m,z11.s,z28.s
add x1,x1,x21
ld1w {z25.s}, p0/z, [x2, #5, MUL VL]
ld1rw {z28.s}, p0/z, [x1]
fmla z2.s,p0/m,z8.s,z29.s
fmla z3.s,p0/m,z11.s,z29.s
ld1w {z26.s}, p0/z, [x2, #6, MUL VL]
ld1rw {z29.s}, p0/z, [x1, #4]
fmla z4.s,p0/m,z8.s,z30.s
fmla z5.s,p0/m,z11.s,z30.s
ld1w {z27.s}, p0/z, [x2, #7, MUL VL]
ld1rw {z30.s}, p0/z, [x1, #8]
incb x2, ALL, MUL #8
fmla z6.s,p0/m,z8.s,z31.s
fmla z7.s,p0/m,z11.s,z31.s
ld1rw {z31.s}, p0/z, [x1, #12]
fmla z16.s,p0/m,z8.s,z13.s
fmla z17.s,p0/m,z11.s,z13.s
ld1rw {z13.s}, p0/z, [x1, #16]
fmla z18.s,p0/m,z8.s,z14.s
fmla z19.s,p0/m,z11.s,z14.s
ld1rw {z14.s}, p0/z, [x1, #20]
fmla z0.s,p0/m,z12.s,z28.s
fmla z1.s,p0/m,z15.s,z28.s
add x1,x1,#24
fmla z2.s,p0/m,z12.s,z29.s
fmla z3.s,p0/m,z15.s,z29.s
ld1w {z20.s}, p0/z, [x1]
fmla z4.s,p0/m,z12.s,z30.s
fmla z5.s,p0/m,z15.s,z30.s
ld1w {z21.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x21
fmla z6.s,p0/m,z12.s,z31.s
fmla z7.s,p0/m,z15.s,z31.s
ld1w {z23.s}, p0/z, [x1]
fmla z16.s,p0/m,z12.s,z13.s
fmla z17.s,p0/m,z15.s,z13.s
ld1w {z24.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,#-24
fmla z18.s,p0/m,z12.s,z14.s
fmla z19.s,p0/m,z15.s,z14.s
ld1rw {z28.s}, p0/z, [x1]
ld1rw {z29.s}, p0/z, [x1, #4]
ld1rw {z30.s}, p0/z, [x1, #8]
ld1rw {z31.s}, p0/z, [x1, #12]
decb x1, ALL, MUL #2
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.s,p0/m,p0/m,z20.s,z22.s
fmopa za1.s,p0/m,p0/m,z20.s,z25.s
fmla z0.s,p0/m,z22.s,z28.s
fmla z1.s,p0/m,z25.s,z28.s
fmopa za2.s,p0/m,p0/m,z21.s,z22.s
fmopa za3.s,p0/m,p0/m,z21.s,z25.s
fmla z2.s,p0/m,z22.s,z29.s
fmla z3.s,p0/m,z25.s,z29.s
add x1,x1,x19
ld1w {z8.s}, p0/z, [x2]
fmla z4.s,p0/m,z22.s,z30.s
fmla z5.s,p0/m,z25.s,z30.s
fmopa za0.s,p0/m,p0/m,z23.s,z26.s
fmopa za1.s,p0/m,p0/m,z23.s,z27.s
ld1w {z9.s}, p0/z, [x1]
fmla z6.s,p0/m,z22.s,z31.s
fmla z7.s,p0/m,z25.s,z31.s
fmopa za2.s,p0/m,p0/m,z24.s,z26.s
fmopa za3.s,p0/m,p0/m,z24.s,z27.s
ld1w {z10.s}, p0/z, [x1, #1, MUL VL]
fmopa za0.s,p0/m,p0/m,z9.s,z8.s
fmopa za2.s,p0/m,p0/m,z10.s,z8.s
add x1,x1,x21
ld1w {z11.s}, p0/z, [x2, #1, MUL VL]
ld1w {z20.s}, p0/z, [x1]
fmopa za1.s,p0/m,p0/m,z9.s,z11.s
fmopa za3.s,p0/m,p0/m,z10.s,z11.s
ld1w {z21.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x9
ld1w {z12.s}, p0/z, [x2, #2, MUL VL]
fmopa za0.s,p0/m,p0/m,z20.s,z12.s
fmopa za2.s,p0/m,p0/m,z21.s,z12.s
ld1rw {z13.s}, p0/z, [x1]
fmla z16.s,p0/m,z22.s,z13.s
fmla z17.s,p0/m,z25.s,z13.s
ld1rw {z14.s}, p0/z, [x1, #4]
fmla z18.s,p0/m,z22.s,z14.s
fmla z19.s,p0/m,z25.s,z14.s
add x1,x1,x22
ld1w {z15.s}, p0/z, [x2, #3, MUL VL]
fmopa za1.s,p0/m,p0/m,z20.s,z15.s
fmopa za3.s,p0/m,p0/m,z21.s,z15.s
ld1rw {z28.s}, p0/z, [x1]
incb x2, ALL, MUL #4
fmla z0.s,p0/m,z26.s,z28.s
fmla z1.s,p0/m,z27.s,z28.s
ld1rw {z29.s}, p0/z, [x1, #4]
ld1rw {z30.s}, p0/z, [x1, #8]
fmla z2.s,p0/m,z26.s,z29.s
fmla z3.s,p0/m,z27.s,z29.s
ld1rw {z31.s}, p0/z, [x1, #12]
ld1rw {z13.s}, p0/z, [x1, #16]
fmla z4.s,p0/m,z26.s,z30.s
fmla z5.s,p0/m,z27.s,z30.s
ld1rw {z14.s}, p0/z, [x1, #20]
add x1,x1,x21
fmla z6.s,p0/m,z26.s,z31.s
fmla z7.s,p0/m,z27.s,z31.s
ld1rw {z28.s}, p0/z, [x1]
fmla z16.s,p0/m,z26.s,z13.s
fmla z17.s,p0/m,z27.s,z13.s
ld1rw {z29.s}, p0/z, [x1, #4]
ld1rw {z30.s}, p0/z, [x1, #8]
fmla z18.s,p0/m,z26.s,z14.s
fmla z19.s,p0/m,z27.s,z14.s
ld1rw {z31.s}, p0/z, [x1, #12]
ld1rw {z13.s}, p0/z, [x1, #16]
fmla z0.s,p0/m,z8.s,z28.s
fmla z1.s,p0/m,z11.s,z28.s
ld1rw {z14.s}, p0/z, [x1, #20]
add x1,x1,x21
fmla z2.s,p0/m,z8.s,z29.s
fmla z3.s,p0/m,z11.s,z29.s
ld1rw {z28.s}, p0/z, [x1]
fmla z4.s,p0/m,z8.s,z30.s
fmla z5.s,p0/m,z11.s,z30.s
ld1rw {z29.s}, p0/z, [x1, #4]
ld1rw {z30.s}, p0/z, [x1, #8]
fmla z6.s,p0/m,z8.s,z31.s
fmla z7.s,p0/m,z11.s,z31.s
ld1rw {z31.s}, p0/z, [x1, #12]
fmla z16.s,p0/m,z8.s,z13.s
fmla z17.s,p0/m,z11.s,z13.s
ld1rw {z13.s}, p0/z, [x1, #16]
fmla z18.s,p0/m,z8.s,z14.s
fmla z19.s,p0/m,z11.s,z14.s
ld1rw {z14.s}, p0/z, [x1, #20]
fmla z0.s,p0/m,z12.s,z28.s
fmla z1.s,p0/m,z15.s,z28.s
add x1,x1,x10
fmla z2.s,p0/m,z12.s,z29.s
fmla z3.s,p0/m,z15.s,z29.s
add x1,x1,x20
fmla z4.s,p0/m,z12.s,z30.s
fmla z5.s,p0/m,z15.s,z30.s
fmla z6.s,p0/m,z12.s,z31.s
fmla z7.s,p0/m,z15.s,z31.s
fmla z16.s,p0/m,z12.s,z13.s
fmla z17.s,p0/m,z15.s,z13.s
fmla z18.s,p0/m,z12.s,z14.s
fmla z19.s,p0/m,z15.s,z14.s
.ukr7_done:
cbz x24,.ukr7_taildone
.ukr7_tail:
add x24,x24,#-1
ld1w {z20.s}, p0/z, [x1]
ld1w {z21.s}, p0/z, [x1, #1, MUL VL]
incb x1, ALL, MUL #2
ld1w {z22.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z20.s,z22.s
fmopa za2.s,p0/m,p0/m,z21.s,z22.s
ld1w {z25.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z20.s,z25.s
fmopa za3.s,p0/m,p0/m,z21.s,z25.s
ld1rw {z28.s}, p0/z, [x1]
fmla z0.s,p0/m,z22.s,z28.s
fmla z1.s,p0/m,z25.s,z28.s
ld1rw {z29.s}, p0/z, [x1, #4]
fmla z2.s,p0/m,z22.s,z29.s
fmla z3.s,p0/m,z25.s,z29.s
ld1rw {z30.s}, p0/z, [x1, #8]
ld1rw {z31.s}, p0/z, [x1, #12]
fmla z4.s,p0/m,z22.s,z30.s
fmla z5.s,p0/m,z25.s,z30.s
ld1rw {z13.s}, p0/z, [x1, #16]
ld1rw {z14.s}, p0/z, [x1, #20]
fmla z6.s,p0/m,z22.s,z31.s
fmla z7.s,p0/m,z25.s,z31.s
decb x1, ALL, MUL #2
fmla z16.s,p0/m,z22.s,z13.s
fmla z17.s,p0/m,z25.s,z13.s
fmla z18.s,p0/m,z22.s,z14.s
fmla z19.s,p0/m,z25.s,z14.s
add x1,x1,#24
incb x1, ALL, MUL #2
incb x2, ALL, MUL #2
cbnz x24,.ukr7_tail
.ukr7_taildone:
ldr s20, [x5]
fmov s21,wzr
fcmp s20,s21
b.ne .ukr0_try0
ldr s20, [x4]
mov x0,#1065353216
fmov s21,w0
fcmp s20,s21
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr s20, [x5]
mov x0,#1065353216
fmov s21,w0
fcmp s20,s21
b.ne .ukr0_try2
ldr s20, [x4]
mov x0,#1065353216
fmov s21,w0
fcmp s20,s21
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr s20, [x4]
mov x0,#1065353216
fmov s21,w0
fcmp s20,s21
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
add x1,x1,#-4
st1w {za0h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 0]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 0]}, p0, [x0]
add x0,x0,x16
st1w {za0h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 1]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 1]}, p0, [x0]
add x0,x0,x16
st1w {za0h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 2]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 2]}, p0, [x0]
add x0,x0,x16
st1w {za0h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 3]}, p0, [x0]
add x0,x0,x11
st1w {za2h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 3]}, p0, [x0]
add x0,x0,x16
add x12,x12,#4
cbnz x1,.ukr1_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1w {z0.s}, p0, [x0]
st1w {z1.s}, p0, [x0, #1, MUL VL]
st1w {z2.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z3.s}, p0, [x0, #1, MUL VL]
st1w {z4.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z5.s}, p0, [x0, #1, MUL VL]
st1w {z6.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z7.s}, p0, [x0, #1, MUL VL]
st1w {z16.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z17.s}, p0, [x0, #1, MUL VL]
st1w {z18.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z19.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z20.s}, p0/z, [x4]
.ukr2_slices:
add x1,x1,#-4
mova z21.s,p0/m,za0h.s[w12,0]
mova z22.s,p0/m,za1h.s[w12,0]
fmul z23.s,z21.s,z20.s
fmul z24.s,z22.s,z20.s
st1w {z23.s}, p0, [x0]
mova z25.s,p0/m,za2h.s[w12,0]
mova z26.s,p0/m,za3h.s[w12,0]
fmul z27.s,z25.s,z20.s
fmul z28.s,z26.s,z20.s
st1w {z24.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
mova z29.s,p0/m,za0h.s[w12,1]
mova z30.s,p0/m,za1h.s[w12,1]
fmul z31.s,z29.s,z20.s
fmul z8.s,z30.s,z20.s
st1w {z27.s}, p0, [x0]
st1w {z28.s}, p0, [x0, #1, MUL VL]
mova z9.s,p0/m,za2h.s[w12,1]
mova z10.s,p0/m,za3h.s[w12,1]
fmul z11.s,z9.s,z20.s
fmul z12.s,z10.s,z20.s
add x0,x0,x17
st1w {z31.s}, p0, [x0]
mova z13.s,p0/m,za0h.s[w12,2]
mova z14.s,p0/m,za1h.s[w12,2]
fmul z15.s,z13.s,z20.s
fmul z23.s,z14.s,z20.s
st1w {z8.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
mova z21.s,p0/m,za2h.s[w12,2]
mova z22.s,p0/m,za3h.s[w12,2]
fmul z24.s,z21.s,z20.s
fmul z27.s,z22.s,z20.s
st1w {z11.s}, p0, [x0]
st1w {z12.s}, p0, [x0, #1, MUL VL]
mova z25.s,p0/m,za0h.s[w12,3]
mova z26.s,p0/m,za1h.s[w12,3]
fmul z28.s,z25.s,z20.s
fmul z31.s,z26.s,z20.s
add x0,x0,x17
st1w {z15.s}, p0, [x0]
mova z29.s,p0/m,za2h.s[w12,3]
mova z30.s,p0/m,za3h.s[w12,3]
fmul z8.s,z29.s,z20.s
fmul z11.s,z30.s,z20.s
st1w {z23.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1w {z24.s}, p0, [x0]
st1w {z27.s}, p0, [x0, #1, MUL VL]
add x0,x0,x17
st1w {z28.s}, p0, [x0]
st1w {z31.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1w {z8.s}, p0, [x0]
st1w {z11.s}, p0, [x0, #1, MUL VL]
add x0,x0,x17
add x12,x12,#4
cbnz x1,.ukr2_slices
fmul z21.s,z0.s,z20.s
fmul z0.s,z1.s,z20.s
fmul z1.s,z2.s,z20.s
fmul z2.s,z3.s,z20.s
fmul z3.s,z4.s,z20.s
sub x0,x0,x8
fmul z4.s,z5.s,z20.s
add x0,x0,x8, LSL #1
st1w {z21.s}, p0, [x0]
st1w {z0.s}, p0, [x0, #1, MUL VL]
st1w {z1.s}, p0, [x0, x23, lsl #2]
fmul z0.s,z6.s,z20.s
fmul z1.s,z7.s,z20.s
add x0,x0,x6
st1w {z2.s}, p0, [x0, #1, MUL VL]
fmul z2.s,z16.s,z20.s
fmul z5.s,z17.s,z20.s
st1w {z3.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
fmul z3.s,z18.s,z20.s
st1w {z4.s}, p0, [x0, #1, MUL VL]
fmul z4.s,z19.s,z20.s
st1w {z0.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z1.s}, p0, [x0, #1, MUL VL]
st1w {z2.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z5.s}, p0, [x0, #1, MUL VL]
st1w {z3.s}, p0, [x0, x23, lsl #2]
add x0,x0,x6
st1w {z4.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-4
mova z20.s,p0/m,za0h.s[w12,0]
ld1w {z21.s}, p0/z, [x0]
mova z22.s,p0/m,za1h.s[w12,0]
fadd z21.s,z20.s,z21.s
ld1w {z23.s}, p0/z, [x0, #1, MUL VL]
mova z24.s,p0/m,za2h.s[w12,0]
fadd z23.s,z22.s,z23.s
add x0,x0,x8
st1w {z21.s}, p0, [x3]
mova z25.s,p0/m,za3h.s[w12,0]
st1w {z23.s}, p0, [x3, #1, MUL VL]
mova z26.s,p0/m,za0h.s[w12,1]
mova z27.s,p0/m,za1h.s[w12,1]
ld1w {z28.s}, p0/z, [x0]
add x3,x3,x8
mova z29.s,p0/m,za2h.s[w12,1]
mova z30.s,p0/m,za3h.s[w12,1]
fadd z28.s,z24.s,z28.s
ld1w {z31.s}, p0/z, [x0, #1, MUL VL]
mova z8.s,p0/m,za0h.s[w12,2]
fadd z31.s,z25.s,z31.s
add x0,x0,x17
st1w {z28.s}, p0, [x3]
mova z9.s,p0/m,za1h.s[w12,2]
st1w {z31.s}, p0, [x3, #1, MUL VL]
mova z20.s,p0/m,za2h.s[w12,2]
mova z22.s,p0/m,za3h.s[w12,2]
ld1w {z10.s}, p0/z, [x0]
add x3,x3,x17
mova z24.s,p0/m,za0h.s[w12,3]
mova z25.s,p0/m,za1h.s[w12,3]
fadd z10.s,z26.s,z10.s
ld1w {z11.s}, p0/z, [x0, #1, MUL VL]
fadd z11.s,z27.s,z11.s
add x0,x0,x8
st1w {z10.s}, p0, [x3]
mova z26.s,p0/m,za2h.s[w12,3]
st1w {z11.s}, p0, [x3, #1, MUL VL]
mova z27.s,p0/m,za3h.s[w12,3]
ld1w {z12.s}, p0/z, [x0]
add x3,x3,x8
fadd z12.s,z29.s,z12.s
ld1w {z13.s}, p0/z, [x0, #1, MUL VL]
fadd z13.s,z30.s,z13.s
add x0,x0,x17
st1w {z12.s}, p0, [x3]
st1w {z13.s}, p0, [x3, #1, MUL VL]
ld1w {z14.s}, p0/z, [x0]
add x3,x3,x17
fadd z14.s,z8.s,z14.s
ld1w {z15.s}, p0/z, [x0, #1, MUL VL]
fadd z15.s,z9.s,z15.s
add x0,x0,x8
st1w {z14.s}, p0, [x3]
st1w {z15.s}, p0, [x3, #1, MUL VL]
ld1w {z21.s}, p0/z, [x0]
add x3,x3,x8
fadd z21.s,z20.s,z21.s
ld1w {z23.s}, p0/z, [x0, #1, MUL VL]
fadd z23.s,z22.s,z23.s
add x0,x0,x17
st1w {z21.s}, p0, [x3]
st1w {z23.s}, p0, [x3, #1, MUL VL]
ld1w {z28.s}, p0/z, [x0]
add x3,x3,x17
fadd z28.s,z24.s,z28.s
ld1w {z31.s}, p0/z, [x0, #1, MUL VL]
fadd z31.s,z25.s,z31.s
add x0,x0,x8
st1w {z28.s}, p0, [x3]
st1w {z31.s}, p0, [x3, #1, MUL VL]
ld1w {z10.s}, p0/z, [x0]
add x3,x3,x8
fadd z10.s,z26.s,z10.s
ld1w {z11.s}, p0/z, [x0, #1, MUL VL]
fadd z11.s,z27.s,z11.s
st1w {z10.s}, p0, [x3]
add x0,x0,x17
st1w {z11.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr3_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z20.s}, p0/z, [x0]
fadd z20.s,z0.s,z20.s
mov x3,x0
st1w {z20.s}, p0, [x3]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fadd z0.s,z1.s,z0.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
ld1w {z0.s}, p0/z, [x0, x23, lsl #2]
fadd z0.s,z2.s,z0.s
st1w {z0.s}, p0, [x3, x23, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fadd z0.s,z3.s,z0.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fadd z1.s,z4.s,z1.s
add x3,x3,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fadd z0.s,z5.s,z0.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fadd z1.s,z6.s,z1.s
add x3,x3,x6
add x0,x0,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.s,z7.s,z0.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fadd z1.s,z16.s,z1.s
add x0,x0,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.s,z17.s,z0.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fadd z1.s,z18.s,z1.s
add x0,x0,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fadd z0.s,z19.s,z0.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z20.s}, p0/z, [x4]
.ukr4_slices:
add x1,x1,#-4
mova z21.s,p0/m,za0h.s[w12,0]
ld1w {z22.s}, p0/z, [x0]
mova z23.s,p0/m,za1h.s[w12,0]
fmla z22.s,p0/m,z21.s,z20.s
ld1w {z24.s}, p0/z, [x0, #1, MUL VL]
mova z25.s,p0/m,za2h.s[w12,0]
fmla z24.s,p0/m,z23.s,z20.s
add x0,x0,x8
st1w {z22.s}, p0, [x3]
mova z26.s,p0/m,za3h.s[w12,0]
st1w {z24.s}, p0, [x3, #1, MUL VL]
mova z27.s,p0/m,za0h.s[w12,1]
mova z28.s,p0/m,za1h.s[w12,1]
ld1w {z29.s}, p0/z, [x0]
add x3,x3,x8
mova z30.s,p0/m,za2h.s[w12,1]
mova z31.s,p0/m,za3h.s[w12,1]
fmla z29.s,p0/m,z25.s,z20.s
ld1w {z8.s}, p0/z, [x0, #1, MUL VL]
mova z9.s,p0/m,za0h.s[w12,2]
fmla z8.s,p0/m,z26.s,z20.s
add x0,x0,x17
st1w {z29.s}, p0, [x3]
mova z10.s,p0/m,za1h.s[w12,2]
st1w {z8.s}, p0, [x3, #1, MUL VL]
mova z21.s,p0/m,za2h.s[w12,2]
mova z23.s,p0/m,za3h.s[w12,2]
ld1w {z11.s}, p0/z, [x0]
add x3,x3,x17
mova z25.s,p0/m,za0h.s[w12,3]
mova z26.s,p0/m,za1h.s[w12,3]
fmla z11.s,p0/m,z27.s,z20.s
ld1w {z12.s}, p0/z, [x0, #1, MUL VL]
fmla z12.s,p0/m,z28.s,z20.s
add x0,x0,x8
st1w {z11.s}, p0, [x3]
mova z27.s,p0/m,za2h.s[w12,3]
st1w {z12.s}, p0, [x3, #1, MUL VL]
mova z28.s,p0/m,za3h.s[w12,3]
ld1w {z13.s}, p0/z, [x0]
add x3,x3,x8
fmla z13.s,p0/m,z30.s,z20.s
ld1w {z14.s}, p0/z, [x0, #1, MUL VL]
fmla z14.s,p0/m,z31.s,z20.s
add x0,x0,x17
st1w {z13.s}, p0, [x3]
st1w {z14.s}, p0, [x3, #1, MUL VL]
ld1w {z15.s}, p0/z, [x0]
add x3,x3,x17
fmla z15.s,p0/m,z9.s,z20.s
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
fmla z22.s,p0/m,z10.s,z20.s
add x0,x0,x8
st1w {z15.s}, p0, [x3]
st1w {z22.s}, p0, [x3, #1, MUL VL]
ld1w {z24.s}, p0/z, [x0]
add x3,x3,x8
fmla z24.s,p0/m,z21.s,z20.s
ld1w {z29.s}, p0/z, [x0, #1, MUL VL]
fmla z29.s,p0/m,z23.s,z20.s
add x0,x0,x17
st1w {z24.s}, p0, [x3]
st1w {z29.s}, p0, [x3, #1, MUL VL]
ld1w {z8.s}, p0/z, [x0]
add x3,x3,x17
fmla z8.s,p0/m,z25.s,z20.s
ld1w {z11.s}, p0/z, [x0, #1, MUL VL]
fmla z11.s,p0/m,z26.s,z20.s
add x0,x0,x8
st1w {z8.s}, p0, [x3]
st1w {z11.s}, p0, [x3, #1, MUL VL]
ld1w {z12.s}, p0/z, [x0]
add x3,x3,x8
fmla z12.s,p0/m,z27.s,z20.s
ld1w {z13.s}, p0/z, [x0, #1, MUL VL]
fmla z13.s,p0/m,z28.s,z20.s
st1w {z12.s}, p0, [x3]
add x0,x0,x17
st1w {z13.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr4_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z21.s}, p0/z, [x0]
fmla z21.s,p0/m,z0.s,z20.s
mov x3,x0
st1w {z21.s}, p0, [x3]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z0.s,p0/m,z1.s,z20.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
ld1w {z0.s}, p0/z, [x0, x23, lsl #2]
fmla z0.s,p0/m,z2.s,z20.s
st1w {z0.s}, p0, [x3, x23, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z0.s,p0/m,z3.s,z20.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmla z1.s,p0/m,z4.s,z20.s
add x3,x3,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z0.s,p0/m,z5.s,z20.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmla z1.s,p0/m,z6.s,z20.s
add x3,x3,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
add x0,x0,x6
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.s,p0/m,z7.s,z20.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmla z1.s,p0/m,z16.s,z20.s
add x0,x0,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.s,p0/m,z17.s,z20.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmla z1.s,p0/m,z18.s,z20.s
add x0,x0,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmla z0.s,p0/m,z19.s,z20.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z20.s}, p0/z, [x5]
.ukr5_slices:
add x1,x1,#-4
mova z21.s,p0/m,za0h.s[w12,0]
ld1w {z22.s}, p0/z, [x0]
mova z23.s,p0/m,za1h.s[w12,0]
fmla z21.s,p0/m,z22.s,z20.s
ld1w {z24.s}, p0/z, [x0, #1, MUL VL]
mova z25.s,p0/m,za2h.s[w12,0]
fmla z23.s,p0/m,z24.s,z20.s
add x0,x0,x8
st1w {z21.s}, p0, [x3]
mova z26.s,p0/m,za3h.s[w12,0]
st1w {z23.s}, p0, [x3, #1, MUL VL]
mova za0h.s[w12,0],p0/m,z21.s
mova za1h.s[w12,0],p0/m,z23.s
ld1w {z27.s}, p0/z, [x0]
add x3,x3,x8
mova z28.s,p0/m,za0h.s[w12,1]
mova z29.s,p0/m,za1h.s[w12,1]
fmla z25.s,p0/m,z27.s,z20.s
ld1w {z30.s}, p0/z, [x0, #1, MUL VL]
fmla z26.s,p0/m,z30.s,z20.s
add x0,x0,x17
st1w {z25.s}, p0, [x3]
mova za2h.s[w12,0],p0/m,z25.s
st1w {z26.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,0],p0/m,z26.s
mova z31.s,p0/m,za2h.s[w12,1]
ld1w {z8.s}, p0/z, [x0]
add x3,x3,x17
mova z9.s,p0/m,za3h.s[w12,1]
fmla z28.s,p0/m,z8.s,z20.s
ld1w {z10.s}, p0/z, [x0, #1, MUL VL]
fmla z29.s,p0/m,z10.s,z20.s
add x0,x0,x8
st1w {z28.s}, p0, [x3]
mova za0h.s[w12,1],p0/m,z28.s
st1w {z29.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,1],p0/m,z29.s
mova z11.s,p0/m,za0h.s[w12,2]
ld1w {z12.s}, p0/z, [x0]
add x3,x3,x8
mova z13.s,p0/m,za1h.s[w12,2]
fmla z31.s,p0/m,z12.s,z20.s
ld1w {z14.s}, p0/z, [x0, #1, MUL VL]
fmla z9.s,p0/m,z14.s,z20.s
add x0,x0,x17
st1w {z31.s}, p0, [x3]
mova za2h.s[w12,1],p0/m,z31.s
st1w {z9.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,1],p0/m,z9.s
mova z21.s,p0/m,za2h.s[w12,2]
ld1w {z15.s}, p0/z, [x0]
add x3,x3,x17
mova z23.s,p0/m,za3h.s[w12,2]
fmla z11.s,p0/m,z15.s,z20.s
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
fmla z13.s,p0/m,z22.s,z20.s
add x0,x0,x8
st1w {z11.s}, p0, [x3]
mova za0h.s[w12,2],p0/m,z11.s
st1w {z13.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,2],p0/m,z13.s
mova z25.s,p0/m,za0h.s[w12,3]
ld1w {z24.s}, p0/z, [x0]
add x3,x3,x8
mova z26.s,p0/m,za1h.s[w12,3]
fmla z21.s,p0/m,z24.s,z20.s
ld1w {z27.s}, p0/z, [x0, #1, MUL VL]
fmla z23.s,p0/m,z27.s,z20.s
add x0,x0,x17
st1w {z21.s}, p0, [x3]
mova za2h.s[w12,2],p0/m,z21.s
st1w {z23.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,2],p0/m,z23.s
mova z28.s,p0/m,za2h.s[w12,3]
ld1w {z30.s}, p0/z, [x0]
add x3,x3,x17
mova z29.s,p0/m,za3h.s[w12,3]
fmla z25.s,p0/m,z30.s,z20.s
ld1w {z8.s}, p0/z, [x0, #1, MUL VL]
fmla z26.s,p0/m,z8.s,z20.s
add x0,x0,x8
st1w {z25.s}, p0, [x3]
mova za0h.s[w12,3],p0/m,z25.s
ld1w {z10.s}, p0/z, [x0]
mova za1h.s[w12,3],p0/m,z26.s
fmla z28.s,p0/m,z10.s,z20.s
ld1w {z12.s}, p0/z, [x0, #1, MUL VL]
st1w {z26.s}, p0, [x3, #1, MUL VL]
mova za2h.s[w12,3],p0/m,z28.s
add x0,x0,x17
fmla z29.s,p0/m,z12.s,z20.s
add x3,x3,x8
mova za3h.s[w12,3],p0/m,z29.s
st1w {z28.s}, p0, [x3]
st1w {z29.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr5_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z21.s}, p0/z, [x0]
mov x3,x0
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
ld1w {z23.s}, p0/z, [x0, x23, lsl #2]
fmla z0.s,p0/m,z21.s,z20.s
st1w {z0.s}, p0, [x3]
fmla z1.s,p0/m,z22.s,z20.s
st1w {z1.s}, p0, [x3, #1, MUL VL]
fmla z2.s,p0/m,z23.s,z20.s
st1w {z2.s}, p0, [x3, x23, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmla z3.s,p0/m,z0.s,z20.s
add x3,x3,x6
st1w {z3.s}, p0, [x3, #1, MUL VL]
fmla z4.s,p0/m,z1.s,z20.s
st1w {z4.s}, p0, [x3, x23, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmla z5.s,p0/m,z0.s,z20.s
add x3,x3,x6
st1w {z5.s}, p0, [x3, #1, MUL VL]
fmla z6.s,p0/m,z1.s,z20.s
st1w {z6.s}, p0, [x3, x23, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmla z7.s,p0/m,z0.s,z20.s
add x3,x3,x6
st1w {z7.s}, p0, [x3, #1, MUL VL]
fmla z16.s,p0/m,z1.s,z20.s
st1w {z16.s}, p0, [x3, x23, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmla z17.s,p0/m,z0.s,z20.s
add x3,x3,x6
st1w {z17.s}, p0, [x3, #1, MUL VL]
fmla z18.s,p0/m,z1.s,z20.s
st1w {z18.s}, p0, [x3, x23, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z19.s,p0/m,z0.s,z20.s
add x3,x3,x6
st1w {z19.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z20.s}, p0/z, [x5]
ld1rw {z21.s}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-4
ld1w {z22.s}, p0/z, [x0]
mova z23.s,p0/m,za0h.s[w12,0]
mova z24.s,p0/m,za1h.s[w12,0]
fmul z22.s,z22.s,z20.s
ld1w {z25.s}, p0/z, [x0, #1, MUL VL]
mova z26.s,p0/m,za2h.s[w12,0]
fmul z25.s,z25.s,z20.s
fmla z22.s,p0/m,z23.s,z21.s
add x0,x0,x8
ld1w {z27.s}, p0/z, [x0]
mova z28.s,p0/m,za3h.s[w12,0]
mova z29.s,p0/m,za0h.s[w12,1]
fmla z25.s,p0/m,z24.s,z21.s
fmul z27.s,z27.s,z20.s
ld1w {z30.s}, p0/z, [x0, #1, MUL VL]
st1w {z22.s}, p0, [x3]
add x0,x0,x17
mova z31.s,p0/m,za1h.s[w12,1]
mova z8.s,p0/m,za2h.s[w12,1]
fmul z30.s,z30.s,z20.s
fmla z27.s,p0/m,z26.s,z21.s
st1w {z25.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z9.s}, p0/z, [x0]
mova z10.s,p0/m,za3h.s[w12,1]
mova z11.s,p0/m,za0h.s[w12,2]
fmla z30.s,p0/m,z28.s,z21.s
fmul z9.s,z9.s,z20.s
ld1w {z12.s}, p0/z, [x0, #1, MUL VL]
st1w {z27.s}, p0, [x3]
add x0,x0,x8
mova z23.s,p0/m,za1h.s[w12,2]
mova z24.s,p0/m,za2h.s[w12,2]
fmul z12.s,z12.s,z20.s
fmla z9.s,p0/m,z29.s,z21.s
st1w {z30.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
ld1w {z13.s}, p0/z, [x0]
mova z26.s,p0/m,za3h.s[w12,2]
mova z28.s,p0/m,za0h.s[w12,3]
fmla z12.s,p0/m,z31.s,z21.s
fmul z13.s,z13.s,z20.s
ld1w {z14.s}, p0/z, [x0, #1, MUL VL]
st1w {z9.s}, p0, [x3]
add x0,x0,x17
mova z29.s,p0/m,za1h.s[w12,3]
mova z31.s,p0/m,za2h.s[w12,3]
fmul z14.s,z14.s,z20.s
fmla z13.s,p0/m,z8.s,z21.s
st1w {z12.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
mova z8.s,p0/m,za3h.s[w12,3]
fmla z14.s,p0/m,z10.s,z21.s
ld1w {z15.s}, p0/z, [x0]
fmul z15.s,z15.s,z20.s
fmul z22.s,z22.s,z20.s
st1w {z13.s}, p0, [x3]
add x0,x0,x8
st1w {z14.s}, p0, [x3, #1, MUL VL]
fmla z15.s,p0/m,z11.s,z21.s
fmla z22.s,p0/m,z23.s,z21.s
add x3,x3,x17
ld1w {z25.s}, p0/z, [x0]
ld1w {z27.s}, p0/z, [x0, #1, MUL VL]
fmul z25.s,z25.s,z20.s
fmul z27.s,z27.s,z20.s
st1w {z15.s}, p0, [x3]
add x0,x0,x17
st1w {z22.s}, p0, [x3, #1, MUL VL]
fmla z25.s,p0/m,z24.s,z21.s
fmla z27.s,p0/m,z26.s,z21.s
add x3,x3,x8
ld1w {z30.s}, p0/z, [x0]
ld1w {z9.s}, p0/z, [x0, #1, MUL VL]
fmul z30.s,z30.s,z20.s
fmul z9.s,z9.s,z20.s
st1w {z25.s}, p0, [x3]
add x0,x0,x8
st1w {z27.s}, p0, [x3, #1, MUL VL]
fmla z30.s,p0/m,z28.s,z21.s
fmla z9.s,p0/m,z29.s,z21.s
add x3,x3,x17
ld1w {z12.s}, p0/z, [x0]
ld1w {z13.s}, p0/z, [x0, #1, MUL VL]
fmul z12.s,z12.s,z20.s
fmul z13.s,z13.s,z20.s
st1w {z30.s}, p0, [x3]
add x0,x0,x17
st1w {z9.s}, p0, [x3, #1, MUL VL]
fmla z12.s,p0/m,z31.s,z21.s
fmla z13.s,p0/m,z8.s,z21.s
add x3,x3,x8
st1w {z12.s}, p0, [x3]
st1w {z13.s}, p0, [x3, #1, MUL VL]
add x3,x3,x17
add x12,x12,#4
cbnz x1,.ukr6_slices
sub x0,x0,x8
sub x3,x3,x8
add x0,x0,x8, LSL #1
ld1w {z22.s}, p0/z, [x0]
mov x3,x0
ld1w {z23.s}, p0/z, [x0, #1, MUL VL]
ld1w {z24.s}, p0/z, [x0, x23, lsl #2]
fmul z22.s,z22.s,z20.s
fmla z22.s,p0/m,z0.s,z21.s
st1w {z22.s}, p0, [x3]
fmul z23.s,z23.s,z20.s
fmla z23.s,p0/m,z1.s,z21.s
st1w {z23.s}, p0, [x3, #1, MUL VL]
fmul z24.s,z24.s,z20.s
fmla z24.s,p0/m,z2.s,z21.s
st1w {z24.s}, p0, [x3, x23, lsl #2]
add x0,x0,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmul z0.s,z0.s,z20.s
fmla z0.s,p0/m,z3.s,z21.s
fmul z1.s,z1.s,z20.s
fmla z1.s,p0/m,z4.s,z21.s
add x0,x0,x6
add x3,x3,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmul z0.s,z0.s,z20.s
fmla z0.s,p0/m,z5.s,z21.s
fmul z1.s,z1.s,z20.s
fmla z1.s,p0/m,z6.s,z21.s
add x0,x0,x6
add x3,x3,x6
st1w {z0.s}, p0, [x3, #1, MUL VL]
st1w {z1.s}, p0, [x3, x23, lsl #2]
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
add x3,x3,x6
fmul z0.s,z0.s,z20.s
ld1w {z1.s}, p0/z, [x0, x23, lsl #2]
fmul z1.s,z1.s,z20.s
fmla z0.s,p0/m,z7.s,z21.s
add x0,x0,x6
ld1w {z2.s}, p0/z, [x0, #1, MUL VL]
fmla z1.s,p0/m,z16.s,z21.s
fmul z2.s,z2.s,z20.s
ld1w {z3.s}, p0/z, [x0, x23, lsl #2]
st1w {z0.s}, p0, [x3, #1, MUL VL]
add x0,x0,x6
fmul z3.s,z3.s,z20.s
fmla z2.s,p0/m,z17.s,z21.s
st1w {z1.s}, p0, [x3, x23, lsl #2]
add x3,x3,x6
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z3.s,p0/m,z18.s,z21.s
st1w {z2.s}, p0, [x3, #1, MUL VL]
fmul z0.s,z0.s,z20.s
st1w {z3.s}, p0, [x3, x23, lsl #2]
add x3,x3,x6
fmla z0.s,p0/m,z19.s,z21.s
st1w {z0.s}, p0, [x3, #1, MUL VL]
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
.size bli_sgemm_ukrgen_sme_sf_2vx2v_6x2v_asm, .-bli_sgemm_ukrgen_sme_sf_2vx2v_6x2v_asm
.section .note.GNU-stack,"",%progbits


### bli_sgemm_ukrgen_sme_sf_2vx2v_1x2v
.text
.global bli_sgemm_ukrgen_sme_sf_2vx2v_1x2v_asm
.type bli_sgemm_ukrgen_sme_sf_2vx2v_1x2v_asm, %function
bli_sgemm_ukrgen_sme_sf_2vx2v_1x2v_asm:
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
# x6 = stride(C,m)
smstart
ptrue p0.s
cntw x7
mul x8,x7,x6
mov x9,#-4
decb x9, ALL, MUL #4
mov x10,#-8
decb x10, ALL, MUL #4
mov x11,#-12
decb x11, ALL, MUL #8
mov x16,#0
decb x16, ALL, MUL #1
add x16,x16,x8
mov x17,x6
decb x17, ALL, MUL #1
sub x17,x17,x8
mov x19,x6
sub x19,x19,x8
mov x20,#-4
decb x20, ALL, MUL #2
mov x21,#8
incb x21, ALL, MUL #4
mov x22,#16
incb x22, ALL, MUL #8
mov x23,#4
incb x23, ALL, MUL #2
and x24,x0,#3
lsr x0,x0,#2
zero {za0.s}
zero {za1.s}
zero {za2.s}
zero {za3.s}
dup z0.s,#0
dup z1.s,#0
cbz x0,.ukr7_done
ld1w {z2.s}, p0/z, [x1]
ld1w {z3.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x23
ld1w {z4.s}, p0/z, [x2]
ld1w {z5.s}, p0/z, [x1]
ld1w {z6.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,#-4
ld1w {z7.s}, p0/z, [x2, #1, MUL VL]
ld1rw {z16.s}, p0/z, [x1]
add x1,x1,x23
ld1w {z17.s}, p0/z, [x2, #2, MUL VL]
ld1rw {z18.s}, p0/z, [x1]
add x1,x1,x23
ld1w {z19.s}, p0/z, [x2, #3, MUL VL]
ld1rw {z20.s}, p0/z, [x1]
incb x2, ALL, MUL #4
add x1,x1,x23
ld1rw {z21.s}, p0/z, [x1]
add x1,x1,x11
add x1,x1,x21
add x0,x0,#-1
cbz x0,.ukr7_last
.ukr7_loop:
add x0,x0,#-1
fmopa za0.s,p0/m,p0/m,z2.s,z4.s
fmopa za1.s,p0/m,p0/m,z2.s,z7.s
fmla z0.s,p0/m,z4.s,z16.s
fmla z1.s,p0/m,z7.s,z16.s
fmopa za2.s,p0/m,p0/m,z3.s,z4.s
fmopa za3.s,p0/m,p0/m,z3.s,z7.s
fmla z0.s,p0/m,z17.s,z18.s
fmla z1.s,p0/m,z19.s,z18.s
ld1w {z22.s}, p0/z, [x1]
fmopa za0.s,p0/m,p0/m,z5.s,z17.s
fmopa za1.s,p0/m,p0/m,z5.s,z19.s
ld1w {z23.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x23
ld1w {z24.s}, p0/z, [x2]
fmopa za2.s,p0/m,p0/m,z6.s,z17.s
fmopa za3.s,p0/m,p0/m,z6.s,z19.s
fmla z0.s,p0/m,z24.s,z20.s
ld1w {z25.s}, p0/z, [x1]
ld1w {z26.s}, p0/z, [x1, #1, MUL VL]
fmopa za0.s,p0/m,p0/m,z22.s,z24.s
fmopa za2.s,p0/m,p0/m,z23.s,z24.s
add x1,x1,x23
ld1w {z27.s}, p0/z, [x2, #1, MUL VL]
fmla z1.s,p0/m,z27.s,z20.s
ld1w {z2.s}, p0/z, [x1]
fmopa za1.s,p0/m,p0/m,z22.s,z27.s
fmopa za3.s,p0/m,p0/m,z23.s,z27.s
ld1w {z3.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x23
ld1w {z28.s}, p0/z, [x2, #2, MUL VL]
fmla z0.s,p0/m,z28.s,z21.s
fmopa za0.s,p0/m,p0/m,z25.s,z28.s
fmopa za2.s,p0/m,p0/m,z26.s,z28.s
ld1w {z5.s}, p0/z, [x1]
ld1w {z6.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,#-4
ld1w {z29.s}, p0/z, [x2, #3, MUL VL]
fmla z1.s,p0/m,z29.s,z21.s
fmopa za1.s,p0/m,p0/m,z25.s,z29.s
fmopa za3.s,p0/m,p0/m,z26.s,z29.s
ld1rw {z16.s}, p0/z, [x1]
add x1,x1,x23
ld1w {z4.s}, p0/z, [x2, #4, MUL VL]
ld1rw {z18.s}, p0/z, [x1]
add x1,x1,x23
ld1w {z7.s}, p0/z, [x2, #5, MUL VL]
ld1rw {z20.s}, p0/z, [x1]
add x1,x1,x23
ld1w {z17.s}, p0/z, [x2, #6, MUL VL]
ld1w {z19.s}, p0/z, [x2, #7, MUL VL]
ld1rw {z21.s}, p0/z, [x1]
incb x2, ALL, MUL #8
add x1,x1,x9
cbnz x0,.ukr7_loop
.ukr7_last:
fmopa za0.s,p0/m,p0/m,z2.s,z4.s
fmopa za1.s,p0/m,p0/m,z2.s,z7.s
fmla z0.s,p0/m,z4.s,z16.s
fmla z1.s,p0/m,z7.s,z16.s
fmopa za2.s,p0/m,p0/m,z3.s,z4.s
fmopa za3.s,p0/m,p0/m,z3.s,z7.s
fmla z0.s,p0/m,z17.s,z18.s
fmla z1.s,p0/m,z19.s,z18.s
ld1w {z22.s}, p0/z, [x1]
fmopa za0.s,p0/m,p0/m,z5.s,z17.s
fmopa za1.s,p0/m,p0/m,z5.s,z19.s
ld1w {z23.s}, p0/z, [x1, #1, MUL VL]
add x1,x1,x23
ld1w {z24.s}, p0/z, [x2]
fmopa za2.s,p0/m,p0/m,z6.s,z17.s
fmopa za3.s,p0/m,p0/m,z6.s,z19.s
fmla z0.s,p0/m,z24.s,z20.s
ld1w {z25.s}, p0/z, [x1]
ld1w {z26.s}, p0/z, [x1, #1, MUL VL]
fmopa za0.s,p0/m,p0/m,z22.s,z24.s
fmopa za2.s,p0/m,p0/m,z23.s,z24.s
ld1w {z27.s}, p0/z, [x2, #1, MUL VL]
add x1,x1,x20
fmla z1.s,p0/m,z27.s,z20.s
ld1w {z28.s}, p0/z, [x2, #2, MUL VL]
add x1,x1,x22
fmopa za1.s,p0/m,p0/m,z22.s,z27.s
fmopa za3.s,p0/m,p0/m,z23.s,z27.s
fmla z0.s,p0/m,z28.s,z21.s
ld1w {z29.s}, p0/z, [x2, #3, MUL VL]
incb x2, ALL, MUL #4
fmopa za0.s,p0/m,p0/m,z25.s,z28.s
fmopa za1.s,p0/m,p0/m,z25.s,z29.s
fmla z1.s,p0/m,z29.s,z21.s
add x1,x1,x10
fmopa za2.s,p0/m,p0/m,z26.s,z28.s
fmopa za3.s,p0/m,p0/m,z26.s,z29.s
.ukr7_done:
cbz x24,.ukr7_taildone
.ukr7_tail:
add x24,x24,#-1
ld1w {z2.s}, p0/z, [x1]
ld1w {z3.s}, p0/z, [x1, #1, MUL VL]
incb x1, ALL, MUL #2
ld1w {z4.s}, p0/z, [x2]
fmopa za0.s,p0/m,p0/m,z2.s,z4.s
fmopa za2.s,p0/m,p0/m,z3.s,z4.s
ld1w {z7.s}, p0/z, [x2, #1, MUL VL]
fmopa za1.s,p0/m,p0/m,z2.s,z7.s
fmopa za3.s,p0/m,p0/m,z3.s,z7.s
ld1rw {z16.s}, p0/z, [x1]
fmla z0.s,p0/m,z4.s,z16.s
fmla z1.s,p0/m,z7.s,z16.s
decb x1, ALL, MUL #2
add x1,x1,#4
incb x1, ALL, MUL #2
incb x2, ALL, MUL #2
cbnz x24,.ukr7_tail
.ukr7_taildone:
ldr s2, [x5]
fmov s3,wzr
fcmp s2,s3
b.ne .ukr0_try0
ldr s2, [x4]
mov x0,#1065353216
fmov s3,w0
fcmp s2,s3
b.ne .ukr0_try1
b .ukr0_case0
.ukr0_try1:
b .ukr0_case1
.ukr0_try0:
ldr s2, [x5]
mov x0,#1065353216
fmov s3,w0
fcmp s2,s3
b.ne .ukr0_try2
ldr s2, [x4]
mov x0,#1065353216
fmov s3,w0
fcmp s2,s3
b.ne .ukr0_try3
b .ukr0_case2
.ukr0_try3:
b .ukr0_case3
.ukr0_try2:
ldr s2, [x4]
mov x0,#1065353216
fmov s3,w0
fcmp s2,s3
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
add x1,x1,#-4
st1w {za0h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 0]}, p0, [x0]
add x0,x0,x16
st1w {za2h.s[w12, 0]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 0]}, p0, [x0]
add x0,x0,x17
st1w {za0h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 1]}, p0, [x0]
add x0,x0,x16
st1w {za2h.s[w12, 1]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 1]}, p0, [x0]
add x0,x0,x17
st1w {za0h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 2]}, p0, [x0]
add x0,x0,x16
st1w {za2h.s[w12, 2]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 2]}, p0, [x0]
add x0,x0,x17
st1w {za0h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za1h.s[w12, 3]}, p0, [x0]
add x0,x0,x16
st1w {za2h.s[w12, 3]}, p0, [x0]
incb x0, ALL, MUL #1
st1w {za3h.s[w12, 3]}, p0, [x0]
add x0,x0,x17
add x12,x12,#4
cbnz x1,.ukr1_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1w {z0.s}, p0, [x0]
st1w {z1.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case1:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z2.s}, p0/z, [x4]
.ukr2_slices:
add x1,x1,#-4
mova z3.s,p0/m,za0h.s[w12,0]
mova z4.s,p0/m,za1h.s[w12,0]
fmul z5.s,z3.s,z2.s
fmul z6.s,z4.s,z2.s
st1w {z5.s}, p0, [x0]
mova z7.s,p0/m,za2h.s[w12,0]
mova z16.s,p0/m,za3h.s[w12,0]
fmul z17.s,z7.s,z2.s
fmul z18.s,z16.s,z2.s
st1w {z6.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
mova z19.s,p0/m,za0h.s[w12,1]
mova z20.s,p0/m,za1h.s[w12,1]
fmul z21.s,z19.s,z2.s
fmul z22.s,z20.s,z2.s
st1w {z17.s}, p0, [x0]
st1w {z18.s}, p0, [x0, #1, MUL VL]
mova z23.s,p0/m,za2h.s[w12,1]
mova z24.s,p0/m,za3h.s[w12,1]
fmul z25.s,z23.s,z2.s
fmul z26.s,z24.s,z2.s
add x0,x0,x19
st1w {z21.s}, p0, [x0]
mova z27.s,p0/m,za0h.s[w12,2]
mova z28.s,p0/m,za1h.s[w12,2]
fmul z29.s,z27.s,z2.s
fmul z30.s,z28.s,z2.s
st1w {z22.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
mova z31.s,p0/m,za2h.s[w12,2]
mova z8.s,p0/m,za3h.s[w12,2]
fmul z9.s,z31.s,z2.s
fmul z10.s,z8.s,z2.s
st1w {z25.s}, p0, [x0]
st1w {z26.s}, p0, [x0, #1, MUL VL]
mova z11.s,p0/m,za0h.s[w12,3]
mova z12.s,p0/m,za1h.s[w12,3]
fmul z13.s,z11.s,z2.s
fmul z14.s,z12.s,z2.s
add x0,x0,x19
st1w {z29.s}, p0, [x0]
mova z15.s,p0/m,za2h.s[w12,3]
mova z3.s,p0/m,za3h.s[w12,3]
fmul z5.s,z15.s,z2.s
fmul z6.s,z3.s,z2.s
st1w {z30.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1w {z9.s}, p0, [x0]
st1w {z10.s}, p0, [x0, #1, MUL VL]
add x0,x0,x19
st1w {z13.s}, p0, [x0]
st1w {z14.s}, p0, [x0, #1, MUL VL]
add x0,x0,x8
st1w {z5.s}, p0, [x0]
st1w {z6.s}, p0, [x0, #1, MUL VL]
add x0,x0,x19
add x12,x12,#4
cbnz x1,.ukr2_slices
fmul z3.s,z0.s,z2.s
fmul z0.s,z1.s,z2.s
sub x0,x0,x8
add x0,x0,x8, LSL #1
st1w {z3.s}, p0, [x0]
st1w {z0.s}, p0, [x0, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case2:
mov x0,x3
mov x1,x7
mov x12,#0
.ukr3_slices:
add x1,x1,#-4
mova z2.s,p0/m,za0h.s[w12,0]
ld1w {z3.s}, p0/z, [x0]
mova z4.s,p0/m,za1h.s[w12,0]
fadd z3.s,z2.s,z3.s
ld1w {z5.s}, p0/z, [x0, #1, MUL VL]
mova z6.s,p0/m,za2h.s[w12,0]
fadd z5.s,z4.s,z5.s
add x0,x0,x8
st1w {z3.s}, p0, [x3]
mova z7.s,p0/m,za3h.s[w12,0]
st1w {z5.s}, p0, [x3, #1, MUL VL]
mova z16.s,p0/m,za0h.s[w12,1]
mova z17.s,p0/m,za1h.s[w12,1]
ld1w {z18.s}, p0/z, [x0]
add x3,x3,x8
mova z19.s,p0/m,za2h.s[w12,1]
mova z20.s,p0/m,za3h.s[w12,1]
fadd z18.s,z6.s,z18.s
ld1w {z21.s}, p0/z, [x0, #1, MUL VL]
mova z22.s,p0/m,za0h.s[w12,2]
fadd z21.s,z7.s,z21.s
add x0,x0,x19
st1w {z18.s}, p0, [x3]
mova z23.s,p0/m,za1h.s[w12,2]
st1w {z21.s}, p0, [x3, #1, MUL VL]
mova z24.s,p0/m,za2h.s[w12,2]
mova z25.s,p0/m,za3h.s[w12,2]
ld1w {z26.s}, p0/z, [x0]
add x3,x3,x19
mova z27.s,p0/m,za0h.s[w12,3]
mova z28.s,p0/m,za1h.s[w12,3]
fadd z26.s,z16.s,z26.s
ld1w {z29.s}, p0/z, [x0, #1, MUL VL]
mova z30.s,p0/m,za2h.s[w12,3]
fadd z29.s,z17.s,z29.s
add x0,x0,x8
st1w {z26.s}, p0, [x3]
mova z2.s,p0/m,za3h.s[w12,3]
st1w {z29.s}, p0, [x3, #1, MUL VL]
ld1w {z31.s}, p0/z, [x0]
add x3,x3,x8
fadd z31.s,z19.s,z31.s
ld1w {z8.s}, p0/z, [x0, #1, MUL VL]
fadd z8.s,z20.s,z8.s
add x0,x0,x19
st1w {z31.s}, p0, [x3]
st1w {z8.s}, p0, [x3, #1, MUL VL]
ld1w {z9.s}, p0/z, [x0]
add x3,x3,x19
fadd z9.s,z22.s,z9.s
ld1w {z10.s}, p0/z, [x0, #1, MUL VL]
fadd z10.s,z23.s,z10.s
add x0,x0,x8
st1w {z9.s}, p0, [x3]
st1w {z10.s}, p0, [x3, #1, MUL VL]
ld1w {z11.s}, p0/z, [x0]
add x3,x3,x8
fadd z11.s,z24.s,z11.s
ld1w {z12.s}, p0/z, [x0, #1, MUL VL]
fadd z12.s,z25.s,z12.s
add x0,x0,x19
st1w {z11.s}, p0, [x3]
st1w {z12.s}, p0, [x3, #1, MUL VL]
ld1w {z13.s}, p0/z, [x0]
add x3,x3,x19
fadd z13.s,z27.s,z13.s
ld1w {z14.s}, p0/z, [x0, #1, MUL VL]
fadd z14.s,z28.s,z14.s
add x0,x0,x8
st1w {z13.s}, p0, [x3]
st1w {z14.s}, p0, [x3, #1, MUL VL]
ld1w {z15.s}, p0/z, [x0]
add x3,x3,x8
fadd z15.s,z30.s,z15.s
ld1w {z3.s}, p0/z, [x0, #1, MUL VL]
fadd z3.s,z2.s,z3.s
st1w {z15.s}, p0, [x3]
add x0,x0,x19
st1w {z3.s}, p0, [x3, #1, MUL VL]
add x3,x3,x19
add x12,x12,#4
cbnz x1,.ukr3_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
sub x3,x3,x8
ld1w {z2.s}, p0/z, [x0]
fadd z2.s,z0.s,z2.s
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fadd z0.s,z1.s,z0.s
mov x3,x0
st1w {z2.s}, p0, [x3]
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case3:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z2.s}, p0/z, [x4]
.ukr4_slices:
add x1,x1,#-4
mova z3.s,p0/m,za0h.s[w12,0]
ld1w {z4.s}, p0/z, [x0]
mova z5.s,p0/m,za1h.s[w12,0]
fmla z4.s,p0/m,z3.s,z2.s
ld1w {z6.s}, p0/z, [x0, #1, MUL VL]
mova z7.s,p0/m,za2h.s[w12,0]
fmla z6.s,p0/m,z5.s,z2.s
add x0,x0,x8
st1w {z4.s}, p0, [x3]
mova z16.s,p0/m,za3h.s[w12,0]
st1w {z6.s}, p0, [x3, #1, MUL VL]
mova z17.s,p0/m,za0h.s[w12,1]
mova z18.s,p0/m,za1h.s[w12,1]
ld1w {z19.s}, p0/z, [x0]
add x3,x3,x8
mova z20.s,p0/m,za2h.s[w12,1]
mova z21.s,p0/m,za3h.s[w12,1]
fmla z19.s,p0/m,z7.s,z2.s
ld1w {z22.s}, p0/z, [x0, #1, MUL VL]
mova z23.s,p0/m,za0h.s[w12,2]
fmla z22.s,p0/m,z16.s,z2.s
add x0,x0,x19
st1w {z19.s}, p0, [x3]
mova z24.s,p0/m,za1h.s[w12,2]
st1w {z22.s}, p0, [x3, #1, MUL VL]
mova z25.s,p0/m,za2h.s[w12,2]
mova z26.s,p0/m,za3h.s[w12,2]
ld1w {z27.s}, p0/z, [x0]
add x3,x3,x19
mova z28.s,p0/m,za0h.s[w12,3]
mova z29.s,p0/m,za1h.s[w12,3]
fmla z27.s,p0/m,z17.s,z2.s
ld1w {z30.s}, p0/z, [x0, #1, MUL VL]
mova z31.s,p0/m,za2h.s[w12,3]
fmla z30.s,p0/m,z18.s,z2.s
add x0,x0,x8
st1w {z27.s}, p0, [x3]
mova z3.s,p0/m,za3h.s[w12,3]
st1w {z30.s}, p0, [x3, #1, MUL VL]
ld1w {z8.s}, p0/z, [x0]
add x3,x3,x8
fmla z8.s,p0/m,z20.s,z2.s
ld1w {z9.s}, p0/z, [x0, #1, MUL VL]
fmla z9.s,p0/m,z21.s,z2.s
add x0,x0,x19
st1w {z8.s}, p0, [x3]
st1w {z9.s}, p0, [x3, #1, MUL VL]
ld1w {z10.s}, p0/z, [x0]
add x3,x3,x19
fmla z10.s,p0/m,z23.s,z2.s
ld1w {z11.s}, p0/z, [x0, #1, MUL VL]
fmla z11.s,p0/m,z24.s,z2.s
add x0,x0,x8
st1w {z10.s}, p0, [x3]
st1w {z11.s}, p0, [x3, #1, MUL VL]
ld1w {z12.s}, p0/z, [x0]
add x3,x3,x8
fmla z12.s,p0/m,z25.s,z2.s
ld1w {z13.s}, p0/z, [x0, #1, MUL VL]
fmla z13.s,p0/m,z26.s,z2.s
add x0,x0,x19
st1w {z12.s}, p0, [x3]
st1w {z13.s}, p0, [x3, #1, MUL VL]
ld1w {z14.s}, p0/z, [x0]
add x3,x3,x19
fmla z14.s,p0/m,z28.s,z2.s
ld1w {z15.s}, p0/z, [x0, #1, MUL VL]
fmla z15.s,p0/m,z29.s,z2.s
add x0,x0,x8
st1w {z14.s}, p0, [x3]
st1w {z15.s}, p0, [x3, #1, MUL VL]
ld1w {z4.s}, p0/z, [x0]
add x3,x3,x8
fmla z4.s,p0/m,z31.s,z2.s
ld1w {z6.s}, p0/z, [x0, #1, MUL VL]
fmla z6.s,p0/m,z3.s,z2.s
st1w {z4.s}, p0, [x3]
add x0,x0,x19
st1w {z6.s}, p0, [x3, #1, MUL VL]
add x3,x3,x19
add x12,x12,#4
cbnz x1,.ukr4_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
sub x3,x3,x8
ld1w {z3.s}, p0/z, [x0]
fmla z3.s,p0/m,z0.s,z2.s
ld1w {z0.s}, p0/z, [x0, #1, MUL VL]
fmla z0.s,p0/m,z1.s,z2.s
mov x3,x0
st1w {z3.s}, p0, [x3]
st1w {z0.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case4:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z2.s}, p0/z, [x5]
.ukr5_slices:
add x1,x1,#-4
mova z3.s,p0/m,za0h.s[w12,0]
ld1w {z4.s}, p0/z, [x0]
mova z5.s,p0/m,za1h.s[w12,0]
fmla z3.s,p0/m,z4.s,z2.s
ld1w {z6.s}, p0/z, [x0, #1, MUL VL]
mova z7.s,p0/m,za2h.s[w12,0]
fmla z5.s,p0/m,z6.s,z2.s
add x0,x0,x8
st1w {z3.s}, p0, [x3]
mova z16.s,p0/m,za3h.s[w12,0]
st1w {z5.s}, p0, [x3, #1, MUL VL]
mova za0h.s[w12,0],p0/m,z3.s
mova za1h.s[w12,0],p0/m,z5.s
ld1w {z17.s}, p0/z, [x0]
add x3,x3,x8
mova z18.s,p0/m,za0h.s[w12,1]
mova z19.s,p0/m,za1h.s[w12,1]
fmla z7.s,p0/m,z17.s,z2.s
ld1w {z20.s}, p0/z, [x0, #1, MUL VL]
fmla z16.s,p0/m,z20.s,z2.s
add x0,x0,x19
st1w {z7.s}, p0, [x3]
mova za2h.s[w12,0],p0/m,z7.s
st1w {z16.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,0],p0/m,z16.s
mova z21.s,p0/m,za2h.s[w12,1]
ld1w {z22.s}, p0/z, [x0]
add x3,x3,x19
mova z23.s,p0/m,za3h.s[w12,1]
fmla z18.s,p0/m,z22.s,z2.s
ld1w {z24.s}, p0/z, [x0, #1, MUL VL]
fmla z19.s,p0/m,z24.s,z2.s
add x0,x0,x8
st1w {z18.s}, p0, [x3]
mova za0h.s[w12,1],p0/m,z18.s
st1w {z19.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,1],p0/m,z19.s
mova z25.s,p0/m,za0h.s[w12,2]
ld1w {z26.s}, p0/z, [x0]
add x3,x3,x8
mova z27.s,p0/m,za1h.s[w12,2]
fmla z21.s,p0/m,z26.s,z2.s
ld1w {z28.s}, p0/z, [x0, #1, MUL VL]
fmla z23.s,p0/m,z28.s,z2.s
add x0,x0,x19
st1w {z21.s}, p0, [x3]
mova za2h.s[w12,1],p0/m,z21.s
st1w {z23.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,1],p0/m,z23.s
mova z29.s,p0/m,za2h.s[w12,2]
ld1w {z30.s}, p0/z, [x0]
add x3,x3,x19
mova z31.s,p0/m,za3h.s[w12,2]
fmla z25.s,p0/m,z30.s,z2.s
ld1w {z8.s}, p0/z, [x0, #1, MUL VL]
fmla z27.s,p0/m,z8.s,z2.s
add x0,x0,x8
st1w {z25.s}, p0, [x3]
mova za0h.s[w12,2],p0/m,z25.s
st1w {z27.s}, p0, [x3, #1, MUL VL]
mova za1h.s[w12,2],p0/m,z27.s
mova z9.s,p0/m,za0h.s[w12,3]
ld1w {z10.s}, p0/z, [x0]
add x3,x3,x8
mova z11.s,p0/m,za1h.s[w12,3]
fmla z29.s,p0/m,z10.s,z2.s
ld1w {z12.s}, p0/z, [x0, #1, MUL VL]
fmla z31.s,p0/m,z12.s,z2.s
add x0,x0,x19
st1w {z29.s}, p0, [x3]
mova za2h.s[w12,2],p0/m,z29.s
st1w {z31.s}, p0, [x3, #1, MUL VL]
mova za3h.s[w12,2],p0/m,z31.s
mova z13.s,p0/m,za2h.s[w12,3]
ld1w {z14.s}, p0/z, [x0]
add x3,x3,x19
mova z3.s,p0/m,za3h.s[w12,3]
fmla z9.s,p0/m,z14.s,z2.s
ld1w {z15.s}, p0/z, [x0, #1, MUL VL]
fmla z11.s,p0/m,z15.s,z2.s
add x0,x0,x8
st1w {z9.s}, p0, [x3]
mova za0h.s[w12,3],p0/m,z9.s
ld1w {z4.s}, p0/z, [x0]
mova za1h.s[w12,3],p0/m,z11.s
fmla z13.s,p0/m,z4.s,z2.s
ld1w {z6.s}, p0/z, [x0, #1, MUL VL]
st1w {z11.s}, p0, [x3, #1, MUL VL]
mova za2h.s[w12,3],p0/m,z13.s
add x0,x0,x19
fmla z3.s,p0/m,z6.s,z2.s
add x3,x3,x8
mova za3h.s[w12,3],p0/m,z3.s
st1w {z13.s}, p0, [x3]
st1w {z3.s}, p0, [x3, #1, MUL VL]
add x3,x3,x19
add x12,x12,#4
cbnz x1,.ukr5_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
sub x3,x3,x8
ld1w {z3.s}, p0/z, [x0]
ld1w {z4.s}, p0/z, [x0, #1, MUL VL]
fmla z0.s,p0/m,z3.s,z2.s
mov x3,x0
st1w {z0.s}, p0, [x3]
fmla z1.s,p0/m,z4.s,z2.s
st1w {z1.s}, p0, [x3, #1, MUL VL]
b .ukr0_cases_end
.ukr0_case5:
mov x0,x3
mov x1,x7
mov x12,#0
ld1rw {z2.s}, p0/z, [x5]
ld1rw {z3.s}, p0/z, [x4]
.ukr6_slices:
add x1,x1,#-4
ld1w {z4.s}, p0/z, [x0]
mova z5.s,p0/m,za0h.s[w12,0]
mova z6.s,p0/m,za1h.s[w12,0]
fmul z4.s,z4.s,z2.s
ld1w {z7.s}, p0/z, [x0, #1, MUL VL]
mova z16.s,p0/m,za2h.s[w12,0]
fmul z7.s,z7.s,z2.s
fmla z4.s,p0/m,z5.s,z3.s
add x0,x0,x8
ld1w {z17.s}, p0/z, [x0]
mova z18.s,p0/m,za3h.s[w12,0]
mova z19.s,p0/m,za0h.s[w12,1]
fmla z7.s,p0/m,z6.s,z3.s
fmul z17.s,z17.s,z2.s
ld1w {z20.s}, p0/z, [x0, #1, MUL VL]
st1w {z4.s}, p0, [x3]
add x0,x0,x19
mova z21.s,p0/m,za1h.s[w12,1]
mova z22.s,p0/m,za2h.s[w12,1]
fmul z20.s,z20.s,z2.s
fmla z17.s,p0/m,z16.s,z3.s
st1w {z7.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z23.s}, p0/z, [x0]
mova z24.s,p0/m,za3h.s[w12,1]
mova z25.s,p0/m,za0h.s[w12,2]
fmla z20.s,p0/m,z18.s,z3.s
fmul z23.s,z23.s,z2.s
ld1w {z26.s}, p0/z, [x0, #1, MUL VL]
st1w {z17.s}, p0, [x3]
add x0,x0,x8
mova z27.s,p0/m,za1h.s[w12,2]
mova z28.s,p0/m,za2h.s[w12,2]
fmul z26.s,z26.s,z2.s
fmla z23.s,p0/m,z19.s,z3.s
st1w {z20.s}, p0, [x3, #1, MUL VL]
add x3,x3,x19
ld1w {z29.s}, p0/z, [x0]
mova z30.s,p0/m,za3h.s[w12,2]
mova z31.s,p0/m,za0h.s[w12,3]
fmla z26.s,p0/m,z21.s,z3.s
fmul z29.s,z29.s,z2.s
ld1w {z8.s}, p0/z, [x0, #1, MUL VL]
st1w {z23.s}, p0, [x3]
add x0,x0,x19
mova z9.s,p0/m,za1h.s[w12,3]
mova z5.s,p0/m,za2h.s[w12,3]
fmul z8.s,z8.s,z2.s
fmla z29.s,p0/m,z22.s,z3.s
st1w {z26.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z10.s}, p0/z, [x0]
mova z6.s,p0/m,za3h.s[w12,3]
fmla z8.s,p0/m,z24.s,z3.s
fmul z10.s,z10.s,z2.s
ld1w {z11.s}, p0/z, [x0, #1, MUL VL]
st1w {z29.s}, p0, [x3]
add x0,x0,x8
fmul z11.s,z11.s,z2.s
fmla z10.s,p0/m,z25.s,z3.s
st1w {z8.s}, p0, [x3, #1, MUL VL]
add x3,x3,x19
ld1w {z12.s}, p0/z, [x0]
fmla z11.s,p0/m,z27.s,z3.s
fmul z12.s,z12.s,z2.s
ld1w {z13.s}, p0/z, [x0, #1, MUL VL]
st1w {z10.s}, p0, [x3]
add x0,x0,x19
fmul z13.s,z13.s,z2.s
fmla z12.s,p0/m,z28.s,z3.s
st1w {z11.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
ld1w {z14.s}, p0/z, [x0]
fmla z13.s,p0/m,z30.s,z3.s
fmul z14.s,z14.s,z2.s
ld1w {z15.s}, p0/z, [x0, #1, MUL VL]
st1w {z12.s}, p0, [x3]
add x0,x0,x8
fmul z15.s,z15.s,z2.s
fmla z14.s,p0/m,z31.s,z3.s
st1w {z13.s}, p0, [x3, #1, MUL VL]
add x3,x3,x19
ld1w {z4.s}, p0/z, [x0]
fmla z15.s,p0/m,z9.s,z3.s
fmul z4.s,z4.s,z2.s
ld1w {z7.s}, p0/z, [x0, #1, MUL VL]
st1w {z14.s}, p0, [x3]
add x0,x0,x19
fmul z7.s,z7.s,z2.s
fmla z4.s,p0/m,z5.s,z3.s
st1w {z15.s}, p0, [x3, #1, MUL VL]
add x3,x3,x8
fmla z7.s,p0/m,z6.s,z3.s
st1w {z4.s}, p0, [x3]
st1w {z7.s}, p0, [x3, #1, MUL VL]
add x3,x3,x19
add x12,x12,#4
cbnz x1,.ukr6_slices
sub x0,x0,x8
add x0,x0,x8, LSL #1
ld1w {z4.s}, p0/z, [x0]
ld1w {z5.s}, p0/z, [x0, #1, MUL VL]
sub x3,x3,x8
fmul z4.s,z4.s,z2.s
fmla z4.s,p0/m,z0.s,z3.s
fmul z5.s,z5.s,z2.s
fmla z5.s,p0/m,z1.s,z3.s
mov x3,x0
st1w {z4.s}, p0, [x3]
st1w {z5.s}, p0, [x3, #1, MUL VL]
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
.size bli_sgemm_ukrgen_sme_sf_2vx2v_1x2v_asm, .-bli_sgemm_ukrgen_sme_sf_2vx2v_1x2v_asm
.section .note.GNU-stack,"",%progbits
