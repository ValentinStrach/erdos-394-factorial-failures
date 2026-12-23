module
public import Pem394.Cert

/-! Kernel count of the certified residues modulo 8! = 40320, in blocks of 1024. -/

@[expose] public section
namespace Pem394
theorem eight_b0 : cnt 8 0 1024 = 187 := by decide +kernel
theorem eight_b1 : cnt 8 1024 1024 = 186 := by decide +kernel
theorem eight_b2 : cnt 8 2048 1024 = 188 := by decide +kernel
theorem eight_b3 : cnt 8 3072 1024 = 193 := by decide +kernel
theorem eight_b4 : cnt 8 4096 1024 = 189 := by decide +kernel
theorem eight_b5 : cnt 8 5120 1024 = 182 := by decide +kernel
theorem eight_b6 : cnt 8 6144 1024 = 191 := by decide +kernel
theorem eight_b7 : cnt 8 7168 1024 = 193 := by decide +kernel
theorem eight_b8 : cnt 8 8192 1024 = 190 := by decide +kernel
theorem eight_b9 : cnt 8 9216 1024 = 184 := by decide +kernel
theorem eight_b10 : cnt 8 10240 1024 = 189 := by decide +kernel
theorem eight_b11 : cnt 8 11264 1024 = 192 := by decide +kernel
theorem eight_b12 : cnt 8 12288 1024 = 187 := by decide +kernel
theorem eight_b13 : cnt 8 13312 1024 = 185 := by decide +kernel
theorem eight_b14 : cnt 8 14336 1024 = 194 := by decide +kernel
theorem eight_b15 : cnt 8 15360 1024 = 181 := by decide +kernel
theorem eight_b16 : cnt 8 16384 1024 = 188 := by decide +kernel
theorem eight_b17 : cnt 8 17408 1024 = 192 := by decide +kernel
theorem eight_b18 : cnt 8 18432 1024 = 189 := by decide +kernel
theorem eight_b19 : cnt 8 19456 1024 = 182 := by decide +kernel
theorem eight_b20 : cnt 8 20480 1024 = 188 := by decide +kernel
theorem eight_b21 : cnt 8 21504 1024 = 193 := by decide +kernel
theorem eight_b22 : cnt 8 22528 1024 = 189 := by decide +kernel
theorem eight_b23 : cnt 8 23552 1024 = 189 := by decide +kernel
theorem eight_b24 : cnt 8 24576 1024 = 184 := by decide +kernel
theorem eight_b25 : cnt 8 25600 1024 = 189 := by decide +kernel
theorem eight_b26 : cnt 8 26624 1024 = 194 := by decide +kernel
theorem eight_b27 : cnt 8 27648 1024 = 184 := by decide +kernel
theorem eight_b28 : cnt 8 28672 1024 = 193 := by decide +kernel
theorem eight_b29 : cnt 8 29696 1024 = 184 := by decide +kernel
theorem eight_b30 : cnt 8 30720 1024 = 186 := by decide +kernel
theorem eight_b31 : cnt 8 31744 1024 = 197 := by decide +kernel
theorem eight_b32 : cnt 8 32768 1024 = 183 := by decide +kernel
theorem eight_b33 : cnt 8 33792 1024 = 186 := by decide +kernel
theorem eight_b34 : cnt 8 34816 1024 = 189 := by decide +kernel
theorem eight_b35 : cnt 8 35840 1024 = 192 := by decide +kernel
theorem eight_b36 : cnt 8 36864 1024 = 186 := by decide +kernel
theorem eight_b37 : cnt 8 37888 1024 = 189 := by decide +kernel
theorem eight_b38 : cnt 8 38912 1024 = 188 := by decide +kernel
theorem eight_b39 : cnt 8 39936 384 = 71 := by decide +kernel
theorem eight_p0 : cnt 8 0 0 = 0 := rfl
theorem eight_p1 : cnt 8 0 1024 = 187 := by
  rw [show (1024 : ℕ) = 0 + 1024 from rfl, cnt_add, eight_p0, show (0 + 0 : ℕ) = 0 from rfl, eight_b0]
theorem eight_p2 : cnt 8 0 2048 = 373 := by
  rw [show (2048 : ℕ) = 1024 + 1024 from rfl, cnt_add, eight_p1, show (0 + 1024 : ℕ) = 1024 from rfl, eight_b1]
theorem eight_p3 : cnt 8 0 3072 = 561 := by
  rw [show (3072 : ℕ) = 2048 + 1024 from rfl, cnt_add, eight_p2, show (0 + 2048 : ℕ) = 2048 from rfl, eight_b2]
theorem eight_p4 : cnt 8 0 4096 = 754 := by
  rw [show (4096 : ℕ) = 3072 + 1024 from rfl, cnt_add, eight_p3, show (0 + 3072 : ℕ) = 3072 from rfl, eight_b3]
