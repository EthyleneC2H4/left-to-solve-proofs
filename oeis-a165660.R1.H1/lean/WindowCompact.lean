import OMAReductions.R_oeis_a165660_R1

/-!
Finite prime windows for [OEIS A165660](https://oeis.org/A165660).

The endpoints divide each dyadic interval above 1024 into 512 equal parts. Each endpoint
stores the prime count and prime sum strictly below it. A segmented Eratosthenes sieve
checks the differences between consecutive entries. To count long stretches of bits,
the proof separates positions modulo 32 and recovers each count and position sum by
reducing modulo (2^32 − 1)^2. Monotonicity encloses both inequalities on each interval.
-/

namespace A165660

open Finset

private def bitSum (x n : ℕ) (f : ℕ → ℕ) : ℕ :=
  ∑ i ∈ range n, if x.testBit i then f i else 0

private theorem bitSum_split (x n : ℕ) (f : ℕ → ℕ) :
    bitSum x (n+n) f = bitSum (x % 2^n) n f + bitSum (x >>> n) n (fun i ↦ f (n+i)) := by
  rw [bitSum, sum_range_add]
  congr 1
  · apply sum_congr rfl
    intro i hi
    simp [Nat.testBit_mod_two_pow, mem_range.mp hi]
  · simp [bitSum, Nat.testBit_shiftRight]

private theorem bitSum_offset (x n b : ℕ) :
    bitSum x n (fun i ↦ b+i) = b * bitSum x n (fun _ ↦ 1) + bitSum x n id := by
  unfold bitSum
  rw [mul_sum, ← sum_add_distrib]
  apply sum_congr rfl
  intro i _
  cases x.testBit i <;> simp

/-- The number of set bits and the sum of their positions in a byte. -/
private def byte (x : ℕ) : ℕ × ℕ :=
  let v := (0x721c76ddb669da66599565d96619855d9755956461d865d975599655555455955515444d534491235dd76599655595551544519454d53449524451134d935495244551441103415043d0f3390e334cd259d6655955519454d5344d9354952445514411034992545514415043d0f33d4f4390e3350d330cc245915415043d4f4390e3394e4350d3310c32ccb2354d4310c32d0b328ca2290a324c9220c821c87155d56519454d935495244992545514415043d0f345915415043d4f4390e3394e4350d3310c32ccb2419053d4f4394e4350d3354d4310c32d0b328ca2314c42d0b3290a324c922509320c821cc72188613d8f5394e4354d4310c3314c42d0b3290a324c922d4b4290a32509320c82210831cc7218c6214851294a425093210831cc721d07318c6214c52108411906314c5210c420c8310cc32088210481100400 >>> (10 * (x % 256))) % 1024
  (v % 16, v / 16)

private theorem byte_spec (x : ℕ) :
    byte x = (bitSum x 8 (fun _ ↦ 1), bitSum x 8 id) := by
  have h (f : ℕ → ℕ) : bitSum (x % 256) 8 f = bitSum x 8 f := by
    apply sum_congr rfl
    intro i hi
    change (if (x % 2^8).testBit i then f i else 0) = _
    rw [Nat.testBit_mod_two_pow x 8 i]
    simp [mem_range.mp hi]
  let y : Fin 256 := ⟨x % 256, Nat.mod_lt _ (by decide)⟩
  have check : ∀ i : Fin 256, byte i = (bitSum i 8 (fun _ ↦ 1), bitSum i 8 id) := by
    decide +kernel
  simpa [byte, y, h] using check y

private def width (h : ℕ) := 8 * 2^h

/-- Divide a bit interval by bytes. The second component uses local positions. -/
private def moments : ℕ → ℕ → ℕ × ℕ
  | 0, x => byte x
  | h+1, x =>
    let w := width h
    let (c,s) := moments h (x % 2^w)
    let (d,t) := moments h (x >>> w)
    (c+d, s+w*d+t)

private theorem moments_spec (h x : ℕ) :
    moments h x = (bitSum x (width h) (fun _ ↦ 1), bitSum x (width h) id) := by
  induction h generalizing x with
  | zero => exact byte_spec x
  | succ h ih =>
    have w : width (h+1) = width h + width h := by simp [width, pow_succ]; omega
    simp only [moments, ih, w, bitSum_split, id_eq, bitSum_offset, Prod.mk.injEq, true_and]
    omega

private def multiples (d : ℕ) : ℕ → ℕ
  | 0 => 1
  | h+1 => let a := multiples d h; a ||| (a <<< (d * 2^h))

private theorem multiples_spec {d : ℕ} (_hd : 0 < d) (h i : ℕ) :
    (multiples d h).testBit i = true ↔ ∃ j < 2^h, i = d*j := by
  induction h generalizing i with
  | zero =>
    simp only [multiples, pow_zero, Nat.lt_one_iff, exists_eq_left, mul_zero]
    exact Nat.testBit_one_eq_true_iff_self_eq_zero
  | succ h ih =>
    rw [multiples, Nat.testBit_or, Bool.or_eq_true, ih, Nat.testBit_shiftLeft]
    constructor
    · rintro (⟨j,hj,rfl⟩ | hr)
      · exact ⟨j, by rw [pow_succ]; omega, rfl⟩
      · obtain ⟨hle,hbit⟩ := Bool.and_eq_true_iff.mp hr
        have hle' := of_decide_eq_true hle
        obtain ⟨j,hj,he⟩ := (ih _).mp hbit
        refine ⟨2^h+j, by rw [pow_succ]; omega, ?_⟩
        rw [Nat.mul_add]
        omega
    · rintro ⟨j,hj,rfl⟩
      by_cases hsmall : j < 2^h
      · exact .inl ⟨j,hsmall,rfl⟩
      · right
        have hle : d * 2^h ≤ d*j := Nat.mul_le_mul_left _ (by omega)
        simp only [hle, decide_true, Bool.true_and]
        apply (ih _).mpr
        exact ⟨j-2^h, by rw [pow_succ] at hj; omega, (Nat.mul_sub ..).symm⟩

/-- Encode the count and first moment of one residue class modulo 32 in a single remainder.
For M = 2^32 − 1, the identity (1 + M)^j ≡ 1 + j*M modulo M² records both moments. -/
private abbrev laneBase : ℕ := 2^32
private abbrev laneMod : ℕ := 4294967295
private def laneWord (x r : ℕ) := (x >>> r) &&& multiples 32 11
private def occ (x r j : ℕ) := (x.testBit (32*j+r)).toNat
private def cLane (x r n : ℕ) := ∑ j ∈ range n, occ x r j
private def sLane (x r n : ℕ) := ∑ j ∈ range n, j * occ x r j
private def pLane (x r n : ℕ) := ∑ j ∈ range n, laneBase^j * occ x r j

private theorem lane_digit (x r j : ℕ) (hj : j < 2048) :
    (laneWord x r / laneBase^j) % laneBase = occ x r j := by
  rw [show laneBase^j = 2^(32*j) by rw [pow_mul], ← Nat.shiftRight_eq_div_pow]
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_mod_two_pow, Nat.testBit_shiftRight, laneWord, Nat.testBit_and,
      Nat.testBit_shiftRight]
  have stripe : (multiples 32 11).testBit (32*j+i) = decide (i%32 = 0 ∧ 32*j+i < 32*2048) := by
    apply Bool.eq_iff_iff.mpr
    rw [multiples_spec (by decide : 0 < 32), decide_eq_true_eq]
    norm_num
    constructor
    · rintro ⟨k,hk,h⟩
      omega
    · intro h
      exact ⟨(32*j+i)/32, by omega, by omega⟩
  rw [stripe,occ,Nat.testBit_bool_toNat]
  by_cases small : i < 32
  · by_cases zero : i = 0
    · subst i
      simp [Nat.add_comm (32*j) r, show 32*j < 32*2048 by omega]
    · have hm : i % 32 ≠ 0 := by omega
      simp [small,hm,zero]
  · have nz : i ≠ 0 := by omega
    simp [small,nz]

private theorem lane_poly (x r n : ℕ) (hn : n ≤ 2048) :
    laneWord x r % laneBase^n = pLane x r n := by
  induction n with
  | zero => simp [pLane, Nat.mod_one]
  | succ n ih =>
    rw [Nat.mod_pow_succ, ih (by omega), lane_digit x r n (by omega)]
    simp only [pLane, sum_range_succ]

private theorem lane_pow {j : ℕ} :
    laneBase^j ≡ 1 + laneMod*j [MOD laneMod^2] := by
  induction j with
  | zero => simp [Nat.ModEq]
  | succ j ih =>
    rw [pow_succ]
    calc
      _ ≡ (1+laneMod*j)*laneBase [MOD laneMod^2] := ih.mul_right _
      _ = (1+laneMod*(j+1)) + j*laneMod^2 := by
        change (1+laneMod*j)*(laneMod+1) = _
        ring
      _ ≡ 1+laneMod*(j+1) [MOD laneMod^2] := by
        unfold Nat.ModEq
        rw [Nat.add_mul_mod_self_right]

private theorem lane_mod (x r n : ℕ) :
    pLane x r n ≡ cLane x r n + laneMod*sLane x r n [MOD laneMod^2] := by
  induction n with
  | zero => simp [pLane,cLane,sLane,Nat.ModEq]
  | succ n ih =>
    calc
      pLane x r (n+1) = pLane x r n + laneBase^n * occ x r n := by simp [pLane, sum_range_succ]
      _ ≡ (cLane x r n + laneMod*sLane x r n) + (1+laneMod*n)*occ x r n [MOD laneMod^2] :=
        ih.add ((lane_pow (j := n)).mul_right _)
      _ = _ := by simp only [cLane,sLane,sum_range_succ]; ring

private def residue (x r n : ℕ) := laneWord x r % (2^(32*n)) % (laneMod^2)
private theorem residue_val (x r n : ℕ) (hn : n ≤ 2048) :
    residue x r n = cLane x r n + laneMod*sLane x r n := by
  have c : cLane x r n ≤ n := by
    calc
      _ ≤ ∑ _j ∈ range n, 1 := sum_le_sum (fun j _ ↦ Bool.toNat_le _)
      _ = n := by simp
  have s : sLane x r n ≤ n*n := by
    calc
      _ ≤ ∑ _j ∈ range n, n := sum_le_sum (fun j h ↦
        (Nat.mul_le_mul_left j (Bool.toNat_le _)).trans (by simpa using (mem_range.mp h).le))
      _ = n*n := by simp
  have bound := s.trans (Nat.mul_le_mul hn hn)
  have ub : cLane x r n + laneMod*sLane x r n < laneMod^2 := by
    norm_num [laneMod] at bound ⊢
    omega
  change laneWord x r % (2^(32*n)) % (laneMod^2) = _
  rw [pow_mul, lane_poly x r n hn]
  exact (show pLane x r n % laneMod^2 = (cLane x r n + laneMod*sLane x r n) % laneMod^2 from lane_mod x r n).trans (Nat.mod_eq_of_lt ub)

private theorem lane_moment_sums (x n : ℕ) :
    (∑ r ∈ range 32, cLane x r n) = bitSum x (32*n) (fun _ ↦ 1) ∧
    (∑ r ∈ range 32, (32*sLane x r n + r*cLane x r n)) = bitSum x (32*n) id := by
  induction n with
  | zero => simp [cLane, sLane, bitSum]
  | succ n ih =>
    have c (r : ℕ) : cLane x r (n+1) = cLane x r n + occ x r n := by simp [cLane, sum_range_succ]
    have w (r : ℕ) : 32*sLane x r (n+1)+r*cLane x r (n+1) =
        (32*sLane x r n+r*cLane x r n)+(32*n+r)*occ x r n := by
      simp only [sLane,cLane,sum_range_succ]
      ring
    rw [show 32*(n+1) = 32*n+32 by omega]
    have split (f : ℕ → ℕ) : bitSum x (32*n+32) f = bitSum x (32*n) f +
        ∑ r ∈ range 32, (if x.testBit (32*n+r) then f (32*n+r) else 0) := by
      rw [bitSum, sum_range_add]
      rfl
    constructor
    · simp only [c, sum_add_distrib, ih.1, split]
      apply congrArg (_ + ·)
      apply sum_congr rfl
      intro r _
      unfold occ
      cases x.testBit (32*n+r) <;> rfl
    · simp only [w, sum_add_distrib, ih.2, split]
      apply congrArg (_ + ·)
      apply sum_congr rfl
      intro r _
      unfold occ
      cases x.testBit (32*n+r) <;> simp


private def fastPair (x n : ℕ) : ℕ × ℕ :=
  (∑ r ∈ range 32, residue x r n % laneMod,
   ∑ r ∈ range 32, (32 * (residue x r n / laneMod) + r * (residue x r n % laneMod)))

private theorem fastPair_spec (x n : ℕ) (hn : n ≤ 2048) :
    fastPair x n = (bitSum x (32*n) (fun _ ↦ 1), bitSum x (32*n) id) := by
  have hc (r : ℕ) : cLane x r n < laneMod := by
    calc
      cLane x r n ≤ ∑ _j ∈ range n, 1 := sum_le_sum (fun _ _ ↦ Bool.toNat_le _)
      _ = n := by simp
      _ < laneMod := hn.trans_lt (by decide)
  have getC (r : ℕ) : residue x r n % laneMod = cLane x r n := by
    rw [residue_val x r n hn, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (hc r)]
  have getS (r : ℕ) : residue x r n / laneMod = sLane x r n := by
    rw [residue_val x r n hn, Nat.add_mul_div_left _ _ (by decide), Nat.div_eq_of_lt (hc r), Nat.zero_add]
  simpa only [fastPair, getC, getS, Prod.mk.injEq] using lane_moment_sums x n


private def first (b d : ℕ) := max d ((b+d-1)/d)
private def span := 65536
private def strike (b d : ℕ) :=
  multiples d ((span / d).log2 + 1) <<< (d * first b d - b)

private theorem first_ge (b : ℕ) {d : ℕ} (hd : 0 < d) : b ≤ d * first b d := by
  have h := Nat.mod_lt (b+d-1) hd
  have e := Nat.div_add_mod (b+d-1) d
  have h' := Nat.mul_le_mul_left d (le_max_right d ((b+d-1)/d))
  unfold first
  omega

private theorem first_le {b d v : ℕ} (hd : 0 < d) (hdv : d ≤ v) (hv : b ≤ d*v) :
    first b d ≤ v := by
  apply max_le hdv
  apply (Nat.div_le_iff_le_mul hd).mpr
  rw [Nat.mul_comm v d]
  omega

private theorem strike_spec (b : ℕ) {d i : ℕ} (hd : 0 < d) (hi : i < span) :
    (strike b d).testBit i = true ↔ ∃ v, d ≤ v ∧ b+i = d*v := by
  have hb := first_ge b hd
  rw [strike, Nat.testBit_shiftLeft, Bool.and_eq_true_iff, decide_eq_true_eq, multiples_spec hd]
  constructor
  · rintro ⟨hle,j,_,hj⟩
    refine ⟨first b d+j, (le_max_left ..).trans (Nat.le_add_right ..), ?_⟩
    rw [Nat.mul_add]
    omega
  · rintro ⟨v,hdv,hv⟩
    have hf : first b d ≤ v := first_le hd hdv (by omega)
    have hm := Nat.mul_le_mul_left d hf
    have he : i - (d*first b d-b) = d*(v-first b d) := by rw [Nat.mul_sub]; omega
    have hj : v-first b d ≤ span/d := (Nat.le_div_iff_mul_le hd).mpr (by
      rw [Nat.mul_comm, ← he]
      omega)
    exact ⟨by omega,v-first b d,hj.trans_lt Nat.lt_log2_self,he⟩

