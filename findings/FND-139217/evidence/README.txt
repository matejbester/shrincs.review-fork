FND-139217 evidence: compile-only assembly of p521_ecmult_const_table_get
=========================================================================

Library: rbitcoin-org/libsecp521r1 at 5576d1da62415864b2046e0e208ad63f89d95258
(PIN-EXT-ext-libsecp521r1). Nothing was linked, run or emulated. Only the
compiler and the disassembler were used on the library's own translation unit.

Compiler: Ubuntu clang version 21.1.8 (6ubuntu1), llvm-objdump from the same
release. Comparison: powerpc-linux-gnu-gcc 15.2.0.

Build (run from the repository root):

  clang --target=powerpc-unknown-linux-gnu -isystem /usr/powerpc-linux-gnu/include \
    -std=c89 -O2 -DECMULT_WINDOW_SIZE=13 \
    -DENABLE_MODULE_EXTRAKEYS -DENABLE_MODULE_SCHNORRSIG -DENABLE_MODULE_HD \
    -DENABLE_MODULE_SILENTPAYMENTS (plus the other module macros of p521/Makefile) \
    -I p521/include -I p521/src -I src -c p521/src/secp521r1.c -o out.o
  llvm-objdump -d --no-show-raw-insn out.o   (function p521_ecmult_const_table_get)

On 32-bit PowerPC the library selects the 21x25 field and modinv32 by itself
(no 128-bit integer type); adding -DUSE_FORCE_WIDEMUL_INT64 gives a
byte-identical object. Removing all modules, ECMULT_WINDOW_SIZE 2 or 22,
-fPIC and -ffreestanding do not change the result.

clang -O2, default CPU, function p521_ecmult_const_table_get (third argument
`bits` in r5, loop counter m in r7):

  34d98:  srwi 3, 5, 4             negative = bits >> 4
  34d9c:  xori 3, 3, 1             negative ^= 1
  34dec:  stw 3, 176(1)            volatile store of negative
  34df0:  lwz 3, 176(1)            volatile load
  34df8:  neg 3, 3                 0 - negative
  34dfc:  xor 3, 5, 3              ^ bits
  34e00:  clrlwi 25, 3, 28         r25 = index = (...) & 15   (source L44)
  34e30:  li 7, 1                  m = 1
  34e38:  cmpw 7, 25               compare m with index       (source L52)
  34e3c:  li 10, 1
  34e40:  bt 2, 0x34e48            branch if equal (bc 12,2)  <-- on index
  34e44:  li 10, 0
  34e48:  stw 10, 92(1)            flag -> volatile vflag of the cmov
  ...
  34ec0:  addi 7, 7, 1             m++
  34ecc:  cmplwi 7, 16
  34ed4:  bf 2, 0x34e38            loop back-edge (on m only, public)

-Os: the same compare / li / bt / li sequence.
-O3: the loop is unrolled into 15 copies of `cmpwi 24, k ; li 25, 1 ;
bt 2, ... ; li 25, 0` for k = 1..15, r24 = index (clrlwi 24, 4, 28).

Configurations checked (clang 21.1.8 unless stated):

  branch on index         powerpc-unknown-linux-gnu default CPU, -mcpu=603e,
                          -mcpu=750, -mcpu=g4 (and g5 in 32-bit mode),
                          powerpc-unknown-eabi default CPU, at -O2, -O3, -Os
  no branch (isel)        -mcpu=e500, e500mc, e5500, 440, pwr7 at -O2/-O3/-Os
  no branch (cntlzw)      default CPU at -O0, -O1, -Oz
  no branch               powerpc-linux-gnu-gcc 15.2.0 at -O0..-O3, -Os
                          (gcc -O3 inlines the function into
                          p521_ecmult_const.part.0, still cntlzw)
  no branch               clang thumbv6m (cortex-m0), riscv32 rv32i/rv32e/
                          rv32imc, mipsel at -O2/-O3/-Os

Two independent builds agree: the first in the hunt lane, the second by the
refutation lane from scratch with the real PowerPC cross headers.