theorem eight_p5 : cnt 8 0 5120 = 943 := by
  rw [show (5120 : ℕ) = 4096 + 1024 from rfl, cnt_add, eight_p4, show (0 + 4096 : ℕ) = 4096 from rfl, eight_b4]
theorem eight_p6 : cnt 8 0 6144 = 1125 := by
  rw [show (6144 : ℕ) = 5120 + 1024 from rfl, cnt_add, eight_p5, show (0 + 5120 : ℕ) = 5120 from rfl, eight_b5]
theorem eight_p7 : cnt 8 0 7168 = 1316 := by
  rw [show (7168 : ℕ) = 6144 + 1024 from rfl, cnt_add, eight_p6, show (0 + 6144 : ℕ) = 6144 from rfl, eight_b6]
theorem eight_p8 : cnt 8 0 8192 = 1509 := by
  rw [show (8192 : ℕ) = 7168 + 1024 from rfl, cnt_add, eight_p7, show (0 + 7168 : ℕ) = 7168 from rfl, eight_b7]
theorem eight_p9 : cnt 8 0 9216 = 1699 := by
  rw [show (9216 : ℕ) = 8192 + 1024 from rfl, cnt_add, eight_p8, show (0 + 8192 : ℕ) = 8192 from rfl, eight_b8]
theorem eight_p10 : cnt 8 0 10240 = 1883 := by
  rw [show (10240 : ℕ) = 9216 + 1024 from rfl, cnt_add, eight_p9, show (0 + 9216 : ℕ) = 9216 from rfl, eight_b9]
theorem eight_p11 : cnt 8 0 11264 = 2072 := by
  rw [show (11264 : ℕ) = 10240 + 1024 from rfl, cnt_add, eight_p10, show (0 + 10240 : ℕ) = 10240 from rfl, eight_b10]
theorem eight_p12 : cnt 8 0 12288 = 2264 := by
  rw [show (12288 : ℕ) = 11264 + 1024 from rfl, cnt_add, eight_p11, show (0 + 11264 : ℕ) = 11264 from rfl, eight_b11]
theorem eight_p13 : cnt 8 0 13312 = 2451 := by
  rw [show (13312 : ℕ) = 12288 + 1024 from rfl, cnt_add, eight_p12, show (0 + 12288 : ℕ) = 12288 from rfl, eight_b12]
theorem eight_p14 : cnt 8 0 14336 = 2636 := by
  rw [show (14336 : ℕ) = 13312 + 1024 from rfl, cnt_add, eight_p13, show (0 + 13312 : ℕ) = 13312 from rfl, eight_b13]
theorem eight_p15 : cnt 8 0 15360 = 2830 := by
  rw [show (15360 : ℕ) = 14336 + 1024 from rfl, cnt_add, eight_p14, show (0 + 14336 : ℕ) = 14336 from rfl, eight_b14]
theorem eight_p16 : cnt 8 0 16384 = 3011 := by
  rw [show (16384 : ℕ) = 15360 + 1024 from rfl, cnt_add, eight_p15, show (0 + 15360 : ℕ) = 15360 from rfl, eight_b15]
theorem eight_p17 : cnt 8 0 17408 = 3199 := by
  rw [show (17408 : ℕ) = 16384 + 1024 from rfl, cnt_add, eight_p16, show (0 + 16384 : ℕ) = 16384 from rfl, eight_b16]
theorem eight_p18 : cnt 8 0 18432 = 3391 := by
  rw [show (18432 : ℕ) = 17408 + 1024 from rfl, cnt_add, eight_p17, show (0 + 17408 : ℕ) = 17408 from rfl, eight_b17]
theorem eight_p19 : cnt 8 0 19456 = 3580 := by
  rw [show (19456 : ℕ) = 18432 + 1024 from rfl, cnt_add, eight_p18, show (0 + 18432 : ℕ) = 18432 from rfl, eight_b18]
theorem eight_p20 : cnt 8 0 20480 = 3762 := by
  rw [show (20480 : ℕ) = 19456 + 1024 from rfl, cnt_add, eight_p19, show (0 + 19456 : ℕ) = 19456 from rfl, eight_b19]
theorem eight_p21 : cnt 8 0 21504 = 3950 := by
  rw [show (21504 : ℕ) = 20480 + 1024 from rfl, cnt_add, eight_p20, show (0 + 20480 : ℕ) = 20480 from rfl, eight_b20]
theorem eight_p22 : cnt 8 0 22528 = 4143 := by
  rw [show (22528 : ℕ) = 21504 + 1024 from rfl, cnt_add, eight_p21, show (0 + 21504 : ℕ) = 21504 from rfl, eight_b21]