/-- Trial divisors for all integers below 8192². The coverage proof checks this list. -/
private def bases : List ℕ := [
  2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61,
  67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 127, 131, 137, 139, 149, 151,
  157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251,
  257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359,
  367, 373, 379, 383, 389, 397, 401, 409, 419, 421, 431, 433, 439, 443, 449, 457, 461, 463,
  467, 479, 487, 491, 499, 503, 509, 521, 523, 541, 547, 557, 563, 569, 571, 577, 587, 593,
  599, 601, 607, 613, 617, 619, 631, 641, 643, 647, 653, 659, 661, 673, 677, 683, 691, 701,
  709, 719, 727, 733, 739, 743, 751, 757, 761, 769, 773, 787, 797, 809, 811, 821, 823, 827,
  829, 839, 853, 857, 859, 863, 877, 881, 883, 887, 907, 911, 919, 929, 937, 941, 947, 953,
  967, 971, 977, 983, 991, 997, 1009, 1013, 1019, 1021, 1031, 1033, 1039, 1049, 1051, 1061, 1063, 1069,
  1087, 1091, 1093, 1097, 1103, 1109, 1117, 1123, 1129, 1151, 1153, 1163, 1171, 1181, 1187, 1193, 1201, 1213,
  1217, 1223, 1229, 1231, 1237, 1249, 1259, 1277, 1279, 1283, 1289, 1291, 1297, 1301, 1303, 1307, 1319, 1321,
  1327, 1361, 1367, 1373, 1381, 1399, 1409, 1423, 1427, 1429, 1433, 1439, 1447, 1451, 1453, 1459, 1471, 1481,
  1483, 1487, 1489, 1493, 1499, 1511, 1523, 1531, 1543, 1549, 1553, 1559, 1567, 1571, 1579, 1583, 1597, 1601,
  1607, 1609, 1613, 1619, 1621, 1627, 1637, 1657, 1663, 1667, 1669, 1693, 1697, 1699, 1709, 1721, 1723, 1733,
  1741, 1747, 1753, 1759, 1777, 1783, 1787, 1789, 1801, 1811, 1823, 1831, 1847, 1861, 1867, 1871, 1873, 1877,
  1879, 1889, 1901, 1907, 1913, 1931, 1933, 1949, 1951, 1973, 1979, 1987, 1993, 1997, 1999, 2003, 2011, 2017,
  2027, 2029, 2039, 2053, 2063, 2069, 2081, 2083, 2087, 2089, 2099, 2111, 2113, 2129, 2131, 2137, 2141, 2143,
  2153, 2161, 2179, 2203, 2207, 2213, 2221, 2237, 2239, 2243, 2251, 2267, 2269, 2273, 2281, 2287, 2293, 2297,
  2309, 2311, 2333, 2339, 2341, 2347, 2351, 2357, 2371, 2377, 2381, 2383, 2389, 2393, 2399, 2411, 2417, 2423,
  2437, 2441, 2447, 2459, 2467, 2473, 2477, 2503, 2521, 2531, 2539, 2543, 2549, 2551, 2557, 2579, 2591, 2593,
  2609, 2617, 2621, 2633, 2647, 2657, 2659, 2663, 2671, 2677, 2683, 2687, 2689, 2693, 2699, 2707, 2711, 2713,
  2719, 2729, 2731, 2741, 2749, 2753, 2767, 2777, 2789, 2791, 2797, 2801, 2803, 2819, 2833, 2837, 2843, 2851,
  2857, 2861, 2879, 2887, 2897, 2903, 2909, 2917, 2927, 2939, 2953, 2957, 2963, 2969, 2971, 2999, 3001, 3011,
  3019, 3023, 3037, 3041, 3049, 3061, 3067, 3079, 3083, 3089, 3109, 3119, 3121, 3137, 3163, 3167, 3169, 3181,
  3187, 3191, 3203, 3209, 3217, 3221, 3229, 3251, 3253, 3257, 3259, 3271, 3299, 3301, 3307, 3313, 3319, 3323,
  3329, 3331, 3343, 3347, 3359, 3361, 3371, 3373, 3389, 3391, 3407, 3413, 3433, 3449, 3457, 3461, 3463, 3467,
  3469, 3491, 3499, 3511, 3517, 3527, 3529, 3533, 3539, 3541, 3547, 3557, 3559, 3571, 3581, 3583, 3593, 3607,
  3613, 3617, 3623, 3631, 3637, 3643, 3659, 3671, 3673, 3677, 3691, 3697, 3701, 3709, 3719, 3727, 3733, 3739,
  3761, 3767, 3769, 3779, 3793, 3797, 3803, 3821, 3823, 3833, 3847, 3851, 3853, 3863, 3877, 3881, 3889, 3907,
  3911, 3917, 3919, 3923, 3929, 3931, 3943, 3947, 3967, 3989, 4001, 4003, 4007, 4013, 4019, 4021, 4027, 4049,
  4051, 4057, 4073, 4079, 4091, 4093, 4099, 4111, 4127, 4129, 4133, 4139, 4153, 4157, 4159, 4177, 4201, 4211,
  4217, 4219, 4229, 4231, 4241, 4243, 4253, 4259, 4261, 4271, 4273, 4283, 4289, 4297, 4327, 4337, 4339, 4349,
  4357, 4363, 4373, 4391, 4397, 4409, 4421, 4423, 4441, 4447, 4451, 4457, 4463, 4481, 4483, 4493, 4507, 4513,
  4517, 4519, 4523, 4547, 4549, 4561, 4567, 4583, 4591, 4597, 4603, 4621, 4637, 4639, 4643, 4649, 4651, 4657,
  4663, 4673, 4679, 4691, 4703, 4721, 4723, 4729, 4733, 4751, 4759, 4783, 4787, 4789, 4793, 4799, 4801, 4813,
  4817, 4831, 4861, 4871, 4877, 4889, 4903, 4909, 4919, 4931, 4933, 4937, 4943, 4951, 4957, 4967, 4969, 4973,
  4987, 4993, 4999, 5003, 5009, 5011, 5021, 5023, 5039, 5051, 5059, 5077, 5081, 5087, 5099, 5101, 5107, 5113,
  5119, 5147, 5153, 5167, 5171, 5179, 5189, 5197, 5209, 5227, 5231, 5233, 5237, 5261, 5273, 5279, 5281, 5297,
  5303, 5309, 5323, 5333, 5347, 5351, 5381, 5387, 5393, 5399, 5407, 5413, 5417, 5419, 5431, 5437, 5441, 5443,
  5449, 5471, 5477, 5479, 5483, 5501, 5503, 5507, 5519, 5521, 5527, 5531, 5557, 5563, 5569, 5573, 5581, 5591,
  5623, 5639, 5641, 5647, 5651, 5653, 5657, 5659, 5669, 5683, 5689, 5693, 5701, 5711, 5717, 5737, 5741, 5743,
  5749, 5779, 5783, 5791, 5801, 5807, 5813, 5821, 5827, 5839, 5843, 5849, 5851, 5857, 5861, 5867, 5869, 5879,
  5881, 5897, 5903, 5923, 5927, 5939, 5953, 5981, 5987, 6007, 6011, 6029, 6037, 6043, 6047, 6053, 6067, 6073,
  6079, 6089, 6091, 6101, 6113, 6121, 6131, 6133, 6143, 6151, 6163, 6173, 6197, 6199, 6203, 6211, 6217, 6221,
  6229, 6247, 6257, 6263, 6269, 6271, 6277, 6287, 6299, 6301, 6311, 6317, 6323, 6329, 6337, 6343, 6353, 6359,
  6361, 6367, 6373, 6379, 6389, 6397, 6421, 6427, 6449, 6451, 6469, 6473, 6481, 6491, 6521, 6529, 6547, 6551,
  6553, 6563, 6569, 6571, 6577, 6581, 6599, 6607, 6619, 6637, 6653, 6659, 6661, 6673, 6679, 6689, 6691, 6701,
  6703, 6709, 6719, 6733, 6737, 6761, 6763, 6779, 6781, 6791, 6793, 6803, 6823, 6827, 6829, 6833, 6841, 6857,
  6863, 6869, 6871, 6883, 6899, 6907, 6911, 6917, 6947, 6949, 6959, 6961, 6967, 6971, 6977, 6983, 6991, 6997,
  7001, 7013, 7019, 7027, 7039, 7043, 7057, 7069, 7079, 7103, 7109, 7121, 7127, 7129, 7151, 7159, 7177, 7187,
  7193, 7207, 7211, 7213, 7219, 7229, 7237, 7243, 7247, 7253, 7283, 7297, 7307, 7309, 7321, 7331, 7333, 7349,
  7351, 7369, 7393, 7411, 7417, 7433, 7451, 7457, 7459, 7477, 7481, 7487, 7489, 7499, 7507, 7517, 7523, 7529,
  7537, 7541, 7547, 7549, 7559, 7561, 7573, 7577, 7583, 7589, 7591, 7603, 7607, 7621, 7639, 7643, 7649, 7669,
  7673, 7681, 7687, 7691, 7699, 7703, 7717, 7723, 7727, 7741, 7753, 7757, 7759, 7789, 7793, 7817, 7823, 7829,
  7841, 7853, 7867, 7873, 7877, 7879, 7883, 7901, 7907, 7919, 7927, 7933, 7937, 7949, 7951, 7963, 7993, 8009,
  8011, 8017, 8039, 8053, 8059, 8069, 8081, 8087, 8089, 8093, 8101, 8111, 8117, 8123, 8147, 8161, 8167, 8171,
  8179, 8191
]
private def unionBits (xs : List ℕ) (f : ℕ → ℕ) : ℕ :=
  xs.foldr (fun x rest ↦ f x ||| rest) 0

private theorem union_spec (xs : List ℕ) (f : ℕ → ℕ) (i : ℕ) :
    (unionBits xs f).testBit i = true ↔ ∃ x ∈ xs, (f x).testBit i = true := by
  induction xs with
  | nil => simp [unionBits]
  | cons x xs ih =>
    change ((f x ||| unionBits xs f).testBit i = true) ↔ _
    simp [ih]


private theorem base_ge {d : ℕ} (hd : d ∈ bases) : 2 ≤ d := by
  have h : bases.all (fun n ↦ decide (2 ≤ n)) = true := by decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp h d hd)

private theorem prime_mem_base {d : ℕ} (hp : d.Prime) (hle : d < 8192) : d ∈ bases := by
  let small := List.range' 2 90
  let names := unionBits bases (fun n ↦ 2^n)
  let strikes := unionBits small (strike 0)
  have cover : ((3 ||| names ||| strikes) &&& (2^8192-1)) = 2^8192-1 := by decide +kernel
  have h := congrArg (fun x : ℕ ↦ x.testBit d) cover
  have top : (2^8192-1).testBit d = true := by
    rw [Nat.testBit_two_pow_sub_one, decide_eq_true_eq]
    exact hle
  have low : (3 : ℕ).testBit d = false := by
    have h := Nat.testBit_two_pow_sub_one 2 d
    simpa only [show 2^2-1 = 3 by decide, show ¬ d < 2 by have := hp.two_le; omega,
      decide_false] using h
  simp only [Nat.testBit_and, Nat.testBit_or, top, low, Bool.false_or, Bool.and_true,
    Bool.or_eq_true] at h
  rcases h with named | hit
  · obtain ⟨a,ha,he⟩ := (union_spec bases _ d).mp named
    have eq : a = d := of_decide_eq_true (Nat.testBit_two_pow ▸ he)
    exact eq ▸ ha
  · obtain ⟨a,ha,he⟩ := (union_spec small _ d).mp hit
    obtain ⟨k,_,hk⟩ := List.mem_range'.mp ha
    have ha2 : 2 ≤ a := by omega
    obtain ⟨v,hv,eq⟩ := (strike_spec 0 (by omega : 0 < a) (by unfold span; omega : d < span)).mp he
    simp only [zero_add] at eq
    have e := hp.eq_one_or_self_of_dvd a ⟨v,eq⟩
    rcases e with h1 | h1
    · omega
    · have t := Nat.eq_of_mul_eq_mul_left (by omega : 0 < a) (show a*v = a*1 by omega)
      omega

private def mask (b : ℕ) : ℕ :=
  let bad := (3 >>> b) ||| unionBits (bases.filter (fun d ↦ d*d < b+span)) (strike b)
  (2^span-1) ^^^ ((2^span-1) &&& bad)