theorem eight_p23 : cnt 8 0 23552 = 4332 := by
  rw [show (23552 : ℕ) = 22528 + 1024 from rfl, cnt_add, eight_p22, show (0 + 22528 : ℕ) = 22528 from rfl, eight_b22]
theorem eight_p24 : cnt 8 0 24576 = 4521 := by
  rw [show (24576 : ℕ) = 23552 + 1024 from rfl, cnt_add, eight_p23, show (0 + 23552 : ℕ) = 23552 from rfl, eight_b23]
theorem eight_p25 : cnt 8 0 25600 = 4705 := by
  rw [show (25600 : ℕ) = 24576 + 1024 from rfl, cnt_add, eight_p24, show (0 + 24576 : ℕ) = 24576 from rfl, eight_b24]
theorem eight_p26 : cnt 8 0 26624 = 4894 := by
  rw [show (26624 : ℕ) = 25600 + 1024 from rfl, cnt_add, eight_p25, show (0 + 25600 : ℕ) = 25600 from rfl, eight_b25]
theorem eight_p27 : cnt 8 0 27648 = 5088 := by
  rw [show (27648 : ℕ) = 26624 + 1024 from rfl, cnt_add, eight_p26, show (0 + 26624 : ℕ) = 26624 from rfl, eight_b26]
theorem eight_p28 : cnt 8 0 28672 = 5272 := by
  rw [show (28672 : ℕ) = 27648 + 1024 from rfl, cnt_add, eight_p27, show (0 + 27648 : ℕ) = 27648 from rfl, eight_b27]
theorem eight_p29 : cnt 8 0 29696 = 5465 := by
  rw [show (29696 : ℕ) = 28672 + 1024 from rfl, cnt_add, eight_p28, show (0 + 28672 : ℕ) = 28672 from rfl, eight_b28]
theorem eight_p30 : cnt 8 0 30720 = 5649 := by
  rw [show (30720 : ℕ) = 29696 + 1024 from rfl, cnt_add, eight_p29, show (0 + 29696 : ℕ) = 29696 from rfl, eight_b29]
theorem eight_p31 : cnt 8 0 31744 = 5835 := by
  rw [show (31744 : ℕ) = 30720 + 1024 from rfl, cnt_add, eight_p30, show (0 + 30720 : ℕ) = 30720 from rfl, eight_b30]
theorem eight_p32 : cnt 8 0 32768 = 6032 := by
  rw [show (32768 : ℕ) = 31744 + 1024 from rfl, cnt_add, eight_p31, show (0 + 31744 : ℕ) = 31744 from rfl, eight_b31]
theorem eight_p33 : cnt 8 0 33792 = 6215 := by
  rw [show (33792 : ℕ) = 32768 + 1024 from rfl, cnt_add, eight_p32, show (0 + 32768 : ℕ) = 32768 from rfl, eight_b32]
theorem eight_p34 : cnt 8 0 34816 = 6401 := by
  rw [show (34816 : ℕ) = 33792 + 1024 from rfl, cnt_add, eight_p33, show (0 + 33792 : ℕ) = 33792 from rfl, eight_b33]
theorem eight_p35 : cnt 8 0 35840 = 6590 := by
  rw [show (35840 : ℕ) = 34816 + 1024 from rfl, cnt_add, eight_p34, show (0 + 34816 : ℕ) = 34816 from rfl, eight_b34]
theorem eight_p36 : cnt 8 0 36864 = 6782 := by
  rw [show (36864 : ℕ) = 35840 + 1024 from rfl, cnt_add, eight_p35, show (0 + 35840 : ℕ) = 35840 from rfl, eight_b35]
theorem eight_p37 : cnt 8 0 37888 = 6968 := by
  rw [show (37888 : ℕ) = 36864 + 1024 from rfl, cnt_add, eight_p36, show (0 + 36864 : ℕ) = 36864 from rfl, eight_b36]
theorem eight_p38 : cnt 8 0 38912 = 7157 := by
  rw [show (38912 : ℕ) = 37888 + 1024 from rfl, cnt_add, eight_p37, show (0 + 37888 : ℕ) = 37888 from rfl, eight_b37]
theorem eight_p39 : cnt 8 0 39936 = 7345 := by
  rw [show (39936 : ℕ) = 38912 + 1024 from rfl, cnt_add, eight_p38, show (0 + 38912 : ℕ) = 38912 from rfl, eight_b38]
theorem eight_p40 : cnt 8 0 40320 = 7416 := by
  rw [show (40320 : ℕ) = 39936 + 384 from rfl, cnt_add, eight_p39, show (0 + 39936 : ℕ) = 39936 from rfl, eight_b39]

/-- **7416 of the 40320 residues modulo 8! carry a certificate.** -/
theorem card_classes_eight : (classes 8).card = 7416 := by
  rw [card_classes_eq_cnt, show Nat.factorial 8 = 40320 from rfl, eight_p40]

end Pem394