private theorem mask_spec {b i : ℕ} (hi : i < span) (hm : b+i < 8192^2) :
    (mask b).testBit i = true ↔ (b+i).Prime := by
  have top : (2^span-1).testBit i = true := by simpa [Nat.testBit_two_pow_sub_one] using hi
  have low : (3 >>> b).testBit i = decide (b+i < 2) := by
    rw [Nat.testBit_shiftRight]
    exact Nat.testBit_two_pow_sub_one 2 (b+i)
  simp only [mask, Nat.testBit_xor, top, Nat.testBit_and, Bool.true_and, Bool.true_xor,
    Bool.not_eq_true', Nat.testBit_or, Bool.or_eq_false_iff, low, decide_eq_false_iff_not]
  constructor
  · rintro ⟨hs,hclean⟩
    by_contra hnp
    let d := (b+i).minFac
    have hp : d.Prime := Nat.minFac_prime (by omega)
    have hsq : d^2 ≤ b+i := Nat.minFac_sq_le_self (by omega) hnp
    have hd : d < 8192 := by
      by_contra! he
      have h := Nat.mul_self_le_mul_self he
      rw [pow_two] at hsq hm
      omega
    have mem := prime_mem_base hp hd
    obtain ⟨v,hv⟩ := Nat.minFac_dvd (b+i)
    have dv : d ≤ v := Nat.le_of_mul_le_mul_left (by rwa [← hv, ← pow_two]) hp.pos
    have small : d*d < b+span := by rw [← pow_two]; omega
    have hit := (union_spec (bases.filter (fun t ↦ t*t < b+span)) (strike b) i).mpr
      ⟨d,List.mem_filter.mpr ⟨mem,decide_eq_true small⟩,(strike_spec b hp.pos hi).mpr ⟨v,dv,hv⟩⟩
    simp [hclean] at hit
  · intro hp
    refine ⟨by have := hp.two_le; omega, ?_⟩
    by_contra! hit
    obtain ⟨d,hd,hbit⟩ := (union_spec _ _ i).mp (by simpa using hit)
    have htwo := base_ge (List.mem_filter.mp hd).1
    have hpos : 0 < d := by omega
    obtain ⟨v,hdv,hv⟩ := (strike_spec b hpos hi).mp hbit
    have h := hp.eq_one_or_self_of_dvd d ⟨v,hv⟩
    rcases h with h|h
    · omega
    · have e := Nat.eq_of_mul_eq_mul_left hpos (show d*v = d*1 by omega)
      omega

private def binLevel (j : ℕ) := j / 512 - 1
private def edge (j : ℕ) :=
  if j < 512 then j else (512 + j % 512) * 2 ^ binLevel j

private def smallMom (h x : ℕ) : ℕ × ℕ :=
  if h < 3 then (bitSum x (2^h) (fun _ ↦ 1), bitSum x (2^h) id)
  else moments (h-3) x

private theorem smallMom_spec (h x : ℕ) :
    smallMom h x = (bitSum x (2^h) (fun _ ↦ 1), bitSum x (2^h) id) := by
  unfold smallMom
  split
  · rfl
  · rw [moments_spec]
    have w : width (h-3) = 2^h := by
      rw [width, show (8 : ℕ) = 2^3 by decide, ← pow_add]
      congr 1
      omega
    rw [w]

private def fastSmall (h x : ℕ) : ℕ × ℕ :=
  if 8 ≤ h ∧ h ≤ 16 then fastPair x (2^(h-5)) else smallMom h x

private theorem fastSmall_spec (h x : ℕ) :
    fastSmall h x = (bitSum x (2^h) (fun _ ↦ 1), bitSum x (2^h) id) := by
  unfold fastSmall
  split
  · rename_i hh
    have bound : 2^(h-5) ≤ 2048 :=
      Nat.pow_le_pow_right (by decide : 0 < 2) (show h-5 ≤ 11 by omega)
    have width_eq : 32 * 2^(h-5) = 2^h := by
      rw [show (32 : ℕ) = 2^5 by decide, ← pow_add]
      congr 1
      omega
    rw [fastPair_spec x _ bound, width_eq]
  · exact smallMom_spec h x

private def blockMom (j : ℕ) : ℕ × ℕ :=
  let a := edge j
  let o := a % span
  fastSmall (binLevel j) (mask (a-o) >>> o)

private def pc (n : ℕ) := ∑ k ∈ range n, if k.Prime then 1 else 0
private def ps (n : ℕ) := ∑ k ∈ range n, if k.Prime then k else 0

private theorem block_eq (j : ℕ)
    (hw : edge (j+1) = edge j + 2^(binLevel j))
    (hfit : edge j % span + 2^(binLevel j) ≤ span)
    (hend : edge (j+1) ≤ 8192^2) :
    pc (edge (j+1)) = pc (edge j) + (blockMom j).1 ∧
    ps (edge (j+1)) = ps (edge j) + edge j * (blockMom j).1 + (blockMom j).2 := by
  let a := edge j
  let o := a % span
  let x := mask (a-o) >>> o
  let w := 2^(binLevel j)
  have ho : o ≤ a := Nat.mod_le .. 
  have bit {i : ℕ} (hi : i < w) : x.testBit i = true ↔ (a+i).Prime := by
    have h : (a-o)+(o+i) = a+i := by omega
    have hfit' : o+w ≤ span := hfit
    have hend' : a+w ≤ 8192^2 := hw ▸ hend
    change (mask (a-o) >>> o).testBit i = true ↔ _
    rw [Nat.testBit_shiftRight, mask_spec (by omega) (by omega), h]
  have val (f : ℕ → ℕ) :
      (∑ i ∈ range w, if (a+i).Prime then f i else 0) = bitSum x w f := by
    apply sum_congr rfl
    intro i hi
    simp only [bit (mem_range.mp hi)]
  rw [hw]
  have m : blockMom j = (bitSum x w (fun _ ↦ 1),bitSum x w id) := fastSmall_spec .. 
  rw [m]
  constructor
  · exact (sum_range_add _ a w).trans (congrArg (pc a + ·) (val (fun _ ↦ 1)))
  · change (∑ k ∈ range (a+w), if k.Prime then k else 0) = _
    rw [sum_range_add, val (fun i ↦ a+i), bitSum_offset]
    exact (Nat.add_assoc ..).symm

/-- Each 72-bit entry contains the prime count above a 48-bit prime sum. A word stores
64 entries, least significant first. Every entry used in the proof is kernel-checked
by index zero and the successive interval certificates. -/
/-- The linear count predictor and the integrated quadratic moment predictor use exact
division by powers of two. Each lane contains biased residuals checked by the sieve below. -/
private def decodePage (base stride c₀ s₀ dc moment cb sb m cw width cm sm bits j : ℕ) : ℕ × ℕ :=
  let lane := bits >>> (j * width)
  let linear := (dc * j) >>> m
  let count := linear + (lane &&& cm) - cb
  let distance := stride * j
  let sum := s₀ + (base + distance) * count + ((moment * j * j) >>> (m+m)) +
    ((lane >>> cw) &&& sm) - (distance * linear + sb)
  (c₀ + count, sum)

private def page0 : ℕ → ℕ × ℕ :=
  decodePage 0 1 0 0 18 501 0 69 6 2 9 3 127 0x2ca65b02532271a82d32a840a3d38aa43452428086c6a4c888a27d050e8ca8d15148f4a2271c9324a352395c6f492b8f69b5b3494cbe6b2dd9ce27ab69dcfe793fa131586c522914
private def page1 : ℕ → ℕ × ℕ :=
  decodePage 64 1 18 501 13 387 0 63 6 2 9 3 127 0x1818120bc008c4c28d5e8488472513387466492f9ca5e42aa59aed3aa5568d0761f538b4663810a9d5cb45c89958b15b2ed58b15aae57a325b2e578bf5caed7c3f200f57e3f1f8fc
private def page2 : ℕ → ℕ × ℕ :=
  decodePage 128 1 31 1720 12 382 0 52 6 1 7 1 63 0x469848bc04baf8b7449d6512c6a3ac6254c8859c3a9893b7894af6a731e95cd0f64d5bd9a24ca96b168a35efe5d56f064cda30e5d1a3468
private def page3 : ℕ → ℕ × ℕ :=
  decodePage 192 1 43 3638 11 331 1 57 6 2 8 3 63 0x16426e9ac1022a527aa2ca1f476f96badd466686a6c6e55e7e9ab5cde46d8199acbc59697d8d9dad62728696a5b17a8a96a6b2be9fabbbc7d6deced6dee2e5e5
private def page4 : ℕ → ℕ × ℕ :=
  decodePage 256 1 54 6081 12 370 1 56 6 2 8 3 63 0x164675a1cd123d658cb001254c6c8ca80d2d51718d062a4a6a8a1632526e8aa64763839fba678296aec28292a6b6c6d6aabac5cdd9b6c2ced5d9cad2dadee1e1
private def page5 : ℕ → ℕ × ℕ :=
  decodePage 320 1 66 9523 10 378 2 51 6 2 9 3 127 0x10c8bc8a5ab74444a3926982e51d1890caa66ba612764b2d9a4f286a3954c66f3ea23255f349d2f9844517ac96cb95e2fd5d329aadd72ba5e2c666b45aad96cb098cca673399cce
private def page6 : ℕ → ℕ × ℕ :=
  decodePage 384 1 76 13101 10 342 1 52 6 2 8 3 63 0x2325e8ab5dd1e4a7195b9dd325a7d9dbcd8f05d7995b1cde96a859db4c8dcec8195a9bdd1e18d9dadbdcdd99aaab9c5d1d9e0b5bdc5cdd1d5c2c9cdd1d1d1d1
private def page7 : ℕ → ℕ × ℕ :=
  decodePage 448 1 86 17283 11 337 0 58 6 2 8 3 63 0x19457098c00129517ca0c0153c5c7c9cbc21456584a0bc39547088a0b845617990a4455d75899db16a8296aec1d19eaec1cddce4c1c9d4d8dce4d1d9e1e5e8e8
private def page8 : ℕ → ℕ × ℕ :=
  decodePage 512 1 97 22548 8 296 1 53 6 2 9 3 127 0x10a8a4764eaf5c0fc1e974fa995c341d1002e9e520a85e341c8f838a153ab162351c8f042a5550b460331a8e046a7552b55eb25aadd552d984ce6cb75c8e464b35a2d16ab55aad5
private def page9 : ℕ → ℕ × ℕ :=
  decodePage 576 1 105 26940 10 284 0 55 6 2 8 3 63 0x52d55799dc1022a517195b50a2e527696bada4b6e8eadc9e1628199b1c5ddf18da1b5c9ddf19db1c0ccd8e4a1b1bcc8d0d8e0b9c0c8ccd0d4c1c9cdd5d9dcdc
private def page10 : ℕ → ℕ × ℕ :=
  decodePage 640 1 115 32984 11 289 0 67 6 2 9 3 127 0x1a97508a4640044a4936a45620614924d28954838645238a35522621188fa95568f8b26d42a647452352092cae339fd2caa5eb352ca65d329b2e161339bcea7abf5e4fa82c26190c
private def page11 : ℕ → ℕ × ℕ :=
  decodePage 704 1 126 40313 9 303 1 53 6 2 9 3 127 0x10a8a47a51329da322b1e93ab96cbe4a47248ab592e17e9b914a660b65db0546a856ac96cbb5f89d56ae592d9723c14ab15eb25a2dd722c572c164b35aad961329a2d16ab55aad5
private def page12 : ℕ → ℕ × ℕ :=
  decodePage 768 1 135 46952 10 366 2 51 6 3 9 7 63 0x198d851ab4ee4748a6cc86d1a020a0583019cdc7628a60be65158c01c542d17cc86937151329e31198d4554ca7542a554a653aa051a9550aa50b91cee9763b9d52d77bc5e4f359a
private def page13 : ℕ → ℕ × ℕ :=
  decodePage 832 1 145 54998 9 311 1 53 6 2 9 3 127 0x10b8ac7e53339ec3b332295cd27ac54da8d54b15c0f8861f52aad62b75eb09492b98cde7ac1632ba66b75d8f88043180c868361c0e4742e582c966b55b2e164b35a2d16ab55aad5
private def page14 : ℕ → ℕ × ℕ :=
  decodePage 896 1 154 62797 8 276 1 54 6 2 9 3 127 0x10989c724b2e9baf91f178fc9e5eb65eb0d372294abd6abb6011444a7562c56cbb5f9084eab57acd6cba5eb055ab059ad970bb5eafd64b45b2e1723a1d0e866b45aad56cb65b2d9
private def page15 : ℕ → ℕ × ℕ :=
  decodePage 960 1 162 70241 10 348 1 52 6 2 8 3 63 0x2325d89b0d411395d85a8c81d3d607c98b4cc39557591adc54a657d95adc5d975899db1c5d5829aadb9c9d99aaab9c5cdd9e1bac5cdd5d9dcc5c9cdd1d1d1d1
private def page16 : ℕ → ℕ × ℕ :=
  decodePage 1024 2 172 80189 18 1064 0 118 6 2 9 3 127 0x30392c80142c2712466552846a28f65904f6b5199a542d52fa4d8a5743addc57f54739dc9259340fd9edf77336bb6c67d7ad6f52e39de2dfb4bc0ec68773d5d8f17b3e4e8753b1d8
private def page17 : ℕ → ℕ × ℕ :=
  decodePage 1152 2 190 99685 17 1079 1 121 6 2 10 3 255 0x1c4f05a001204f95d42a2a922664663694e6f8aa4597e1fcef55dbe35d3b669ed4596a6e601509897251555591725325c9a97655a639bd7957e695c95c9956c5cd639aa705d56b9c2745d9729d6789e5
private def page18 : ℕ → ℕ × ℕ :=
  decodePage 1280 2 207 120348 15 719 0 168 6 3 11 7 255 0x412b25c0c412727c550b51124528fd2b20663a8c923a5c42689d1da4d2148711713e20284911a33400c4591b3468ac6e16c3f8a10bea0d538c7122ac4666e6d7635c7890b245c1c8e72ea794a29b542a98d09a434e6a0540
private def page19 : ℕ → ℕ × ℕ :=
  decodePage 1408 2 222 140267 20 1178 1 115 6 3 10 7 127 0x34a02c847a66aba0e9529880b48e3300d1384f1347224c6d4c9132b5f25bca98b94b015ca22b2b7286abad4a23b0f5b96eebdce93c4b7aacb12dcbd2ccb82f4b52e6bd1d8789e8351da781d8b7ae4b99
private def page20 : ℕ → ℕ × ℕ :=
  decodePage 1536 2 242 169605 19 1171 0 119 6 2 10 3 255 0x1d104640342f14400489445951b8f65f86e3b96e1ccf75c9e640d76785065c9d5429696f20c545a07a1385f1bc7f1696b5ed5b5a97716d685d5801a5731ec695c97a1b1735e47d1d0771e8751d8771dc
private def page21 : ℕ → ℕ × ℕ :=
  decodePage 1664 2 261 199960 17 1159 1 107 6 2 9 3 127 0x23366c00142402f02c52453105566cf75a9e84dd4ecdd9ee75630db2ee1bb31c0f220b51ccbba6b70d24268b7dd8cc6c38ddcd5b03a0a2d82f18ca2d76eb85b15db159ecbe9b5bad
private def page22 : ℕ → ℕ × ℕ :=
  decodePage 1792 2 278 229407 15 1071 2 92 6 2 10 3 255 0xc8b45d960ecbf4e9b21bce2549be24d075ddde9093366dff979626ea0994161691e08613c5d1a876208545856c1d84d561625b14b95a5f59d4c9565c5856654e5997a62556599725f9625a96e5c972
private def page23 : ℕ → ℕ × ℕ :=
  decodePage 1920 2 293 257358 16 1098 2 91 6 3 11 7 255 0x646d19b431366ad59bb328890d99412376a8dc5c62476c4df14a2556dce154da614e861ccb8602e26004685c2d45dc410572c41b03a8502b458cb614f4b298935a544b6580b29534b2979312586ba97caf9594b496d2da
private def page24 : ℕ → ℕ × ℕ :=
  decodePage 2048 4 309 289176 33 4219 2 237 6 3 11 7 255 0x74600e090738a432a4111a9524c6409429245ea551b2940686389aa8e274a389ea8c2786149ea8648ae39a931b8c30cabc44db1d19ed2d8296ee4e60a9e790eb26abba7b8f1e733d69e4f8dfa9e45e2ba178ae95dcbb176a
private def page25 : ℕ → ℕ × ℕ :=
  decodePage 2304 4 342 360979 33 4095 1 271 6 3 12 7 511 0x4890b24880b14500803f80483a002035800133902234104a3620ab3c314c45b1fb4d328353b30b5a33ac62b44b69a4c331c5643e460349c68b54472c60c7cb6bb84373a87977288179a8a27f28da83a8e98598c883888081986183a882879879
private def page26 : ℕ → ℕ × ℕ :=
  decodePage 2560 4 375 441106 34 4706 4 206 6 3 12 7 511 0x3250064ae1a56042fd71b4048045248fc6459fc75db0d89d6459b5775ac58a6bd49adcb5ab5d8cb8ce0bc1ce7bc9becacd2aeacc1af2c91adac51a98bc8a21b389b1ab9961a4191280a8c97c28617727fa7437ba70a7426cb6e268369366c674
private def page27 : ℕ → ℕ × ℕ :=
  decodePage 2816 4 409 532852 30 3800 1 208 6 2 10 3 255 0x4aafd3c6b52fa7d25a451b6010f9d6099a10096db3541a2101914e2898e389cf6868ee804dd756c570aa96ca966da8a71a8a75a8a77a8179a7e7ca7ebd682bdaa3c4acec8ae6cbb02cd715cb722cfb41
private def page28 : ℕ → ℕ × ℕ :=
  decodePage 3072 4 439 621132 29 3939 2 180 6 2 10 3 255 0x33eb22ba7921a39145e800595c8566bc957b694fb2d52aa525987998eb728bb5688b3581b0d7baddef6bae4691d3259c3639b41f09d2f48e6b988a9984a8286e8688a72ae66aa8a77abe9fb2ec3b4ad2
private def page29 : ℕ → ℕ × ℕ :=
  decodePage 3328 4 468 714159 34 4546 3 228 6 3 11 7 255 0x71400e258e3a06752e929bce6d8f893faed3187bc471333244e0c993f52e51d4d14d53e969d5b6d76c9d4da07226a5b89aa6e4789c521b776a3211b148e6df26a4156d9231fed1d97b692a6e14b899731eeb4d39b937ef23
private def page30 : ℕ → ℕ × ℕ :=
  decodePage 3584 4 502 831857 30 3786 1 191 6 2 10 3 255 0x39abd2da862363d15a0a10dea0c9c10399600d7ebb972b1549a25269a9279ad3b9a94b9895397b5e98b569ab4999b2d96b1e9ab19976f595ae194aded8aeed76fad5702d3705ce2f9c52e9c06f1bf6fd
private def page31 : ℕ → ℕ × ℕ :=
  decodePage 3840 4 532 943163 32 4048 2 138 6 3 11 7 255 0xb5084153ea034ec40137a016e0815b69034ce815b430e8dec61b8a1a4dc8653280f2ae424a690348e815a4b0d69ac5e2c42aacf0ee39c4eb04d7645365512995411614fc991c026b7069c140a7470adf5c538871ca29452
private def page32 : ℕ → ℕ × ℕ :=
  decodePage 4096 8 564 1070091 59 15077 1 394 6 3 12 7 511 0xb199d188173162251941231121a1630db001bc0aa19a18a87916ca60152142832927a1a90f99d19098397a272a6ca65a5f25995224ba48b4a4b3bb53b63b8bb83b7ab52b31afaaa1a509d0960c00ba9b89b7abb3bc1bc2beac09bd9bf2c12c51
private def page33 : ℕ → ℕ × ℕ :=
  decodePage 4608 8 623 1326832 62 16608 4 252 6 3 12 7 511 0x7fb7fb7d27ab77a72a6fb6f36eb6fc71476578c7bb7ab77272a6f36ca65a5f25825094483892d92311790f106a0027816d965261360c60c63c64467466b61a59254b53c53452c5555945a358c5bd5ed63d6a670d7767dd81c82c7eb7cc7c47e4
private def page34 : ℕ → ℕ × ℕ :=
  decodePage 5120 8 685 1629136 54 14210 4 290 6 4 14 15 1023 0x38d4a651c1844708600086a9d84656992f6429cef89c5e4f68a1a05676d5b66659acf4a792755951631481930a3b68aa229a8a3117d86bb09f86492878df22720da33924a233804ddd26ecda0385c5ef27309ae366918935b09b3266898335bcd5d353cd71256094624cc925347d1224
private def page35 : ℕ → ℕ × ℕ :=
  decodePage 5632 8 739 1919826 62 15092 1 781 6 3 13 7 1023 0xb88d6e28b13008dcc225ec0e296782e814f29614181ba0b504911d48aa43c414a05500cc00800c01281b419c1250cb091c5fcbb663b33f9b1adec70db88dc16e13709b86dc24e0b705b809c16e54772be5601706c88ac75651b35da125332b1b675bae5fcf095869
private def page36 : ℕ → ℕ × ℕ :=
  decodePage 6144 8 801 2284102 56 13648 2 499 6 3 13 7 1023 0x67929cd0365f420208d40eacbc586a5d0f765d320187c8006a524391a8ca383e516e87b420aa0c482a0b0e7a69631316b8aced676a7b51da9ed576a734559cd2bc92e47d2309114851c0f1fd93ab9854926335102851c1ae0751e18acc261ff2faa7c13da9ef6f9a
private def page37 : ℕ → ℕ × ℕ :=
  decodePage 6656 8 857 2641814 59 14199 0 568 6 3 13 7 1023 0x7e4b7657e2a524751d64ba4462179070c1b8004601acad4c89d4492227104879c3a21b50ca85db2a9b8a5a22bf8574a88934694b4652148fe67cb3de1e6db42d326813369902bf95d92e69744b7a5acace9692e3971d39e9d44efb7b1bf8e06508986544662d51c0
private def page38 : ℕ → ℕ × ℕ :=
  decodePage 7168 8 916 3048717 57 15131 5 278 6 4 14 15 1023 0x3cd4cb52a989061d185660f9c2b70761be66a5d9165d555554e951953e10d238449df26ac97a252891c23a04af11f096e04c40f8131c49721b8845207cc0032f0c9f422d07851b5860515984e51154ce52fd0b0428949a525989b72a20b8843190e644191664595105445511544d5165
private def page39 : ℕ → ℕ × ℕ :=
  decodePage 7680 8 973 3472424 55 13817 1 562 6 3 13 7 1023 0x780b2654627b82a08c041c4d0a59124e8e945721d086017609803b815606e219900124c4f205d92348c083d61244a1a230f7670b325960c986b2a525268d2568693c49b296d2ab1509264920287a421af096e4b5b5c22ff58a6ca4765bcb1f06fd3826430e277191
private def page40 : ℕ → ℕ × ℕ :=
  decodePage 8192 16 1028 3908641 114 58902 3 801 6 3 14 7 2047 0x4b0cc5b184c0035de90f22bec533005569c472ccd42171c4a5d112a338709d36f6d7dd51551768b51f5c6e8d7eb52963a482f1db369d27528e65f916de57d18721d9866a16014a85ada5e6543844657ba578d44c4bb1142598d563518d3735e1175d5df57cc5ef19a366d198b646990b
private def page41 : ℕ → ℕ × ℕ :=
  decodePage 9216 16 1142 4901431 112 55678 1 1032 6 3 14 7 2047 0x5cecec31bf1db3576cde31749a534ac8ac20be55293624673000d23c33b47f60e395244214c36209987450b4ffc2fd1a24574d1a337b1a12574923b3c119d35b0d3ec43a99c95aa94444c39c0c6ab19ad64b60f47f8df35792e3018525fb179aa20282c5fa97b8a0a87ee5f927f6a041
private def page42 : ℕ → ℕ × ℕ :=
  decodePage 10240 16 1254 5989301 108 54092 2 1309 6 3 14 7 2047 0x76452111d6db6346508536d2918321f1a52454c8536360f491a4969b3bac75b0010f331fec18d40b09e30f910c228483bb4030ae418311d436f49a4167100c311490c4910eb32db131a3dccca44f111ec415573457154d64ef19045f1176e7055c8e765e2368bd63e6999276da0f28ea
private def page43 : ℕ → ℕ × ℕ :=
  decodePage 11264 16 1362 7149313 107 56537 6 834 6 3 14 7 2047 0x45b88be001552431743d561d910e2579cee5758e2c80758ad477a2e46f9956e9859ff566f68a486edb049f4e1146b7275d85adb1b9509e885eea10b6dad6237a6992a4f0db1b5b7131468756844c159765ab94b76a7d8bd5a39a8562756c6679587d5cf999663398af68f99d667bda16
private def page44 : ℕ → ℕ × ℕ :=
  decodePage 12288 16 1469 8411098 111 55939 2 866 6 3 14 7 2047 0x47688db03117033c3076b00155a53ab07a401f140b357067b00f52ed3654815679544c3c709c463ad3943a4c90a576508330b0855548d11c35318ec567129c4055ae5619164e5339e5c7135ab464360b37b71d8c8e2e1cb8049e328705fd97905cda7c21d616f21aa26e45ad16a6db12
private def page45 : ℕ → ℕ × ℕ :=
  decodePage 13312 16 1580 9831005 101 49863 1 1207 6 4 15 15 2047 0x5ae03e097f0936267c66608002202410a8a0d08eaafe332a814d91eb11f55d8a7315c7aa7d62facc6d5173bce65ff0901deab30268d46e3d26ea41946d0d2a1602ad3759249699287a4773a861208296848f17f832446038c901832326461f93f738e670fce508c641956520062d0c8318e25278e5594b71
private def page46 : ℕ → ℕ × ℕ :=
  decodePage 14336 16 1681 11225380 113 58357 3 939 6 3 14 7 2047 0x592cfd3254c2c367092912bc43f161e11822b4446a5fe91e92e845ba00091602d0457a01ed0e231708b516595a448b0ed531b9b1560b15854cf90ed7535b4665557348589e426c0983381ede537111a3a81a9e9373b1c346bcdf2974c9bd36bf1e9c7951e04766df097785d1a73b1d5b
private def page47 : ℕ → ℕ × ℕ :=
  decodePage 15360 16 1794 12903705 106 52776 1 1084 6 3 14 7 2047 0x56649496f40fa1106964a304c23c50ecac3044d2532348004437492d07d922c2b1039343c49220830feb26103c442f0b9d1c7938c3a51952506cfad6bb979d5115dc468ad6bc7b05a6a5cf1f2c724da0b7e25c516625e3a6ec598a74a5b6a696ddc2750dd037de9f0a7cee0f385ca1e1
private def page48 : ℕ → ℕ × ℕ :=
  decodePage 16384 32 1900 14584641 210 220024 6 1282 6 3 15 7 4095 0xe5dfd727890f3dced07a3f2223d6b3d1d8d19ab4c4882951f18fdc0d29ab2adedc35455ca386cf8e02e4d0c640cfdba5c1d6847e1d29f29e1dc8389f32eaa8a039997f4719b2649392b7ed913edabf3ba37f2709e9a31b6aa6f42abf162daebd6298a71d646ae4c4f3aa2994ca29ed500ca5194a22816
private def page49 : ℕ → ℕ × ℕ :=
  decodePage 18432 32 2110 18245305 202 214476 10 1473 6 4 17 15 8191 0x6093b090f46a9943cba8fe49e746e7a46c5ab3699312e2174994aaea584d0d6067362bd8d60b8cbcf5665b37099d54af6d58061af7d99af2dec976fbbe95e0f0f10f46bc9b5cc9a6c0d1926881340c9380699514ab12448519a68b0230121764cb4c857742b0a14754a06c38991e94100e484f2439822040e6ec8038467d272694eb0b13a5c1a
private def page50 : ℕ → ℕ × ℕ :=
  decodePage 20480 32 2312 22183045 205 210805 4 1547 6 4 16 15 4095 0x61f863e455cf7059724c74679675682d63419566a77f89638b1d7687680259574aa75c0257ea79766ad16c195d53598d5ab35bea6d1a6e575b054bd64c9d3d0e0d762a6f4afd0b692bdb0c3929a14a454ae33b4c2b82195829b52a184a361a4318791883085a08301839272e373216fc06bb169925f335f346164613460b4
private def page51 : ℕ → ℕ × ℕ :=
  decodePage 22528 32 2517 26592250 208 209774 3 1824 6 4 15 15 2047 0x1c88a75223a5ee5084a7bd5c3a52850010856a1bce4a93e95092b143fce66ecf40973227be67a6d4b532d2f7c3746b2e8ecc1ea3463e9074e70157c03d6098457d13a33208a82d98933f753a4ab01de934af663ef07a29645fe592273c92ac25b84984d5112e836626bf2fa117671ef74d689b1d380a7203
private def page52 : ℕ → ℕ × ℕ :=
  decodePage 24576 32 2725 31487848 193 200057 4 1866 6 4 16 15 4095 0x70cd719c829b83879489956c862d76f777c0787c892a69bf6a545ac35b3f5b8f4c096c995d055d716dc74df53e2d4e5f4ea43ee54f0e3f3e4f703f8d2f911f5e0f230ef12f115f182f021eee3ee12eb62e681e4a2dfe0dca2d8a0d340cc30c5c0c070bb92b6b0b071a960a3019c9096718fd188f184527ff17a1276b274a4
private def page53 : ℕ → ℕ × ℕ :=
  decodePage 26624 32 2918 36431073 206 212934 8 3519 6 4 16 15 4095 0x7a469445a9d3bc0154f16512760385e2935035844765598367b3159629c63e06534869b6229737084ad75e381de62f574037534866372c1637943d43435248a3106418e622d72ca500080b3715e61ed629070899182b27da34991e1c2dec40ae557e682d5d8d6e9d7f3d8f5c8b9e9bcda8ccb43cbf1dc26ed0add84ada09dbf8
private def page54 : ℕ → ℕ × ℕ :=
  decodePage 28672 32 3124 42128551 190 194346 3 1967 6 3 14 7 2047 0xea876b1c842e7ab1929d29d0a3c9836de937371c146d6da75654d89c5dcd60c51c90a0324493a198844b0d4c29d08ec0eb001006502561758b96415953a6a49cd683eaa5adbfc13b18cca7736dcf534edd97770cdc0f5e9d22f4a3d573453d373645dcd38ace693ad4eeb3c64f4f3d7b
private def page55 : ℕ → ℕ × ℕ :=
  decodePage 30720 32 3314 47770577 198 203626 5 1763 6 4 16 15 4095 0x813e725d83a894fa862a8725781578f669ce740e74e9759c3619265b16ab26ed273c3768279527cb22af22a7129e028c0270129e32ec33333390540b648f611a51986222528d6313739b7411646754ac5529835da426a50ea5c39698972c778877d757f037e747fb46b056b946de57086725675b677b4759372646f936e35
private def page56 : ℕ → ℕ × ℕ :=
  decodePage 32768 64 3512 54056763 396 799682 3 10000 6 4 18 15 16383 0x64115a9626fa45cef277900ff8141bc118324a8c538a11cfcc8b63288d0b68131208d27207f882d12110d8692722f540008087584278182987e6703f24338713d1c7459271e8c2e91c3ec9c8b30ea8e90a43da0c4c93a3a90b5948f1939f73ea19197a4f3ad679b645edb95b67aa9c27c7a725fe9784099f8a78371a18748a4a23b778e4624cb7967d660549a7d67103
private def page57 : ℕ → ℕ × ℕ :=
  decodePage 36864 64 3908 67832573 380 771424 4 4661 6 4 17 15 8191 0x83c23aacd8ba4a19341e31b4d0aeaa3d04123284cdc1b540c1a04ec80ae40012bd885e3cacc994d8c9a7747db22521092e83e942b42069d04f07c6739f299990b8acd554648a2f29565e89fa243a81b544becc55662ab4144d0944a40431d530f4e0830c88374663a49e14736b90a671cb5d59b04addc770eab8e99d54cf1c77fbc4381e39ef2354
private def page58 : ℕ → ℕ × ℕ :=
  decodePage 40960 64 4288 82612317 390 781756 2 9593 6 4 18 15 16383 0x562195b65570915d75575915df456e89593453f8147a31d1d480b922f1c94e6274d4a15527f48963224bd09bb327c540006029540f3606e1c2a760f3e8566a1d52c981d305fced9e275bcc94f3e439272f542ed6f6b651f1bdde78c25fc686f7e5d5ba7b1d9fc88848a226b88cd963a448fbd246d494bda33938dace39238fb5245749411a5e2497e0a5a829654a5792
private def page59 : ℕ → ℕ × ℕ :=
  decodePage 45056 64 4678 99368473 373 773971 6 1871 6 4 17 15 8191 0x2eab11894518a12580003b43115b4893043c1a978d07e24ee326581aadcd202876952fc2c19d9ec6ae1b668cb2fbdd55e935538ce9bf041bc46c11251a0c2081d0a6ca5054882324de18ae3f56a2ab15d16a88a1747421b45896ba4a17347e99f6d163849c3243591de0cd5ac654543e21f4d4e82a6d95338b18d60f36c79c539da9ca1ce8ea74f6
private def page60 : ℕ → ℕ × ℕ :=
  decodePage 49152 64 5051 116948332 381 776579 4 5145 6 4 17 15 8191 0x977246bd203a4e9d368b12dfc93d048a8439f917d0c9ba6351211d286f54308c14a709030359c1ad00ff709b42f79d716cb6265a9bacad95c6ca6b44a28a0080d9865b7223208cd104be81b63090a01fcc04280007038404b64e0ec7a494444a52a140f2b00a622cb3f5dac2cdfd674043cb1df0ecff6683034451e354f244594834bd5e73314194
private def page61 : ℕ → ℕ × ℕ :=
  decodePage 53248 64 5432 136451823 382 800966 11 76 6 4 16 15 4095 0x24cc429b5dfb73e986799c7aacc7b588bd66c236c406c696cc06c683bad3ae84ab85a885a6e6a315a156a268a0769c138b4480736ca052123e032e8425969ad491b685a57dc676656f8667a661e761c963c967ba6d0a6d7866775e744d4539c4299723981dd81d5b1eab20591aa91629147a151a0b1701b9000b008a021c04cb
private def page62 : ℕ → ℕ × ℕ :=
  decodePage 57344 64 5814 157593525 365 729787 2 5984 6 4 17 15 8191 0x86b9a954c83c8d64641330d1659ff08d2a21f3800292cb051f80642a2b9c90ee0d994acc98724649609bb476c97ce465d2abfa46769e939fabae7fb67862ea7661391a397e13d772a90512fa88b73d840e73c910f1a5b2cd75a434d5e06a6ab4fe6277f17415b2d2d89e7252b8575bd39e52cf14498465c08a6478b04c17351bac8db84ade697602
private def page63 : ℕ → ℕ × ℕ :=
  decodePage 61440 64 6179 179253872 363 731495 3 7230 6 4 17 15 8191 0xaebabffd540eb36556e0ba1fda25a4b3e22b0a35dccf7062674524a966d81c2682b51f4b00020fed24b090eada6c68e836516b6806ae57d505d239d84d53a6668bad1bb678534ed4a05a0cbb28539b8e157bcaffd46e7a2f351eccaddc5653bc0595d8aadad4834abf6e1f18f2d4997854c0e2b10f55c5a96bdc4def7758f6ad743ed8df7debc3e3
private def page64 : ℕ → ℕ × ℕ :=
  decodePage 65536 128 6542 202288087 739 3024303 9 15155 6 5 19 31 16383 0xaf44edfa9eb57338b69b691b101371ad4cae0bd169342129d9a75b4cc8e359918aa6cb467248a4299b472ab4236aa26a544eee48e5931b3e858a288ba695f382a87c3671826d3092f700fe84000183e9980a4510128074924d8a449e51712a1d2946e3b0b668148f14ffa69d4c5bbc736b3189a1d0443264c648e4ba18553282a4d95507eb9d1174da2ea9f85e5f0c701fafc439187f6669
private def page65 : ℕ → ℕ × ℕ :=
  decodePage 73728 128 7281 253743494 728 2996690 6 5255 6 4 18 15 16383 0xae21139600018d7286d258be8866d5e569354ed1f851376097a1487a111c416b5563f234f885c1913154945526c804c2c04b449a7b3375915545268cd12c765be0fdc85fce2057a658620a065bf8dbb427ce0154f36460dcc7252bd18c0646b9159566641d477861b99d0c8662ddcb9362bddb0657208d92e57091ddd056b41dbd54671959e25646c965a355b0d4876
private def page66 : ℕ → ℕ × ℕ :=
  decodePage 81920 128 8009 310414168 718 2955214 12 14171 6 5 19 31 16383 0x7fbd3332a2c243e4fe766a0aeee922342cce25a508487c8d23a026f8056ec60001849d495fad49edacb1b89de69f2694ca8eb6f205ac4128a832ece8412d4af5901ad36adc90ca94b742d147272966d5311f962a32a2a858723b91aa628c6b5b9987a0b929f6adb0e66158967b54a15acd6b62b58db3b982a7b79517a71d09c2df258440d1983e94d646dab8dc310c4c65a1cbf61e8eeb6c
private def page67 : ℕ → ℕ × ℕ :=
  decodePage 90112 128 8727 372187942 712 2880566 6 9129 6 5 20 31 32767 0x7f080c04d11c2c1664b1b6ce22eec28e8d2e9cd0000f09cb313ff11ef10274cf31f923c0714707021e912f0d43bc92479b2527315d1d2663af6f86e4f2ae54cac5b4ee6086b66c0d6c0ac6ff6a7294a57bcc5cdeb5f5c96366b6b0307240d79fce804ac6e4eb745ad7a5cb7dd087d7657e1277b26276ac0625225e5c15ad825774556b2656ae554ec5532c2480244650444ba645066458e6463a54726847526
private def page68 : ℕ → ℕ × ℕ :=
  decodePage 98304 128 9439 439228252 712 2895452 4 19678 6 5 20 31 32767 0x5e2a55eec05d9a05dc835db216042564064679243372434c42368c53bd88415e8462e4472c347ca21ada51dd8620ac521100203012168423782250860000605b890e009171ec214ed2deb03aece466ae340b14084e4b06b5244a58c8a5ebc9648c86822653ae656dc657704585865b2c65ef6763cc6672855a8e85ee886546a6d0cc737297884a7cee9829298224c899e98fb099218693f85964269906699bc4
private def page69 : ℕ → ℕ × ℕ :=
  decodePage 106496 128 10151 512116152 695 2840201 4 7939 6 4 18 15 16383 0x6370530243bc1cb5261e71c3c550001d82765532138bb4a9312f5a40894b7917dccdbd16639dd765b5b0a5442645a9e47988520ddd446a7cd75c6550dd37068dede105379191c7d5637c558454d2d209c98366e17d6839e61d798861e1ae6af7deaea5a800e70118e3c619647ea8e54838cc02090176e45aab05e2014d435f2998b9768c65be2876ea5f4277d489f034
private def page70 : ℕ → ℕ × ℕ :=
  decodePage 114688 128 10846 588971073 708 2916368 9 7163 6 4 18 15 16383 0x2446cc269a8defa491e9605965799b37679972327b9b3669d07ac39ad379bf5630fb3643c982d15c71176e5613d5961567c15a5f3675897f10586cd62455a0156c245c61d747520794896628560ba6a36965056b4c86d4f58548195a9758ca56fe85dd618268600597cd741269253b5072d62ac62cadb7ae7a6ade63576015c4a671ea5bd776dbe1af796eaadbfb9
private def page71 : ℕ → ℕ × ℕ :=
  decodePage 122880 128 11554 673086545 697 2859787 7 4191 6 4 18 15 16383 0x34398b62a2a6b49b4b220e467481061c21e7000259a0a63f71922c5eb6163b852d253b0a46058ef288e9da17077a78da8225824921e53f71cdb872910973a04a448e8102760864b51139c38180a02024583d220ec6739da8e06834a28d1582df58ab78296652e96468590a2843c2d06653f3a4fb273ff98fa474dae135674ece13f274ecdd29b34389500a74022105f7
private def page72 : ℕ → ℕ × ℕ :=
  decodePage 131072 256 12251 761593692 1380 11263424 7 29799 6 5 21 31 65535 0x52972182e993200e5a2e94a6f39623951cdca4e0e1067f31008980e94e39e67024438eceac2459846cea0f48600004482c2628e3437bba978a513781e84b13370b7aa234524adac15ec52bc6b47fb574fdce2ca764f872f0d45d9ddede60e82d86bdd4be423e118450880f7cda0ba5e2d944365976d4d12ba66178736de08e73141919225bd30524586383c0cc9e209530ab8982384c2b70dfe448fc2837aaa33cbb11d8d0ce8ce7
private def page73 : ℕ → ℕ × ℕ :=
  decodePage 147456 256 13631 953736476 1368 11096756 4 48238 6 5 21 31 65535 0x895334b3b9d9a552ea60680031a7021d6af54d3d2b40ca4a753a4a411672dec46424105e30bfe927dd491aa2311fc20027101bfaa1c09580002c40da042ecf0cce90fab2c1aed62afcb226f608884c957f0771702d6a89efcb8c722485db153d68a557c967e1cd71f366708bbded1d89650e9d297f594b63cea12a56ef0db1d765d4caed28537aaebc6255e1d0ab29b53a2609ce132e7bf871ca0387660bff70dd5c8ef1fcb78dc4
private def page74 : ℕ → ℕ × ℕ :=
  decodePage 163840 256 14999 1166553040 1358 11250314 20 8071 6 5 20 31 32767 0x1739a736c4cf95eec4842f6ac4a88d06a1746b96e7624488270ba584fcd52f8f211b08cbc4b86d10e2d6c8084e659478dad6ccc69ec8d04fa7b10bd52ccd74addff0abef0c4a30dc28ded5ccf910cc766cd01c9d6a2ce172cb678bbd94bc3829c0f87bb245848c57bc4470925673073cea83b90b3eb10455f24f2323dc934196e3e56c36a6d1e1cc1e533223532204f1e5b2180d723eb8310b839b983f0f4
private def page75 : ℕ → ℕ × ℕ :=
  decodePage 180224 256 16357 1400298074 1347 11019343 11 15833 6 5 21 31 65535 0x782ddc02889a1a40f134378c18b86cb5839b8c219191632d0db8e47d27145a88a750d157ae0b5f6d5f8773146b1978dad152a69096a10d391e2de93a8d4ea382b6b4d7afa4cb57067db635f239ba7d4e1e2d72b36bc06c1fc9e7108b38fc4849c1466429d3d6d2a69b8d57d365671726a4991dc446cb1e29d4f0d14883cf43fe09dfb294f6d637699439de9dbeacad1e0562030ab668129740824a3397121bd42cea4dc7bb2b
private def page76 : ℕ → ℕ × ℕ :=
  decodePage 196608 256 17704 1654079145 1341 10981827 10 10481 6 5 21 31 65535 0x25676133044a8de863a373ae9b2150d52e0e8a437658f7a31255dadce8dfccf72797b9b1b9c4b4edce0b6ea37379729b29d2d1ac966424c5440e01904ee0836fba335af998eac8b14e25157323fb84f6800661432a7a210ed006bf8e27f050e5438571141921206d69003950000305da5a2aea50f6c184d3a01780e0556902ae70297b8202de1556c0bf3606a2b84c15e2eeb01c2770f8fb8899564a0ec27aa7142e28a061451e2a
private def page77 : ℕ → ℕ × ℕ :=
  decodePage 212992 256 19045 1928712300 1334 10977718 14 11605 6 5 20 31 32767 0x5298a4a14c3c70b29d07124e50000c6cd4c5b168483463a9ec2f1ec2426c83a8e7d32f76d6f6f2ac642eb5984d50fada21ac9610a8d34c8a9f189b2c81dcbc18eab854eb3ef0aed6ba8e8ca116bdb8cbd564fccccac540ebee6ebededb5548d6086c470ab43a7a0f84878e071ca684887761296ab8756aa646587342c624d4933ee92c46b277cf275ed271f032b3446851483514e5b04cf4f50e71588d15aaae
private def page78 : ℕ → ℕ × ℕ :=
  decodePage 229376 256 20379 2223821346 1316 10833050 16 41325 6 5 21 31 65535 0x89bd638c33262f1f0aa51ab3c6c8ac22bc1d12b38d7d3f44d3caa09f5b460ee8e885d5f9ba63c9b667699aaf3c0671a5280cf4a858c6743ae1a21d50add56656202b1ff1537cccb6c2645e83282d00d21007488125884097e1c77c50163e81507382d42c4a116104ae00009896b50323603164d10a078c2a303d36033d9116d788a745890a6c4d337355dd9e41ed3583aac0595c2ad3661edd94390d09f903cdcd19e280be942db0
private def page79 : ℕ → ℕ × ℕ :=
  decodePage 245760 256 21695 2536513212 1305 10586031 2 35602 6 5 21 31 65535 0x565e232bb14d7d488a449561b395c7a0ed40c2876b282069dad245e2565684c0d4c81147a8cc24e22aa71f25380002c4270e3cc69042068c823cb7ca2397d1314878f4cb8c6d9e84808294a199f52888a5a67a8d41db416cd98d61104e5ad35075a26cb4ed5d89662e42eb7a929297790aa086654570adbfa560be2d020c66cd83a78b20651505d8d8de444637aa509cd2f44391f00c91a8239e4d24cc2919d0471b8a30fc316242
private def page80 : ℕ → ℕ × ℕ :=
  decodePage 262144 512 23000 2867816043 2607 42279245 2 151310 6 5 23 31 262143 0x7e6a8cd17b055406431328c526f9486b434d8fd722d8ae3837d454efac750c61401e417c94a13292c0000807d094077c2a06f1e858fed89c9360de8260f2d54602ad0aac7813e13a2413cc8278a0df4cd15fb5e23153c7b53a8e86311a8ba45186d0a4e6c9553f82bfaa8720bc8dfc589b1e51367b22851ae11cb1ba64a3d50a730bc47e18da1d346097744decf40555fa04840af578e83af2232a2425d3c83ee99425092749964b080c934a89446cb2772824da4249e1c2
private def page81 : ℕ → ℕ × ℕ :=
  decodePage 294912 512 25607 3593504696 2616 43140466 19 880 6 5 22 31 131071 0x693302d70f123ed46ceb1223f4899eac2630a17d5ae631c41a8612714b49ded717de9c6170948f3e4b139b0c5b2b31342cc1e81ef3a87b6591eb7103a3d71308d40b7d21ac6c89aa828e7d864930b061cfa277f18a30a4383831deb36674b6adc62c96b81299bccb6601d60a57384643e1369085ded21afb38535b1fdeeb792f25fa4c66ec48582d47580e9939b4842db88cefe4266e98888e41807a84592b0b5b34224d10662b40e64f00004c06e13
private def page82 : ℕ → ℕ × ℕ :=
  decodePage 327680 512 28223 4408134954 2566 41949990 5 30922 6 5 21 31 65535 0x60b9f48b866074de94466726fda14e9cec64d17f98a4f26c9518a6e1f4f8430648eb3291d1d6e58ac2ee4e71f2750a09ab1e8de463483ba26139943427a6893d7649ed635370ac3b57e0578b9ab96075f10370ed2368b09b9550dfa436e29236639597402bce215a9623088ad26ca4ad92d60205344c25a7f08d2dc66c2e3b83019c2308e3aca75bf22faf199a918dfa28768d3bd2621f798efbc4679f613a5b91d7a4ef1945
private def page83 : ℕ → ℕ × ℕ :=
  decodePage 360448 512 30789 5290911824 2546 42059830 24 24931 6 6 22 63 65535 0x651141947cc57d3252f60cb3ea2288b0686120d99e034433064d5c07790199e44b5f4942ebd4bac702a712498da235f6009bf370e93dc5876a0db8b0ab16b2e773ca8f003a1168f782c32c2b499cea2e3535183e142f8e91af043e9b813a018462b986a13c1605d0769a62d43c06317714f834725dd1c3bb110000445c8d016ff688879e35028124f1f753079fe29b88535e3a25ca23c5a82bd89c9f5e690138f764639698882f4dedb926aff45858d8
private def page84 : ℕ → ℕ × ℕ :=
  decodePage 393216 512 33335 6250672262 2516 41428878 23 22838 6 5 22 31 131071 0xf86f0cc55b54c564e6ef758ba55cca1350f255a4dd282b74d97778807b5a638197f43565d9b3ab32c6f236e9ad7b29d56fb9124276df3acfa52f06ad99609a75767a53ebe25715995dd2947ee89373a44c4e97932a6ace97be429f35c87b83956a6a25257013aa8632ed30c61c72c6c1854b0f16feac59a4d0517c01ea7108d8b828d1400005825c7c14856c465b819006080f1518bbd4689551a25545da561a4dec86a1d23a2ec9b71a2c1df4b26d7
private def page85 : ℕ → ℕ × ℕ :=
  decodePage 425984 512 35851 7281432596 2517 40840827 10 125000 6 6 24 63 262143 0x58f00f5a83945d53d140e49341ddd144659128e84c28ef0e2a4dcf10fa10140a92197c9c08e2a413351e1d1da30e835d14dc1518f71205c2d2083a140e7e1800001d07f89d11a3e409ce27179e2828012d259ea9346a28413ce43a959e41dadb485b183fc11b47861b4e35164617d74a5dd45003574a32d9524ea05cc8215d53a469842476b12578ed618230da8a2d5789f55b9169d89710d895d39197abcc98da8d93128692008d913f858904c0862e048469078054897e5c467b37c47a120a
private def page86 : ℕ → ℕ × ℕ :=
  decodePage 458752 512 38368 8394475151 2515 41260033 21 30216 6 6 24 63 262143 0x88a5713ac941e895509fe9413c2151d741508244f0e578b138b8b182d0a000008056e100e171a025620111da31eeb9f1583a422f35c2f7e1e3c1aa03286de3eb45d4a1f9941b7df4d809a56be994c7b9955fd1f62abe26f7ee56a8c5b727a57795a18708c5775ba1779fa917f30587886197e63d582c5557b79547c6b0c7c3ace72ba537383cb72638b6e71005fde855c328b5a578c52cc1452fd494ead494439453d0083357f052f0d0325dd8b23b0cf20e50c1c41501b21551cc1971d8215
private def page87 : ℕ → ℕ × ℕ :=
  decodePage 491520 512 40883 9589496464 2507 41146881 20 48849 6 6 22 63 65535 0x5a1a51cd8d3988d62f05d8dc93520755298304eb9cd1c77e4f7b513f48c4291ad4bbba5f2fb0cd112232a5c2bf14016ff4a65f535b7b8a715b3ddcd8a71960c7a8d02ade44bfd8b36ce490618f443f2c0a38e0998404bb101d2c50b26140000503a6d8235a58abc8d2db140c28ce026a381f65515cd68b911c4ee88dac11c61bc6de405e8a336a565959e7c62b9258a28c5eb4059c00c7b5b61ade284b86ed1d2eb47371d0c8d336fcbcebb875afb454
private def page88 : ℕ → ℕ × ℕ :=
  decodePage 524288 1024 43390 10862883985 4950 162753008 24 85536 6 6 24 63 262143 0x3de09f6bbe5f52d85170034c8834096596927e630b972d0e75a2488af70d9f1b0b7de80e91f5caa16e467e798a8fb94aa0e2867dae098a1f408daa406336836464c0699ec64a00044fd6c356850f37de0140ea145071cc32a347375d883f05112314052ae012178092207c0d292a921803911ead11240a8d0cde0e0c9d0b0fb18f0000120b85171469540a52130e82d313ef170f7ada17a3da245f191bf59321cd992a4b9c2c5e1b32571b3d4b9e3ee51d45011c4e4d2154e91c571595538818
private def page89 : ℕ → ℕ × ℕ :=
  decodePage 589824 1024 48340 13620862593 4888 159916234 20 290933 6 6 25 63 524287 0x752708bcc10357dec10c3ebcd65a2e8a77113951ef24b1558c3f48e4a0dbe389e2f004a5dc624e2a486aa53442c398268dcd033cd10752a780d8b3c1afa5d150a8b037ed643b3ca624c7510442aa8500f5c00003e15d6e016b2950a632a88b34405ff6a92ec4949f448a8f7f8509c3faf603f993142da1b55fbeecf52075bd11bfab395f4af430b9d9f8f7a30466ff664cb93f2fd79b95d16e4d4c4665fe4b9388a969e044b4ce7c4a69d6ad3757979a55ad4e1905a6eb5a53487cf98d6e5c94032a3bb5231c1d54
private def page90 : ℕ → ℕ × ℕ :=
  decodePage 655360 1024 53228 16663838539 4868 159255298 12 71256 6 6 24 63 262143 0x3028d00000f01ae170ca41d19f2da2453563185e14525e35839a06a1aa177781982fc628f0d9497b4969e0cd9a6fd5177ae5078d5ce75f24a72f64e73631277955681c81689395391945597b3509ac9119ff88f9e520ea0da97a8ea17b0721698b4929af7929e8750a070519f6c0ea65196acd651b1f90fadc2c9a27b839e31c79c75cb9b0fca98568f9743059309467e1f0877d7867041c56ee50d6ffe0d7442537876ca752c846fde876ba78c6b3bc663a5c05a41c3508ec348f58645960c
private def page91 : ℕ → ℕ × ℕ :=
  decodePage 720896 1024 58096 20013386317 4850 158765300 17 341232 6 6 25 63 524287 0x9e8aca4ad2c462f351f06059798edc746987360de5a2f5a80e70ec6740bed3de44dace7ebd96e56abc15f661fca7b2f5aa9575e24b38a0a4a0caa30fdadd37807c537ef631eae70ee3c04e693d632f3cc21483686abd70048fee4a050738e9ee1885cd853968c518afe1497c58037a449208da10af8110327090092109000009857ba803b9c42270aa119d89315c6690c347c06e36203d5db322e72914765c0ad46df5ca250312a875b013c6e65e63787e30c01bf8a1be5c121016397fdb14f0175e8834b14d3c11
private def page92 : ℕ → ℕ × ℕ :=
  decodePage 786432 1024 62946 23668497217 4817 157320347 6 190015 6 5 23 31 262143 0x7aa7c6fb129201844a23f88479a4290539d4097890086c27fe5a5a46a4ca84301e38e0bd2dc269cc084f2900001210dfec4faffc5582e94c853395daa8ceec8bc9ada2ef7c5f473aec6669826fb3860937bfb17001d3190e1432a6a064bb5295e93538e7428f52a585eda882c2d36d86aad96f5de75694509935845aaceae64ac2cc033b597464b650526972ecf908ee1fcc7c8b095953d2d47ba3eb5d45da82f2b62cd17793aef6573dfe086bbc58d7d482af3f30dcc7e6
private def page93 : ℕ → ℕ × ℕ :=
  decodePage 851968 1024 67763 27614060508 4784 156201866 11 152451 6 6 24 63 262143 0x7538505669cd39c34a5c4a1951d65f4a23e441a0e6772fa169f695581d923fd04a591f0f3aa3451dd64c07a91226639113489004f6db00001924a9581eeb601ac35a16741a3a3119367e5d2dfad42746984c399f4ba7dc4a6a5d495e1564ff5965781e668b1b69d1228d565b8f0ed58d5d12897856a2e899a3d9d49be7ce959fd4ab331bab0cd7b4705dbcd89cd23d96d3f3d2d1fc54d34ed0dc3acdd3d00fd4d7cccc868ccc0286c13847b9cb89b4a48bb08c41a439809c158396250b94e0cb
private def page94 : ℕ → ℕ × ℕ :=
  decodePage 917504 1024 72547 31846077286 4732 154027800 0 372913 6 5 24 31 524287 0xa68b4497f6a28918087fd4f076eb4a6ea8b56b01ba6878556297755f7a3a5d6ad65867ea50c16d4903cf4168475225324cc4d3483c9042e24b3cea0a365c852b89002179e61861c30e9ae707619004c312022290001f530000140027d4101b0f0cb60b0b30f10b37110d52f7109ff917399a1e609c248adc2954132b71322e73f533deb53830b83e23da46cddb550a915a24b45f99ef6514166e0b3a7601917d387787ba3e93069c9cca30a28b6ea614cba96666ac38a8aeede8b32f08b61620
private def page95 : ℕ → ℕ × ℕ :=
  decodePage 983040 1024 77279 36341734014 4746 155014272 13 138803 6 6 25 63 524287 0x239bc9111a7449017304c83d62579661281350242da60fcd8e072eeb054896c3925b428591c00000e831d6782f50b01d681313fb300e5149896373e314a63226233164f098d9fc3e7a96e14760f19f2e695252cbca10c2155d5abad0537d8528b6d1665c5fa62f3389275bc46cceb0c1a7b264c40fb291f34cbd02e5d283accb4212c460f03210b3c547e0d27be73a35e7d492ebbe0873a924b8ae329af5108c06e405b3b412aabd194763929e154a4bbc6221d831506ec96843b16435ee621563310b389c878ccd
private def page96 : ℕ → ℕ × ℕ :=
  decodePage 1048576 2048 82025 41162256126 9440 620107868 31 31182 6 6 26 63 1048575 0x4c53971009f204c81fa9b1b0f478cb8f9f2e726911d93623ce852d2a37d03d821251baf0336cc019057f492f8e100e267882a28430d7a2502d4c650efa35737d938d2af86046eb76954f8574f49049668c5151e85657786e15cf9d65b770ad6f5d3a20adb2a86e9d9e58b8619466d6e799b1c9793d4e743b91943c14a5f809792b5566605e8c8c9362e1a0a097b3ed2de8d7507287559d335d96c0561d9ac98e5ec30355eb8084cdcc2d1f37493a96814c9dd0a25b870074994f169ce5843f6d40abee601dc4d90591e841e739f
private def page97 : ℕ → ℕ × ℕ :=
  decodePage 1179648 2048 91465 51680921434 9321 610180399 21 557531 6 6 26 63 1048575 0x7518a418c3a9470ec16189b5575346159811718543a7591c881c5853a7543eae94d2b2a57d17dc53e406d91281958eaf793a581a5e04a79625fac5777da5a7e2236559f8581a8dc6af0b6982c656586376188e65255285515f65064a7ca4d084295472cd24dd0589274b0089cac881930f1c267f0008cfa240000190991d5417939902df6842dbbd7095416c24ee60150f9905d801b187ee807cb79418f5628472895171bc6c6066a7237b99cab2beb340b5b908cf2d4e165cd667c2c66462b5c16e6877dd9a6021520850df7e2076d5
private def page98 : ℕ → ℕ × ℕ :=
  decodePage 1310720 2048 100786 63286600841 9270 608401258 32 199879 6 6 25 63 524287 0x61b25132866799a29c4c635d458cce8a3d7121c302a0bdf4054652e0154121449870a00000827400b16aadb0cc7a466a7fa038472e9eb519921bd5b0f33749f1a79d4bd08692d42d357152966e2bdb8e472d8a73f646c17aff973dc47596eede3fa50c12c395665ae104eb598b14bc6919a17a949e53628fd5ab355b528f8469c501351f3ee22e41a14780c2738be76dc1c43eeb11a679beaebc3e76dc79daeeaaad470c5ae361b751a332c2d4c0696fd313bfb12a1ec9f22e7545c6d546ab1c145d7ffebec331e0
private def page99 : ℕ → ℕ × ℕ :=
  decodePage 1441792 2048 110056 76045376499 9212 602301568 11 702348 6 6 26 63 1048575 0x9c83d022ed384800e825d1ff07666c629770bd657b2a393d390f43e722ce544892f7774099dc0d1b65c2039750a061275c63d15313a7550387dd2063aa3c0000160087f840d1ba2086eeb04090281545fa87b95b02b075c8daefef4617ed9518b76620edc5f5aab189a46b63b3e5b917506e4c481998f609283bbe8a83db7eb1af9dae98f42b5bed4ad5386ec27695b19db5ec791cdadf1e02c1f5cfaf60332af538fab5cb32c2431cb462462de2855b665736d51d51b7be56ae58d8ab666a16d4c70ab2cb336c7b085ad7b31eade30b
private def page100 : ℕ → ℕ × ℕ :=
  decodePage 1572864 2048 119268 89929465971 9145 600568631 28 0 6 6 26 63 1048575 0xa154a046b01f15f74505a72901767e58619753185c140711658218b364fab25e47f36a149b529592e5757974db6001d5588c4df683c361a6df8d7a6b109d991d27228d3dc363547416269d9ddd17510819c50d956c87a39f4a7537a06c39d6b0c970b3841be609d77d98a601ffe583b4462118f19945e3624a364d8b35a2a14e9cd7f5cd31e33284711df31a4f5896559065aff90f69d8c61a1ddd867eaf497f49815110701177bc13b78a20bb7fc1272f02482a30716138183cae5109ab43816031602198480348dc000df6800001c
private def page101 : ℕ → ℕ × ℕ :=
  decodePage 1703936 2048 128413 104913875882 9111 599502031 43 16898 6 6 25 63 524287 0x106941d11690b65ecab64f9f836c0c3221b35f5a7a126da937a20b04ff0567030cbf635ca1d3698cdfa205f4de59bd29698d5132d7641433ef922dc12391ef6f477b2d1175b932dca0415f3ee8c6dbe8579f07a5905c86cadb2665bb80288a61b3ef4cc9ca103bae561dbc698ace36cd51fc3031ed39984375af82eb2907c9444ab6662d412b05aa1268692a32c7a7185b42089b0d33b91cb1b47f5c887ab24195df15ac6e874815c25004c06afe9042630832bb9800004801ec2a0778b604099ac1f83d41080ab
private def page102 : ℕ → ℕ × ℕ :=
  decodePage 1835008 2048 137524 121037938809 9081 595028323 33 41527 6 6 26 63 1048575 0x5dfa8c16502a02f0188000029020d5d015d4a805299a81d1f6d0e87be0c27aef33f49c0dbdf3038ebfa0db6fe537126b0e3d32f3ebc8bd133bb160295a978251e5afad79651b275914eb5770dec5f4ad997babe55d2817db1005b650695576fc1a587ba79577f2857711a96b9a6f5e52acd8ec529747ffa5d35266755f095d2832275d98add93320772c791e083e0761138e02dc2882233a21ba46989f359e1cf75f82e3b72000d9e7be1d65dfba16739ab1da24a845bec9414468084584930e6d94b29ad000674fc40e93a3c288de1
private def page103 : ℕ → ℕ × ℕ :=
  decodePage 1966080 2048 146605 138296674780 9006 589444434 41 166818 6 7 27 127 1048575 0x1abcb5623264d41f9ad88fb5939169bd60147c0a00000160949d370b8055e031e8d05ade5d8a541c214e378628666f0b0dd1e9680fc22a019707cbaaf8eeffdd1acf32b307ac688098ed0f7cd1a9dfd4bc5251e7eac3a31d6b5f9eafd604075e1e90fbd312e1ee8e64de91bd9f35f814534eea8e8bdb5aea543bbb007b7e64afb0cbe5eeabcfc0d768c63acfbad78a2b5b713b2a7de5084fb05f69f6b99d2eb74b2bd1c0143997ee5f016c0ad951c14a4f82333a1d24a42da4dc2d5b907b04222d40221d5dd6c022ace8d3a5a31e5fdf258aa8cd0945d129
private def page104 : ℕ → ℕ × ℕ :=
  decodePage 2097152 4096 155611 156592635694 17903 2338089807 2 2302099 6 7 29 127 4194303 0x76af280b0e1b019399c5009a127113d4af8897b6624c8178f2043b91121506fcd8552927c0afa05a16c7cb506953d601c364f400000560eaa63003c9796800704b425bff8218b20451154e6509c66ce472dad6234c48b317d90d308b41048542625021e88990d1f5d085aa3cb846271401f065a60b2068a86bec85c2dc374418c682f0ef9f950ac3cc7c522a344301e0331d2731993a32cb4ac0134e61a52ba3741f1820eea6c51c1f35a9e27c3c5c0579b308ffe81914d936d23b92870ac38eb97ee66dd43dd30f0be3a27c930c73ecec8320322b3306d738f8731ac9c53cfc323166f171904982
private def page105 : ℕ → ℕ × ℕ :=
  decodePage 2359296 4096 173514 196476037757 17794 2329610954 9 878787 6 6 26 63 1048575 0x9046372217d0f79aa52dbf72987063f85ea6323810067e2fe1a5989c1a696b1d4a684e466c4a0c8c85b2df4325171e4419898f9056354011c7a443ee752ce9061c3d6ee8524d6244edda7948d1c8445b11d010fd5401fa38f5cd163ca344cd82acf2f93130a9b2520d8533413144d00d8940000016073b6444d10e4221927cb8691437b0b84ec1d513b0f23cdebc9131a9938d22f0e3c1cf6d1fce5557dfb619151966987b29afc65479eca762582e497987368db0e0b58db62eb3653bef8e22f66a04c3841373b3053d77b2335a30c9
private def page106 : ℕ → ℕ × ℕ :=
  decodePage 2621440 4096 191308 240786961735 17706 2316282994 19 1700128 6 7 28 127 2097151 0xb39df929b57ca3a7c23a699f3eb18c9512a9c11dae9410eb88f1c83ea60f9aea2fbdbda2464c6bb72738b14afa6a558fb8bb3cd36b41b6adab72f31b74a71ea3226178e12c8989997806ec030a55dc98b588e015454580f341251238f22132be4f9d2003c17257d4911534f0f168d8990b62ca10461f220c7c59b018b59b000002f0c56aa6119f1be1ca5ccf33f633b3b89935439793352a8a2759505ae5f6792e6c5122c6e2469f6dfae9e755531c75dbd1e75a532285328b7913bf329fd7337aee68a6b680f29bd99badc3c4ba0c3fd41fca48fb0cf2fd8ccdbd519cf89013
private def page107 : ℕ → ℕ × ℕ :=
  decodePage 2883584 4096 209014 289518461369 17535 2297841265 31 441964 6 6 26 63 1048575 0x66df5899a4ba56f006b1e6dcea7e886b62ae7f195c47a6532d2097bf6a659e7a18c357664b33b6a130bcab82428ab3c16ea8499fa6f276a5f78917b7f101606c8d45d1d44c5a09221d10405e1f5f13192781eefda00000940313640637a9c1dc0e60e1bac07790f933014b903e43052f5ca178beb1612ba9d82ffdf6ae45c1cabee46e75765a7d0a06ae0589aa915e61931393b9fcf49f2995241958424597d08076d4f03d953865235219b8d70df6b65c09ad96519f64b1a7dac2fe36c03b65ac319c64ad9699369e66a85a81af9b1f
private def page108 : ℕ → ℕ × ℕ :=
  decodePage 3145728 4096 226549 342379948074 17520 2288077986 23 3823271 6 7 29 127 4194303 0xd7c888ee20a5c4ec572c2759a849a9bc84cc446b2c4ddac2e3ce643d9161ab59028636644ededb0069a449026734130e0deac44d2815e314853b105475683aea6d4082e986136b641056059b009fa50c0000088113a3c405a9f9c00cb58e809af39a1ba93d512d54e98b21914c6afd2ac53c0e542de58a619b06b5ce633d9e8e833d34c47de5a8f7994965cb2b4cf7b25671c0bf23ee3357219fb0a12866a4c9cb2ca952ce5f56becaaa3797ac4ec536fa4e62dfb374ad7c6fb157032db3fa176e7bda9b77c7343bdd1026e0941d6f1852e7f931b847c8bc794e589356f49bea97a75b62bd2b5397
private def page109 : ℕ → ℕ × ℕ :=
  decodePage 3407872 4096 244069 399781180620 17309 2268574379 44 2507441 6 7 29 127 4194303 0x8f5a896ca67ea822edfc5f202b4a187a8e9c49789906469728d3d1134aa0265ac57cc793ef705d9f7925636c62a1dce12576cb1ec8e4979bb112bc4a5c657251a22a3131013572d9396a6282c864260e07f6e08fd38b9872ca9c6b7211a1d7daac10b28df0348b8700a188e018cefb2065aef4882a928080f3a00186329b1c1f1d61f0fb400e8554baac2fac1380b7e72f062a1cc804486840b8265807898a1000001501ecfcfc168137c1dcf9cd15213690fb6ab309bfbeaa69886df405aeaf283faf897ec88cad639d5e7706327be91ed1e0dfa48d10f65bd8d0e99d489115065c4ba8132158ac
private def page110 : ℕ → ℕ × ℕ :=
  decodePage 3670016 4096 261378 461036611447 17359 2271519037 20 2826284 6 7 29 127 4194303 0x98bb7c6c9537e022d7871308783876fab44a35ae9a198f0850cbec38174fd494d266f2a211c15e1081091052d9f602942316348ebf1244306f1121171d18b41e47c5c8754c31d90ac1c681930a5b5eb058239462e347a51b962d50a6b68cc67bf45039a96241cf1609895dd420454483c1f550120da92060552d0680a1ff3e08dcc20052e3108336d25c0000034048bf29059215285ccbb1c48ad28a3cce84a2801d9b18605114df24a9c8c753cb549f3a7b0b09715a7be960dcc1c317443ed7bce1ce91ff4e65b0c4f4378e802584aa41c9e676eb3d39af625a180d95d49ac6beaf3b9355901614
private def page111 : ℕ → ℕ × ℕ :=
  decodePage 3932160 4096 278737 527015938228 17210 2258275296 57 125445 6 7 28 127 2097151 0x18bb5401e9263a20270a71d267211aefc2c1bc42b522025bd267ce27223d9221b4241c2e3c916218b71b17bc4140aec81600d0da00000035012c5330284b3309a83c915c2953254f0c9451f23d4e42dc95c6254b685a1417350b477a5debc840b7458ce51c391e98379559e39a902b3dae6ee43b2cca3ebbf63cdc7d054ace2dcbcd087832cb94721c18bb9db5feba1a947316a2ed616935298f834451070f4c005e6661549ebd0a3acd99e2c4589e20b16221c463b11c5b4341cc132513f94a10ab9bb3067c534073ddba09da34a129494215531bd15b573712083b10f502b9
private def page112 : ℕ → ℕ × ℕ :=
  decodePage 4194304 8192 295947 596946687124 34230 8972904882 45 744021 6 7 29 127 4194303 0x24e321610c15ed87e267543b8d43116576d184cdf478575ec280e7f22702f0a948072ccd4000006805708c01ffe7e0109d82dc8b43876497c03c276fcdd13a6f304b10fa6882f6a3a3e33ed99d9314acf52b77e86411c94e68c26ba2c4f8a20ce1bf3debee8b11a9e55ea0f32f2650489cb474c4ef04ce1fab7ccdbc406a5fd4b9c99d8ef5c360092c02d77f30546d399495e930bc3221475ca93f02bb9c989574c40925819c850472d406eb850e2e70f4d92b62a8074b18342db8b1f0db9652860a80c0363d95e247eb38176d09a0cc808c85de6c6a383cc3c229041b942070f4b35416a5ad2aad
private def page113 : ℕ → ℕ × ℕ :=
  decodePage 4718592 8192 330177 749490617926 34018 8904954608 22 3852347 6 7 30 127 8388607 0x62adf6754428b9f4fa08a6cf9e639d3d58484ca6c8f0c25c5305c5693da017fd6ea833ef03210b14edc240133c0fbdccf423195b20e4e76b018e95b40000010824298490816f1344605bc40f6b132c60b7fc918cfd9208341d47226ae138bddcedb330bdb58fe38353450da36954a1d6360d07b99c34d4df77498349f7dc6ca88c5ab1e2cf18c5947152fe599eb3a9f1c9cf282518c3aac55512c1129bfb734f0aacbdfb9db1646672b544f13aa0c58268f88b129d4cd85e6cef38491a080423d19a03887a5e4e17023817cfe8a01e46450e74771451cca971871812e49bfae39c714efca5d4f2ba7756c2e51d641d96
private def page114 : ℕ → ℕ × ℕ :=
  decodePage 5242880 8192 364195 918912635190 33711 8816949695 12 8972420 6 7 31 127 16777215 0x7ebbf438ec476c71b505d8eb5b1a11e642d314abb22d49d54ac80daa35e29e4b69f01a80f50200d5bbc8518e3a68828c5c01c405baa646214d0d0c68b4af13bec9521c3aaac03f5bbdb05ca29310871bc640a71badc1e42e93031c813b033d5c66000000d0095735a0143d24901678e6001da830c1a1fae284c564cb0c3b28942406493053f10e48c2785531d1025c24a5f8f3ca4857641645704f3040cca26db2c714e7844a31e82543d40b4489a8f709f45362cd24a8aaafb5559d2d70b295e2f1726b25eb09be53d664c9f6ad2344aa9aeb2e58b759dabc73de6d5cee17e0bde1ef0d13dfea23180355e550638a2821ad6c98c474420c
private def page115 : ℕ → ℕ × ℕ :=
  decodePage 5767168 8192 397906 1104472312565 33596 8801790368 27 3554893 6 7 30 127 8388607 0x674f0a6d7962f0c554ba02d2e7640b3fe67c04cec628a29af66207bfb48114754a2c3c5dca10c670684199260a00beb278000002f01d39ad0365ae2b0d5e56a42bbd9a409937e8c22ceda808bd68c82a991320bdcfcc42b2b61708e9764c22fd52f0a1fee98290bdb10eb26ad441430b7141edac8960685e2fbda114dc066c43d9e9ed500ae0b4464b1f212c82d3e509b3909681b8cd6459895dc0292d07d08e766262535295478b3e7a66fc1a2b92aa6a2d2325a970aa82a32420aa1ceb82e6a1b2809479aa3e46bdb928be4f81a151ba907f569241f1bba187b06f259dac950a7271980db8da5156c2ce65db1f269b
private def page116 : ℕ → ℕ × ℕ :=
  decodePage 6291456 8192 431502 1307027879061 33379 8748119743 32 2782726 6 7 29 127 4194303 0x972cf8fc18dc466227af2cf55672b8dc1ed742f1fcde863957734e27a9aa59294d0b9a4ba654136f5393e2e9dc95d151cb9846323fe2114c810d76cbd4dbeb0b865b101320eb418a17028cd7b518a4a5f6ce16b03dcc519b6ac5dcd0dc8ca9f514634b6a5b4b202350538aee62b670b513c7089791ba908c993505e1a3bd2d0d59b967a1348dbd3dc47dafc080cca7528053cb443272cf64d083d2186c75c952fcd2820f56fc14680ac3427ce91912c140705a6f4742b3ec28000a910005b750000000b42ad117a3a19cc52cd459fa09cb1195df6daedfde1488027020488e553292c017353b0320
private def page117 : ℕ → ℕ × ℕ :=
  decodePage 6815744 8192 464881 1525778508628 33296 8702502810 0 9562804 6 7 31 127 16777215 0x81577824f3c24a51cad60c3b5a13b965d9a834cb204dc894cfa48ea71d57a4420d3b4678e34870de64c511957749a26984728439fc08477151910d0ac1221150f0581bf822b42cd361084557b300357936a06a18afc0f4dddc82302440000000720369d9441a8cb6e06c853e910a382ce2bbee7686ce91e61008fc5620856f804ac07b84b560f729ad6945f38dc39a27c3e452505b485fa1dba1b04428bc8490d0c8f9318565ea865d2c654501692b5842d1d83104a8b3436caa68c9267ad8711a9dbe5391ab9b5fbb07611e15cf52270ee01d36dbc2d0892e88f2e4511b6e58aa41ee8cbc84c2e8790a77c0d21dc9a12448380348f55a00
private def page118 : ℕ → ℕ × ℕ :=
  decodePage 7340032 8192 498177 1761418023662 33075 8672930497 47 2284756 6 7 29 127 4194303 0x847c2943f51c2b9ccc4528ba1b50b686998bac6a808122fc318676fa021bf4d8293908c7c743254e1fbda1f0729694800000984a29e6224a99b41959aa511903af89c95e6e88477c64d8655f28ac3cc54b41e70add60356db349c37e7f2c9c07d058df2c6b5753b99bc12c2cc216dc77f0efef26807fe8f38b04831c42a92cd16741f63f6f5b31ca10d57e71038c141f9451863002245aa70efbf0326ced19f3a43e509e8f36f50780c7480b6c293f79797a7712f11748298ac54d7af681fe1b358a10c5c682050db74f286f2a69a39be7f01fd2af9b1419bad8dfb6594864d4ca38eaa4716e6a2f
private def page119 : ℕ → ℕ × ℕ :=
  decodePage 7864320 8192 531252 2012862512559 32911 8626530335 33 1506350 6 6 28 63 4194303 0x437ca2546989184ba60a158c10b84d67536568c6da5a09a6061b9c2b4ff3f2a5811e70600b02266d5be058c87225e0885b5fd559a65d89a772046336b311747666cac7c705e685559ee79252ea7a520dc78c349a7c70e656549e8d6244c9f61b0dd55c482043cebcc935e569437acce63143e0b24f4d0008a3389008f494000001f0315d6901368b30d7baed129e31211d635a01ea19402472670677b5f0ad8fa90a8b16b1330e2f1f397fd2939b3730012a72e361aa321beb23f28b78464df2a479fbeb4b77e6351083ac542709a54589b55d4cb72631072761ab1d85bf0ba1
private def page120 : ℕ → ℕ × ℕ :=
  decodePage 8388608 16384 564163 2280311678414 65523 34285550823 30 22626399 6 8 33 255 33554431 0x9c8f849c478542cfa0c937c96f1004d607722c42bb6a4ae95d8ce7808eb614ab5e530b7eaa2950ad175314620c48c81965e406c3d2e1c35bd91cdaae86965cd4513b253d701e8f247713c57973e76288813580fd657ab853fbf908131a289400c8e65601c0ec2f0000001a40955f31c09d60377070c204388345424057e9e1323452837a1cbe40c21043cd618a007570e5c33b78a35098bcf1eb54f2791b1ee952aa2441a35f399a52b3ac0b63dc044a73ef20e8d8f826ca23cc440489aa396b4cef2b4d4b6a9b3d06b351bba91caa6d538c75d85dc66b37103215b1531922e5f3c487759cce2ab9d7fd11dc0227c76cfdd6401611ccc06ac7ce70c55da2f48aaf723c3759405f1e
private def page121 : ℕ → ℕ × ℕ :=
  decodePage 9437184 16384 629686 2864243991221 65030 34069988294 40 20300805 6 8 33 255 33554431 0x8e486718442f35c6609c3e648f99288237654dd92b790798259a7c7828bc146100568f6b8b278f3b00d00ad0c1a743dff1f359e0910183528850a53ee43646e366081bcca08c0b3af6ca4510b6c6c275ab44714bbaca00761d6110389a447c1bbe303f0e0c3c1d06ff259083673ee661629252c07769b8d81b2cd48c05b0bc7c040c3041000000298178635101582e0aa139fbc650e3beeaf89f3a31d0674f74e044cccc8a2b80573899fdbd5c8de388cd07c96af73476c0d42a861d0dd55d1678d4bcd97e6667a9c142b8991c1e1e4d882ecff7fb3648699873445bf735b64d200cc12b8a402e977a1c174c6effcfa66f0065b36cde22c9b3655934d88adcaa6963465535c40528
private def page122 : ℕ → ℕ × ℕ :=
  decodePage 10485760 16384 694716 3512014055035 64685 33857257713 19 19327892 6 7 32 127 33554431 0x8275bb0072a6ba9f6455499a5fefb524526cce874304140a3d254ca3306328a5249e5e2e1a2229aa1866a841102cea460a51e0ca0a1714430531384e0000004d0408d26d027f98d6009d0f6301137bf508a4a4f60ae88e6d0ac921e40e6df1ce0d0273e410f140f218bc5df01ab66e681be35f631b7182c71e17254c1d7f725920085ee326d6e46a2acdac6e2f587a6c329523e637dad9df3a708fcb3b53ac5242075edf4567f4d746fb923c4b35d4d74d5803474fac3bd55381df615c544eec64124c6e6ddc86f676f3d1657d84a7de818b77b684de1c4185f8eb2b864d98ac872c08ac89bf8c298c23b5bc8e53c02b8ee54f138fabd426923dd2239375ca13
private def page123 : ℕ → ℕ × ℕ :=
  decodePage 11534336 16384 759401 4224142698348 64348 33676149854 5 18644266 6 7 32 127 33554431 0x7ba74b0073755f19649a64b860bbe9ae524291a8504431dd480b6648487cab5048fb785b446abdde45ccea4f3f58d5d441098ae439674f2634fe8a3634bbb2d12ed543b32bbda02222a4ea2b1f2f6024173d1338167bdb280f26f01b0c76daad0b51273806b91ac60896d83903bb6c3d04a63db60000004602e63fd60756c45205f65dc608dc68cc09ffda450f3fe5df1267b7e21a18876e1e0897d12369405c278319c728bfc93c2d740f472eca62bb30801728328ce1d538ee30473f992cc242c2f42d45e8433849cef5c04f44c0b8537de9c05a7143c35eb10c2d6595d14b6d595eb972bed65a7d61e95081fa0c9f85b8ae2388759da78bd78a228e3e9505
private def page124 : ℕ → ℕ × ℕ :=
  decodePage 12582912 16384 823749 5000030301130 63893 33442644033 29 28884153 6 8 33 255 33554431 0xca5396165fc1b742ace6c1e093dc1ac00928594024374a4041d51e1a24d7786b2463baf292aa92ab4993958187a952c7546402d68249f13ec570f4f26a9e6d35ab603509fca39982d5148ad91acb85443284826dcd8a80fe7704fc74e842b038bdf85217e70e2a0bd7259505cda1a9020ae2d320d1c3a9d861e8d90c1a3fbe680922dc4202abba2180000014c07792cd40ea26e730a1a2dc108fe301f860a428c6334d067820de103a943e74dd4b8885efa6fbc088e43a00056a7622cebd7bc0e360da833f987908824bc2701ae4a458ac10d383dc19ca7f6f9c5d93e02606eb38e4bf841c7550c62fad2164cb5a533306488779f68ff48d43f96256c19794d76ce66845b8bcb91d
private def page125 : ℕ → ℕ × ℕ :=
  decodePage 13631488 16384 887642 5837432941579 63709 33352137589 7 15547061 6 7 31 127 16777215 0xcc8c5a017487840a7740bcb4a3eaaab83c84d9f05b1270dc1c8fd935b669a558e8315ea92c12b54cc3f1aa49590d84c596f7c881b5b3d274ba28a3094860508968d8a37a417d60b65e5aa8795bc5334874ca02c90e10e434d121b6e92b3700072a645f1a3c8e5708c0de5118f0c18a00c0ce0fca0000001c826c5e3f0bf4c688149e6d044288a948603c6310e4df74e0d4e4a5822e619d042537af0b8a084c140d32c04b567a3109146da2ec88ff28bbac3f5691197d379e3d567bffa3b113c97f4653a57e3cec04c3aa5686587619da332e8bf7cade739728c55f693b9382e0b74b92713eca828afe29a4c63d4014647ae51b05769d5a87
private def page126 : ℕ → ℕ × ℕ :=
  decodePage 14680064 16384 951351 6739233548160 63382 33215807010 70 12529340 6 8 32 255 16777215 0xb230595ab29afa48a5386655aa4e6b4caaaf424b9e5b5c54a0ef035ca33ad36497ffd94d98abb85797d89b3586a85435817a7a357708500d5b62800f4d1920173dc5100023c75e1a19a0611b0f236c21000000400120826e0948bc67041d765a0b0df26711460b650f0ab26215d3a35d193502511115be460dadae3d0a178039010d184b06462b6d02aa2a4a03fffe5706d6164f03292958078d255c0a341c500a7a2a651109a26415f843561327a3561701154e18decb591a1bf37a26a5a1682c7f8d61309a5e693c1d437748eaf58856acc98568bf109578074079842cfe82929d2577a19c3285aaa18965b153395ab6f0be57b9a96a51bb4d435ebf2ebc46
private def page127 : ℕ → ℕ × ℕ :=
  decodePage 15728640 16384 1014733 7702901171618 63138 33092649084 52 11899772 6 7 31 127 16777215 0xa8bbb96937106ede72d390f45c9f79e89e5ca68fb63dac1fc2c156b9a34ea872f23942cf4bbebd9e755d12a6211004c67871c739f3074ec83719192083c32da73d8263e938b89cfe4519350c4c2216fbb6c466ad2a85c4310f8aeead9e0a0cc850126b12c8000001a031b16d70b557eb62dabe9306aaef741256b64a265edc9e4cd69754b6b701b13fad2a6292239824d4f4330bfb386218ae5051378b019e73c671551217867a1dbb43e4cc208b8a8cd01717c689ef33e86be670869fc0fa28777e12e58b5c98a26669a3022cd4c4d3da2cb3d2f0defebcd8c0b4215f7da244b2dffc4d2d9b6c52ab193864b65aa2506d0e28dedac9be34
private def page128 : ℕ → ℕ × ℕ :=
  decodePage 16777216 32768 1077871 8729068693022 125698 131594467094 14 83226453 6 8 35 255 134217727 0x8db316401012eca801d4ecc81535782532b5fc7f1e26aaae5f4f1368eed14a248b0e2a3b3c15e166250ad05c9de253088f9cab73e19c8efece2b2ff05d845d1adb4872f50d890e514d12e1a8ac76382e9266b7042f57649039df06a4028e1d9fc01df8fc30000000720126f914408111a31424ae4f6f8734eecbd1051d3d122394bea34510ed5c00b485f2ad192b2a77c384baaa6c8215ccda9333218c82c2f0eda068d0c7f74f16af9f5a2ae5b6d84d90ebba6ac16dbf3971f87acc30fef1ba767cab1512d6b0365f5c097b6d039dffe95f747e87e78eb014014dd743eea0bbc0182647be686f19038b8923620489dc746a13b188933812ad92f6d50d866a14f414cd860572b9b5a5685b388ab34ae7825ea104f5ef550e
private def page129 : ℕ → ℕ × ℕ :=
  decodePage 18874368 32768 1203569 10969525656884 124661 130580285103 68 29191825 6 8 34 255 67108863 0x6124f25b957ffc77c4d7ed6dfd10d489703b19dd66cf5e4109c3a1f9eaa8e117a1a733c7439e8a7adf7762245b91d0890170811a6d579d04f16ed730b919adf4144cf26e000000218166ae3b1057a1e66c143889b20611e02ec223914bf0b51296c05dba5ded1ea196b1492ce2ed72e27c2384dd59bcd7400a6a31d2bb50eb9511adfee959e41ab45959222d17610eeb06502d96a9a445849169dd275fda219a57367d45c5819263135f65e79d9ed8e614d4a60378319d88b7128a67004a22db79a6fb978dbd5e65f8dd4a84812934de2085c4b76823258515ff6964527efcf290df3e629697bfcf4161ee2ca55a7919ef4f1e31cac3e794922121dff9bc4877582e4f9dcc9444372812f801bd6e9144
private def page130 : ℕ → ℕ × ℕ :=
  decodePage 20971520 32768 1328230 13453003531235 124083 129978292115 43 79006666 6 9 36 511 134217727 0x8e9c3d83686879261c7c9f9e419739f8ec326f7432e296731a72265eabde20055465d21a4db917c354b4872c4e459bba8433f249dc1837cb9ae323268c70392ff26883d29bf5dc23223e9b2071a844b41812bc51e120f381ca3b09f48ba3c05c15cc4903aeb7c5900dbe98650161b186100000007c01400b0b10419148b207c0beeb70e67b9cd91688267181f02f36d325ee9f0e02d5ef18ee36560f2c03b58f70ca4022806b344b752aa84933506b94f32e769b537486c9c57171a49159dc818805cadb7e886160bf28463c15bc84662cdf46f69e01f2af6f6d3ac9372feeea6b75654047277f3bda697a48c38737d751207f809db704b8045c603b811265e5582f6bb44a85a86d2678920ec8638c9c18275912326a6e94df3ba4f96b17942b
private def page131 : ℕ → ℕ × ℕ :=
  decodePage 23068672 32768 1452313 16185190939510 123348 129244462886 39 16279643 6 8 33 255 33554431 0x5edcba332d937d90940b832786597273f2db6f9a613fdecd1c3bc7ca80153815650d23eb358000001981a407cf22acc289a132068c6118f3e638b70d9cd45be3635d243428ae1598a4e18d53d82f0649e097e3a4ad539a0c54062921d50338b0b3458364f3c0bcb46f27a39dc79e4f2fc7b625e7a46c4a63df88754df5e5847aec9bff4a6e525e2e395acbd51d0264c9adaa76a3a698a979eb58b719418ef0704cb5a1b21657c74fa42910e9d154d925476a62dc84854f755b0af4ac41359249a0a8d36e9d3e6adacbaa38defa905d8926880f7c63d427cca6612be7cfc0f6174396b71baa265094db9e99c9c65fc72316cfa1f0b88081286b757a4c0e743401f40b1622f8685b27
private def page132 : ℕ → ℕ × ℕ :=
  decodePage 25165824 32768 1575661 19159909956252 122755 128699841855 89 1912258 6 8 33 255 33554431 0x3e82311edd84002d3363a77a09127ec3fd017d7521bcc485e30870fc5a853e36af4321140a9f515f33ce28f524c6345739daf226158d95125050de8e2ea28a5476cb43314069aa9c657c534fb0d21968d724ed0c9cff72627dc2fb3b4da63981a8daf6b3da16f95f2d2f4f49d5f609e4ead6831a954dd56d5a8c25babb50573c69aa698a3e595d2820eee8f6ed582f2b968c824a53c67271c1f75e971d11b68b9874e28f74b5f3e6225e79bd50cf7d937bc66ebeb4f2473f35d5137bd496ada9226a32c77866a1e0a14d0bee10e2c7b5cc45432a35e700e49dca3cca2bcea240eed01c076882a3132b2c2e45d2578e25274cf1c0029bcbb8b0ba9e54bc3eb994a01d2dc259
private def page133 : ℕ → ℕ × ℕ :=
  decodePage 27262976 32768 1698416 22377840523227 122229 128084853481 92 45685995 6 8 34 255 67108863 0x9f67be4ca3dbb76217afa4400193661c26546bd68dd2ba204343d9f31550c8ef774e272fd514c7bbf297417a1c51b45a17af5a111e1ca2c36f5ea800982771f012f61e7100000026c12d8159806c7726a820248ea10d45ef30c4c77adc217e7806c487af31b426fde52e8b76efdcf308048a64cf698daa35efeae9cf845d9b2446118f693af03ad55651a7b2d6dcd6db56220e9e3d8950559d673aa66c5a964239f6ff7ada95d21230ce800610aae11cec9aa8a5f02e723e6d829b917e0be16420fb56e93cd8567660d8699f9ed450726965e1f6ca729cddeead738690b2e86a256e7ef1b8cbb2b3d99eeb03c163b87c5958ae032a562ba18f0152e01d3949b4302a966c6c4ef45af641d972b91ceb5c
private def page134 : ℕ → ℕ × ℕ :=
  decodePage 29360128 32768 1820645 25838251670212 121739 127484576545 75 38130537 6 9 36 511 134217727 0x3cdbbc671363150c812ff77088b2af10107025dbd26811bcaa8a651625f96771069b52710bd7526a1094baf09d0573df2890000000b80071f36d7028f98add0542017080a7a5a11811162911b145bc310e197f9c10b1e19e42fa22c2f4f0528c46d71a2f5535324346a2292c3ae4b46e83f61200de430e58ac645d2ac4d7479168aa44760292c44989d76ca4fc0a89195664338ec5d73d6d0b620999ee96750c68d36c0b1e0e8716f11ed975cde2cc67a6165cde7cdcffeb58183072be846fc08b187abdd0a58947d547789d3d5082878ac5c4885d10304c82764e21d7c2d82c0076998342772dfc583c71a65e4586f0b6b41c6b1cea21966a820429622f584065d1cdac1e58bb2a40a53e0bea0e4ebfb0e044a50afc1a48c86a83a48ba6d24b
private def page135 : ℕ → ℕ × ℕ :=
  decodePage 31457280 32768 1942384 29540008869349 121305 127151801763 63 11224620 6 8 33 255 33554431 0x404500a2a297e45e8f7ec04ee8d58a5735003fc3ca3b59f5652dc008ac7cff90623e40f1ab9d16960dca208dea04fa89d3c172a791d8910608b034606884000000640800e5bd83ce6f5e83a09caba1c10985a020f1ca00129711301e4f7aea0bbd797a11a64abf8afadc2148bc1e3065cc9f48935fe0342229924dd91de386fca215c7765cc402b2ac9fbd5197d42bcb6bcb03667643dd0aeb45561185947bc89acaec2a505d0301a4b121d7185b5ff42dce214a37572ba8326390974101ba5a88cae966095e76c258273d74ca14e03e9fae30d12f047875e32a1c069528ddec5f1a68eeeb653b78af9fa23c35b60ddd635c680e67f073e6e207e002ffb75c5d5e240636ab462c3f
private def page136 : ℕ → ℕ × ℕ :=
  decodePage 33554432 65536 2063689 33483086021512 240966 505171180728 40 63749898 6 8 34 255 67108863 0xcce91a476e4ffed27a55386922597462147e43ff871bb9d241d5ad77d0ad3bed92594f3b849cd3866482e3153a38707ae3f500064fb18740000006304ced8dbc0637bb6c098d23e305fb244762615bfe68d2f08e8c444283b052fdceba8563139d795a31e967615621e25a722ab8f726d69561d11616577c9161e262c35349194f4221627eab087b9eb961d9aa2b7f55eaff1e6a12ecca5e61be0eca176fed7dd5abe378d09ae5954229b295c689ac5023c46b0599318ebcb9a814a1af1686e46e7311d85d7a48321789225287176b11e0dbbf71f76c390015a1d1aa1d66b4cccd18f965d4068aec59a1da61f35d873c582326d56d494b9b294ab752689e86e5000415fb2a0ae33eedb4ccafccbf0a28
private def page137 : ℕ → ℕ × ℕ :=
  decodePage 37748736 65536 2304655 42073734463552 120252 126107328852 111 1814100 5 8 33 255 33554431 0x3feee5000b1fb3480000000b61bae546f1b9733cb9759892a55dd1197cebfd02838e06845acff907a56d2b93d11b3b3669ddd0fb8ad69d11117b3eaa24c18dbb6d55c41b993eec7564a6fa5489117edf6bf77f1e14823ecd9fa0c305eebcbb6f6eff79bf99e640e1c47956f303d6b2dbcd0386fd68273a9e37fc04eab424b87505ab6c1b57246e101a1ba58b4718ea8781bae546f

private def tableEntry (j : ℕ) : ℕ × ℕ :=
  if j < 8804 then
    let i := j / 64
    (if i < 69 then (if i < 34 then (if i < 17 then (if i < 8 then (if i < 4 then (if i < 2 then (if i < 1 then page0 else page1) else (if i < 3 then page2 else page3)) else (if i < 6 then (if i < 5 then page4 else page5) else (if i < 7 then page6 else page7))) else (if i < 12 then (if i < 10 then (if i < 9 then page8 else page9) else (if i < 11 then page10 else page11)) else (if i < 14 then (if i < 13 then page12 else page13) else (if i < 15 then page14 else (if i < 16 then page15 else page16))))) else (if i < 25 then (if i < 21 then (if i < 19 then (if i < 18 then page17 else page18) else (if i < 20 then page19 else page20)) else (if i < 23 then (if i < 22 then page21 else page22) else (if i < 24 then page23 else page24))) else (if i < 29 then (if i < 27 then (if i < 26 then page25 else page26) else (if i < 28 then page27 else page28)) else (if i < 31 then (if i < 30 then page29 else page30) else (if i < 32 then page31 else (if i < 33 then page32 else page33)))))) else (if i < 51 then (if i < 42 then (if i < 38 then (if i < 36 then (if i < 35 then page34 else page35) else (if i < 37 then page36 else page37)) else (if i < 40 then (if i < 39 then page38 else page39) else (if i < 41 then page40 else page41))) else (if i < 46 then (if i < 44 then (if i < 43 then page42 else page43) else (if i < 45 then page44 else page45)) else (if i < 48 then (if i < 47 then page46 else page47) else (if i < 49 then page48 else (if i < 50 then page49 else page50))))) else (if i < 60 then (if i < 55 then (if i < 53 then (if i < 52 then page51 else page52) else (if i < 54 then page53 else page54)) else (if i < 57 then (if i < 56 then page55 else page56) else (if i < 58 then page57 else (if i < 59 then page58 else page59)))) else (if i < 64 then (if i < 62 then (if i < 61 then page60 else page61) else (if i < 63 then page62 else page63)) else (if i < 66 then (if i < 65 then page64 else page65) else (if i < 67 then page66 else (if i < 68 then page67 else page68))))))) else (if i < 103 then (if i < 86 then (if i < 77 then (if i < 73 then (if i < 71 then (if i < 70 then page69 else page70) else (if i < 72 then page71 else page72)) else (if i < 75 then (if i < 74 then page73 else page74) else (if i < 76 then page75 else page76))) else (if i < 81 then (if i < 79 then (if i < 78 then page77 else page78) else (if i < 80 then page79 else page80)) else (if i < 83 then (if i < 82 then page81 else page82) else (if i < 84 then page83 else (if i < 85 then page84 else page85))))) else (if i < 94 then (if i < 90 then (if i < 88 then (if i < 87 then page86 else page87) else (if i < 89 then page88 else page89)) else (if i < 92 then (if i < 91 then page90 else page91) else (if i < 93 then page92 else page93))) else (if i < 98 then (if i < 96 then (if i < 95 then page94 else page95) else (if i < 97 then page96 else page97)) else (if i < 100 then (if i < 99 then page98 else page99) else (if i < 101 then page100 else (if i < 102 then page101 else page102)))))) else (if i < 120 then (if i < 111 then (if i < 107 then (if i < 105 then (if i < 104 then page103 else page104) else (if i < 106 then page105 else page106)) else (if i < 109 then (if i < 108 then page107 else page108) else (if i < 110 then page109 else page110))) else (if i < 115 then (if i < 113 then (if i < 112 then page111 else page112) else (if i < 114 then page113 else page114)) else (if i < 117 then (if i < 116 then page115 else page116) else (if i < 118 then page117 else (if i < 119 then page118 else page119))))) else (if i < 129 then (if i < 124 then (if i < 122 then (if i < 121 then page120 else page121) else (if i < 123 then page122 else page123)) else (if i < 126 then (if i < 125 then page124 else page125) else (if i < 127 then page126 else (if i < 128 then page127 else page128)))) else (if i < 133 then (if i < 131 then (if i < 130 then page129 else page130) else (if i < 132 then page131 else page132)) else (if i < 135 then (if i < 134 then page133 else page134) else (if i < 136 then page135 else (if i < 137 then page136 else page137)))))))) (j % 64)
  else (0,0)

private def tc (j : ℕ) := (tableEntry j).1
private def ts (j : ℕ) := (tableEntry j).2

private def dataWith (j : ℕ) (m : ℕ × ℕ) : Bool :=
  let a := edge j
  let w := 2 ^ binLevel j
  let (c,s) := m
  decide (edge (j+1) = a+w ∧ a%span+w ≤ span ∧ edge (j+1) ≤ 8192^2 ∧
          tc (j+1) = tc j+c ∧ ts (j+1) = ts j+a*c+s)

private def dataOK (j : ℕ) : Bool := dataWith j (blockMom j)

private theorem extendData {j : ℕ} (ok : dataOK j = true)
    (hc : pc (edge j) = tc j) (hs : ps (edge j) = ts j) :
    pc (edge (j+1)) = tc (j+1) ∧ ps (edge (j+1)) = ts (j+1) := by
  change decide (_ ∧ _ ∧ _ ∧ _ ∧ _) = true at ok
  obtain ⟨h₁,h₂,h₃,h₄,h₅⟩ := of_decide_eq_true ok
  obtain ⟨a,b⟩ := block_eq j h₁ h₂ h₃
  change tc (j+1) = tc j + (blockMom j).1 at h₄
  change ts (j+1) = ts j + edge j*(blockMom j).1 + (blockMom j).2 at h₅
  rw [hc] at a
  rw [hs] at b
  exact ⟨a.trans h₄.symm,b.trans h₅.symm⟩

private def last := 8803
private def previous (n : ℕ) :=
  if n < 1024 then n else
    let h := n.log2 - 9
    512*h + (n >>> h)
private def following (n : ℕ) :=
  let j := previous n
  if edge j = n then j else j+1
private def high (j : ℕ) := edge (j+1) - 1
private def below (j k : ℕ) := previous (edge j/k+1)
private def above (j k : ℕ) := following (high j/k+1)

/-- Check both rounded endpoints used to bound the argument ⌊p/k⌋. -/
private def coordinate (j k : ℕ) : Bool :=
  decide (below j k ≤ last ∧ above j k ≤ last ∧
    edge (below j k) ≤ edge j/k+1 ∧ high j/k+1 ≤ edge (above j k))

private def cl (j k : ℕ) : ℤ := tc (below j k)
private def cu (j k : ℕ) : ℤ := tc (above j k)
private def sl (j k : ℕ) : ℤ := ts (below j k)
private def su (j k : ℕ) : ℤ := ts (above j k)
private def wl (j : ℕ) : ℤ := (edge j : ℤ)*(cl j 1-cu j 11) -
  ∑ k ∈ Icc 1 10, (su j k-sl j 11)
private def wu (j : ℕ) : ℤ := (high j : ℤ)*(cu j 1-cl j 11) -
  ∑ k ∈ Icc 1 10, (sl j k-su j 11)

private def boundsOK (j : ℕ) : Bool :=
  if high j < 7 ∨ (edge j = high j ∧ ¬ (edge j).Prime) then true else
  (List.range' 1 11).all (coordinate j) &&
    decide (su j 1 - edge j < 3*wl j ∧ 2*(wu j + su j 11) ≤ sl j 1 - high j)

private theorem pc_mono : Monotone pc := by
  intro x y h
  exact sum_le_sum_of_subset (range_mono h)
private theorem ps_mono : Monotone ps := by
  intro x y h
  exact sum_le_sum_of_subset (range_mono h)

private def pcount (n : ℕ) : ℤ := pc (n+1)
private def total (n : ℕ) : ℤ := ps (n+1)
private def win (p : ℕ) : ℤ := (p : ℤ)*(pcount p-pcount (p/11)) -
  ∑ k ∈ Icc 1 10, (total (p/k)-total (p/11))

private theorem enclose {j p k : ℕ}
    (tab : ∀ i ≤ last, pc (edge i) = tc i ∧ ps (edge i) = ts i)
    (hlo : edge j ≤ p) (hhi : p ≤ high j) (ok : coordinate j k = true) :
    cl j k ≤ pcount (p/k) ∧ pcount (p/k) ≤ cu j k ∧
    sl j k ≤ total (p/k) ∧ total (p/k) ≤ su j k := by
  obtain ⟨hl,hu,bl,bu⟩ := of_decide_eq_true (show decide (_ ∧ _ ∧ _ ∧ _) = true from ok)
  obtain ⟨lc,ls⟩ := tab (below j k) hl
  obtain ⟨uc,us⟩ := tab (above j k) hu
  have mp : edge (below j k) ≤ p/k+1 := bl.trans (Nat.add_le_add_right (Nat.div_le_div_right hlo) _)
  have pm : p/k+1 ≤ edge (above j k) := (Nat.add_le_add_right (Nat.div_le_div_right hhi) _).trans bu
  unfold cl cu sl su pcount total
  rw [← lc,← uc,← ls,← us]
  exact ⟨by exact_mod_cast pc_mono mp, by exact_mod_cast pc_mono pm,
    by exact_mod_cast ps_mono mp, by exact_mod_cast ps_mono pm⟩

private theorem inBin {j p : ℕ}
    (tab : ∀ i ≤ last, pc (edge i) = tc i ∧ ps (edge i) = ts i)
    (lo : edge j ≤ p) (hi : p ≤ high j) (hp : p.Prime) (seven : 7 ≤ p)
    (ok : boundsOK j = true) :
    total p - p < 3*win p ∧ 2*(win p+total (p/11)) ≤ total p-p := by
  have active : ¬(high j < 7 ∨ (edge j = high j ∧ ¬ (edge j).Prime)) := by
    rintro (h | ⟨h,e⟩)
    · omega
    · exact e (by rwa [show edge j=p by omega])
  simp only [boundsOK,if_neg active,Bool.and_eq_true_iff,decide_eq_true_eq] at ok
  have all (k : ℕ) (lk : 1 ≤ k) (uk : k ≤ 11) := enclose tab lo hi (List.all_eq_true.mp ok.1 k
    (List.mem_range'.mpr ⟨k-1, by omega, by omega⟩))
  obtain ⟨a,b,c,d⟩ := all 1 (by decide) (by decide)
  simp only [Nat.div_one] at a b c d
  obtain ⟨e,f,g,h⟩ := all 11 (by decide) (by decide)
  have positive : 0 ≤ pcount p - pcount (p/11) := by
    apply sub_nonneg.mpr
    unfold pcount
    exact_mod_cast pc_mono (Nat.add_le_add_right (Nat.div_le_self ..) 1)
  have l : wl j ≤ win p := by
    apply sub_le_sub
    · calc
        _ ≤ (edge j : ℤ)*(pcount p-pcount (p/11)) := by
          apply mul_le_mul_of_nonneg_left (sub_le_sub a f)
          positivity
        _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast lo) positive
    · apply sum_le_sum
      intro k hk
      have hk' := mem_Icc.mp hk
      exact sub_le_sub (all k hk'.1 (by omega)).2.2.2 g
  have u : win p ≤ wu j := by
    apply sub_le_sub
    · calc
        _ ≤ (high j : ℤ)*(pcount p-pcount (p/11)) :=
          mul_le_mul_of_nonneg_right (by exact_mod_cast hi) positive
        _ ≤ _ := by
          apply mul_le_mul_of_nonneg_left (sub_le_sub b e)
          positivity
    · apply sum_le_sum
      intro k hk
      have hk' := mem_Icc.mp hk
      exact sub_le_sub (all k hk'.1 (by omega)).2.2.1 h
  have lo' : (edge j : ℤ) ≤ p := by exact_mod_cast lo
  have hi' : (p : ℤ) ≤ high j := by exact_mod_cast hi
  obtain ⟨low,up⟩ := ok.2
  omega

private theorem locate {p n : ℕ} (h : p < edge n) :
    ∃ j < n, edge j ≤ p ∧ p < edge (j+1) := by
  induction n with
  | zero => simp [edge] at h
  | succ n ih =>
    by_cases h' : p < edge n
    · obtain ⟨j,hj,lo,hi⟩ := ih h'
      exact ⟨j,by omega,lo,hi⟩
    · exact ⟨n,by omega,by omega,h⟩

private theorem finiteWindow
    (data : ∀ j < last, dataOK j = true)
    (bounds : ∀ j < last, boundsOK j = true) : OMA.R_oeis_a165660_R1.H1 := by
  have tab (j : ℕ) (hj : j ≤ last) : pc (edge j) = tc j ∧ ps (edge j) = ts j := by
    induction j with
    | zero => decide +kernel
    | succ j ih =>
      obtain ⟨hc,hs⟩ := ih (by omega)
      exact extendData (data j (by omega)) hc hs
  intro p hp hseven hend
  have hlast : 40_000_000 < edge last := by decide +kernel
  obtain ⟨j,hj,lo,hi⟩ := locate (hend.trans_lt hlast)
  have good := inBin tab lo (show p ≤ high j by unfold high; omega) hp hseven (bounds j hj)
  have count_cast (x : ℕ) : (((range (x+1)).filter Nat.Prime).card : ℤ) = pcount x := by
    rw [card_filter]
    rfl
  have sum_cast (x : ℕ) : (∑ q ∈ (range (x+1)).filter Nat.Prime, (q : ℤ)) = total x := by
    simp [sum_filter,total,ps,Nat.cast_sum]
  let window (x : ℕ) : ℤ := (x : ℤ) *
      ((((range (x+1)).filter Nat.Prime).card : ℤ) - ((range (x/11+1)).filter Nat.Prime).card) -
      ∑ k ∈ Icc 1 10, ((∑ q ∈ (range (x/k+1)).filter Nat.Prime, (q : ℤ)) -
        ∑ q ∈ (range (x/11+1)).filter Nat.Prime, (q : ℤ))
  change (∑ q ∈ (range (p+1)).filter Nat.Prime, (q : ℤ)) - p < 3*window p ∧
    2*(window p + ∑ q ∈ (range (p/11+1)).filter Nat.Prime, (q : ℤ)) ≤
      (∑ q ∈ (range (p+1)).filter Nat.Prime, (q : ℤ)) - p
  simp only [window, count_cast, sum_cast]
  exact good


private def together (j : ℕ) := dataOK j && boundsOK j
private def Covered (a b : ℕ) := ∀ j, a ≤ j → j < b → together j = true

private def inBlock (b bits j : ℕ) : Bool :=
  decide (b = edge j - edge j % span) &&
    (dataWith j (fastSmall (binLevel j) (bits >>> (edge j % span))) && boundsOK j)

private def blockOK (a z b : ℕ) : Bool :=
  (List.range' a (z-a)).all (inBlock b (mask b))

private theorem ofBlock {a z b : ℕ} (h : blockOK a z b = true) : Covered a z := by
  intro j hlo hhi
  have mem : j ∈ List.range' a (z-a) := List.mem_range'.mpr ⟨j-a,by omega,by omega⟩
  obtain ⟨hb, good⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp h j mem)
  have e : b = edge j - edge j % span := of_decide_eq_true hb
  subst b
  exact good

private theorem joinRuns {a b c : ℕ} (left : Covered a b) (right : Covered b c) : Covered a c := by
  intro j hlo hhi
  by_cases small : j < b
  · exact left j hlo small
  · exact right j (by omega) hhi

private def checkPlan (a : ℕ) : List (ℕ × ℕ) → Bool
  | [] => true
  | (z,b)::rest => blockOK a z b && checkPlan z rest

private def planEnd (a : ℕ) : List (ℕ × ℕ) → ℕ
  | [] => a
  | (z,_)::rest => planEnd z rest

private theorem ofPlan {a : ℕ} {xs : List (ℕ × ℕ)} (h : checkPlan a xs = true) :
    Covered a (planEnd a xs) := by
  induction xs generalizing a with
  | nil =>
    intro j lo hi
    change j < a at hi
    omega
  | cons p rest ih =>
    obtain ⟨z,b⟩ := p
    obtain ⟨head,more⟩ := Bool.and_eq_true_iff.mp h
    exact joinRuns (ofBlock (a := a) (z := z) (b := b) head) (ih more)

/-- Rebuild each equally spaced group of segmented-sieve checks, including its final endpoint. -/
private def shortPlan (a z : ℕ) : List (ℕ × ℕ) :=
  let n := min 4 (z-a)
  let step := (z-a)/n
  (List.range n).map (fun i ↦
    let begin := a+i*step
    (begin+step, edge begin - edge begin % span))

private theorem ofShortPlan {a z : ℕ}
    (h : (checkPlan a (shortPlan a z) && decide (planEnd a (shortPlan a z) = z)) = true) :
    Covered a z := by
  obtain ⟨checks, stop⟩ := Bool.and_eq_true_iff.mp h
  exact (of_decide_eq_true stop) ▸ ofPlan checks

set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part0 : Covered 0 512 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part512 : Covered 512 1024 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part1024 : Covered 1024 1536 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part1536 : Covered 1536 2048 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part2048 : Covered 2048 2560 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part2560 : Covered 2560 3072 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part3072 : Covered 3072 3584 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part3584 : Covered 3584 4096 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part4096 : Covered 4096 4608 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part4608 : Covered 4608 5120 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part5120 : Covered 5120 5632 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part5632 : Covered 5632 5888 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part5888 : Covered 5888 6144 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part6144 : Covered 6144 6272 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part6272 : Covered 6272 6400 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part6400 : Covered 6400 6528 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part6528 : Covered 6528 6656 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part6656 : Covered 6656 6720 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part6720 : Covered 6720 6784 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part6784 : Covered 6784 6848 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part6848 : Covered 6848 6912 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part6912 : Covered 6912 6976 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part6976 : Covered 6976 7040 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7040 : Covered 7040 7104 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7104 : Covered 7104 7168 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7168 : Covered 7168 7200 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7200 : Covered 7200 7232 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7232 : Covered 7232 7264 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7264 : Covered 7264 7296 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7296 : Covered 7296 7328 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7328 : Covered 7328 7360 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7360 : Covered 7360 7392 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7392 : Covered 7392 7424 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7424 : Covered 7424 7456 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7456 : Covered 7456 7488 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7488 : Covered 7488 7520 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7520 : Covered 7520 7552 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7552 : Covered 7552 7584 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7584 : Covered 7584 7616 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7616 : Covered 7616 7648 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7648 : Covered 7648 7680 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7680 : Covered 7680 7696 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7696 : Covered 7696 7712 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7712 : Covered 7712 7728 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7728 : Covered 7728 7744 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7744 : Covered 7744 7760 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7760 : Covered 7760 7776 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7776 : Covered 7776 7792 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7792 : Covered 7792 7808 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7808 : Covered 7808 7824 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7824 : Covered 7824 7840 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7840 : Covered 7840 7856 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7856 : Covered 7856 7872 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7872 : Covered 7872 7888 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7888 : Covered 7888 7904 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7904 : Covered 7904 7920 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7920 : Covered 7920 7936 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7936 : Covered 7936 7952 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7952 : Covered 7952 7968 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7968 : Covered 7968 7984 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part7984 : Covered 7984 8000 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8000 : Covered 8000 8016 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8016 : Covered 8016 8032 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8032 : Covered 8032 8048 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8048 : Covered 8048 8064 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8064 : Covered 8064 8080 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8080 : Covered 8080 8096 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8096 : Covered 8096 8112 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8112 : Covered 8112 8128 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8128 : Covered 8128 8144 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8144 : Covered 8144 8160 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8160 : Covered 8160 8176 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8176 : Covered 8176 8192 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8192 : Covered 8192 8200 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8200 : Covered 8200 8208 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8208 : Covered 8208 8216 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8216 : Covered 8216 8224 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8224 : Covered 8224 8232 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8232 : Covered 8232 8240 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8240 : Covered 8240 8248 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8248 : Covered 8248 8256 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8256 : Covered 8256 8264 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8264 : Covered 8264 8272 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8272 : Covered 8272 8280 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8280 : Covered 8280 8288 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8288 : Covered 8288 8296 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8296 : Covered 8296 8304 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8304 : Covered 8304 8312 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8312 : Covered 8312 8320 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8320 : Covered 8320 8328 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8328 : Covered 8328 8336 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8336 : Covered 8336 8344 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8344 : Covered 8344 8352 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8352 : Covered 8352 8360 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8360 : Covered 8360 8368 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8368 : Covered 8368 8376 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8376 : Covered 8376 8384 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8384 : Covered 8384 8392 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8392 : Covered 8392 8400 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8400 : Covered 8400 8408 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8408 : Covered 8408 8416 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8416 : Covered 8416 8424 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8424 : Covered 8424 8432 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8432 : Covered 8432 8440 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8440 : Covered 8440 8448 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8448 : Covered 8448 8456 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8456 : Covered 8456 8464 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8464 : Covered 8464 8472 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8472 : Covered 8472 8480 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8480 : Covered 8480 8488 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8488 : Covered 8488 8496 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8496 : Covered 8496 8504 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8504 : Covered 8504 8512 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8512 : Covered 8512 8520 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8520 : Covered 8520 8528 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8528 : Covered 8528 8536 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8536 : Covered 8536 8544 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8544 : Covered 8544 8552 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8552 : Covered 8552 8560 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8560 : Covered 8560 8568 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8568 : Covered 8568 8576 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8576 : Covered 8576 8584 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8584 : Covered 8584 8592 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8592 : Covered 8592 8600 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8600 : Covered 8600 8608 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8608 : Covered 8608 8616 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8616 : Covered 8616 8624 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8624 : Covered 8624 8632 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8632 : Covered 8632 8640 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8640 : Covered 8640 8648 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8648 : Covered 8648 8656 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8656 : Covered 8656 8664 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8664 : Covered 8664 8672 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8672 : Covered 8672 8680 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8680 : Covered 8680 8688 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8688 : Covered 8688 8696 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8696 : Covered 8696 8704 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8704 : Covered 8704 8708 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8708 : Covered 8708 8712 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8712 : Covered 8712 8716 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8716 : Covered 8716 8720 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8720 : Covered 8720 8724 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8724 : Covered 8724 8728 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8728 : Covered 8728 8732 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8732 : Covered 8732 8736 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8736 : Covered 8736 8740 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8740 : Covered 8740 8744 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8744 : Covered 8744 8748 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8748 : Covered 8748 8752 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8752 : Covered 8752 8756 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8756 : Covered 8756 8760 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8760 : Covered 8760 8764 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8764 : Covered 8764 8768 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8768 : Covered 8768 8772 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8772 : Covered 8772 8776 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8776 : Covered 8776 8780 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8780 : Covered 8780 8784 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8784 : Covered 8784 8788 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8788 : Covered 8788 8792 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8792 : Covered 8792 8796 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8796 : Covered 8796 8800 := ofShortPlan (by decide +kernel)
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
private theorem part8800 : Covered 8800 8803 := ofShortPlan (by decide +kernel)

private theorem span0to4096 : Covered 0 4096 :=
  (joinRuns (joinRuns (joinRuns part0 part512) (joinRuns part1024 part1536)) (joinRuns (joinRuns part2048 part2560) (joinRuns part3072 part3584)))
private theorem span4096to6528 : Covered 4096 6528 :=
  (joinRuns (joinRuns (joinRuns part4096 part4608) (joinRuns part5120 part5632)) (joinRuns (joinRuns part5888 part6144) (joinRuns part6272 part6400)))
private theorem span6528to7104 : Covered 6528 7104 :=
  (joinRuns (joinRuns (joinRuns part6528 part6656) (joinRuns part6720 part6784)) (joinRuns (joinRuns part6848 part6912) (joinRuns part6976 part7040)))
private theorem span7104to7392 : Covered 7104 7392 :=
  (joinRuns (joinRuns (joinRuns part7104 part7168) (joinRuns part7200 part7232)) (joinRuns (joinRuns part7264 part7296) (joinRuns part7328 part7360)))
private theorem span7392to7648 : Covered 7392 7648 :=
  (joinRuns (joinRuns (joinRuns part7392 part7424) (joinRuns part7456 part7488)) (joinRuns (joinRuns part7520 part7552) (joinRuns part7584 part7616)))
private theorem span7648to7792 : Covered 7648 7792 :=
  (joinRuns (joinRuns (joinRuns part7648 part7680) (joinRuns part7696 part7712)) (joinRuns (joinRuns part7728 part7744) (joinRuns part7760 part7776)))
private theorem span7792to7920 : Covered 7792 7920 :=
  (joinRuns (joinRuns (joinRuns part7792 part7808) (joinRuns part7824 part7840)) (joinRuns (joinRuns part7856 part7872) (joinRuns part7888 part7904)))
private theorem span7920to8048 : Covered 7920 8048 :=
  (joinRuns (joinRuns (joinRuns part7920 part7936) (joinRuns part7952 part7968)) (joinRuns (joinRuns part7984 part8000) (joinRuns part8016 part8032)))
private theorem span8048to8176 : Covered 8048 8176 :=
  (joinRuns (joinRuns (joinRuns part8048 part8064) (joinRuns part8080 part8096)) (joinRuns (joinRuns part8112 part8128) (joinRuns part8144 part8160)))
private theorem span8176to8248 : Covered 8176 8248 :=
  (joinRuns (joinRuns (joinRuns part8176 part8192) (joinRuns part8200 part8208)) (joinRuns (joinRuns part8216 part8224) (joinRuns part8232 part8240)))
private theorem span8248to8312 : Covered 8248 8312 :=
  (joinRuns (joinRuns (joinRuns part8248 part8256) (joinRuns part8264 part8272)) (joinRuns (joinRuns part8280 part8288) (joinRuns part8296 part8304)))
private theorem span8312to8376 : Covered 8312 8376 :=
  (joinRuns (joinRuns (joinRuns part8312 part8320) (joinRuns part8328 part8336)) (joinRuns (joinRuns part8344 part8352) (joinRuns part8360 part8368)))
private theorem span8376to8440 : Covered 8376 8440 :=
  (joinRuns (joinRuns (joinRuns part8376 part8384) (joinRuns part8392 part8400)) (joinRuns (joinRuns part8408 part8416) (joinRuns part8424 part8432)))
private theorem span8440to8504 : Covered 8440 8504 :=
  (joinRuns (joinRuns (joinRuns part8440 part8448) (joinRuns part8456 part8464)) (joinRuns (joinRuns part8472 part8480) (joinRuns part8488 part8496)))
private theorem span8504to8568 : Covered 8504 8568 :=
  (joinRuns (joinRuns (joinRuns part8504 part8512) (joinRuns part8520 part8528)) (joinRuns (joinRuns part8536 part8544) (joinRuns part8552 part8560)))
private theorem span8568to8632 : Covered 8568 8632 :=
  (joinRuns (joinRuns (joinRuns part8568 part8576) (joinRuns part8584 part8592)) (joinRuns (joinRuns part8600 part8608) (joinRuns part8616 part8624)))
private theorem span8632to8696 : Covered 8632 8696 :=
  (joinRuns (joinRuns (joinRuns part8632 part8640) (joinRuns part8648 part8656)) (joinRuns (joinRuns part8664 part8672) (joinRuns part8680 part8688)))
private theorem span8696to8732 : Covered 8696 8732 :=
  (joinRuns (joinRuns (joinRuns part8696 part8704) (joinRuns part8708 part8712)) (joinRuns (joinRuns part8716 part8720) (joinRuns part8724 part8728)))
private theorem span8732to8764 : Covered 8732 8764 :=
  (joinRuns (joinRuns (joinRuns part8732 part8736) (joinRuns part8740 part8744)) (joinRuns (joinRuns part8748 part8752) (joinRuns part8756 part8760)))
private theorem span8764to8796 : Covered 8764 8796 :=
  (joinRuns (joinRuns (joinRuns part8764 part8768) (joinRuns part8772 part8776)) (joinRuns (joinRuns part8780 part8784) (joinRuns part8788 part8792)))
private theorem span8796to8803 : Covered 8796 8803 :=
  (joinRuns part8796 part8800)
private theorem span0to8048 : Covered 0 8048 :=
  (joinRuns (joinRuns (joinRuns span0to4096 span4096to6528) (joinRuns span6528to7104 span7104to7392)) (joinRuns (joinRuns span7392to7648 span7648to7792) (joinRuns span7792to7920 span7920to8048)))
private theorem span8048to8632 : Covered 8048 8632 :=
  (joinRuns (joinRuns (joinRuns span8048to8176 span8176to8248) (joinRuns span8248to8312 span8312to8376)) (joinRuns (joinRuns span8376to8440 span8440to8504) (joinRuns span8504to8568 span8568to8632)))
private theorem span8632to8803 : Covered 8632 8803 :=
  (joinRuns (joinRuns span8632to8696 span8696to8732) (joinRuns span8732to8764 (joinRuns span8764to8796 span8796to8803)))
private theorem span0to8803 : Covered 0 8803 :=
  (joinRuns span0to8048 (joinRuns span8048to8632 span8632to8803))

private theorem checkAll : Covered 0 last := span0to8803

theorem finite_prime_windows : OMA.R_oeis_a165660_R1.H1 := by
  apply finiteWindow
  · intro j hj
    exact (Bool.and_eq_true_iff.mp (checkAll j (Nat.zero_le _) hj)).1
  · intro j hj
    exact (Bool.and_eq_true_iff.mp (checkAll j (Nat.zero_le _) hj)).2

end A165660

theorem OMA.solution : OMA.R_oeis_a165660_R1.H1 := A165660.finite_prime_windows
