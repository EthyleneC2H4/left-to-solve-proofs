import PairProof
import PairGroup0
import PairGroup1
import PairGroup2
import PairGroup3
import PairGroup4
import PairSingle0
import PairSingle1
import PairSingle2
import PairSingle3
import PairSingle4
import PairSingle5
import PairSingle6

namespace A366724.Pair
open Contact Secant
variable {a m d p q i j : ℕ}

set_option maxRecDepth 65000 in
set_option maxHeartbeats 5000000 in
theorem finished : allClosed ratios :=
  ⟨
   ⟨rule_1_3_5_1_0,rule_1_3_5_1_1⟩,
   ⟨rule_1_4_5_1_0,rule_1_4_5_1_1⟩,
   ⟨rule_2_1_5_1_0,rule_2_1_5_1_1⟩,
   ⟨rule_2_3_5_7,rule_2_3_7_5⟩,
   ⟨rule_2_5_3_7,rule_2_5_7_3⟩,
   ⟨rule_2_7_3_11,rule_2_7_11_3⟩,
   ⟨rule_3_1_7_1_0,rule_3_1_7_1_1⟩,
   ⟨rule_3_2_5_1_0,rule_3_2_5_1_1⟩,
   ⟨rule_3_4_5_7,rule_3_4_7_5⟩,
   ⟨rule_3_5_11_1_0,rule_3_5_11_1_1⟩,
   ⟨rule_3_7_5_13,rule_3_7_13_5⟩,
   ⟨rule_3_8_7_11,rule_3_8_11_7⟩,
   ⟨rule_3_10_13_1_0,rule_3_10_13_1_1⟩,
   ⟨rule_3_11_7_17,rule_3_11_17_7⟩,
   ⟨rule_4_1_3_5,rule_4_1_5_3⟩,
   ⟨rule_4_3_7_11,rule_4_3_11_7⟩,
   ⟨rule_4_5_3_13,rule_4_5_13_3⟩,
   ⟨rule_4_7_5_11,rule_4_7_11_5⟩,
   ⟨rule_4_9_13_17,rule_4_9_17_13⟩,
   ⟨rule_4_11_5_19,rule_4_11_19_5⟩,
   ⟨rule_4_13_7_17,rule_4_13_17_7⟩,
   ⟨rule_4_15_19_23,rule_4_15_23_19⟩,
   ⟨rule_4_17_5_7,rule_4_17_7_5⟩,
   ⟨rule_5_1_5_11,rule_5_1_11_5⟩,
   ⟨rule_5_2_5_7,rule_5_2_7_5⟩,
   ⟨rule_5_3_5_13,rule_5_3_13_5⟩,
   ⟨rule_5_6_5_11,rule_5_6_11_5⟩,
   ⟨rule_5_7_5_17,rule_5_7_17_5⟩,
   ⟨rule_5_14_5_19,rule_5_14_19_5⟩,
   ⟨rule_5_19_5_29,rule_5_19_29_5⟩,
   ⟨rule_6_1_7_13,rule_6_1_13_7⟩,
   ⟨rule_6_5_11_17,rule_6_5_17_11⟩,
   ⟨rule_6_7_13_19,rule_6_7_19_13⟩,
   ⟨rule_6_11_17_23,rule_6_11_23_17⟩,
   ⟨rule_6_13_5_19,rule_6_13_19_5⟩,
   ⟨rule_6_17_23_29,rule_6_17_29_23⟩,
   ⟨rule_6_19_5_31,rule_6_19_31_5⟩,
   ⟨rule_6_25_31_37,rule_6_25_37_31⟩,
   ⟨rule_7_1_5_7,rule_7_1_7_5⟩,
   ⟨rule_7_2_3_7,rule_7_2_7_3⟩,
   ⟨rule_7_5_7_19,rule_7_5_19_7⟩,
   ⟨rule_7_10_7_17,rule_7_10_17_7⟩,
   ⟨rule_7_17_7_31,rule_7_17_31_7⟩,
   ⟨rule_8_1_3_17,rule_8_1_17_3⟩,
   ⟨rule_8_3_11_19,rule_8_3_19_11⟩,
   ⟨rule_8_5_7_13,rule_8_5_13_7⟩,
   ⟨rule_8_7_5_23,rule_8_7_23_5⟩,
   ⟨rule_8_9_5_17,rule_8_9_17_5⟩,
   ⟨rule_8_11_3_19,rule_8_11_19_3⟩,
   ⟨rule_8_13_7_29,rule_8_13_29_7⟩,
   ⟨rule_8_15_23_31,rule_8_15_31_23⟩,
   ⟨rule_8_17_5_11,rule_8_17_11_5⟩,
   ⟨rule_8_21_29_37,rule_8_21_37_29⟩,
   ⟨rule_8_23_13_31,rule_8_23_31_13⟩,
   ⟨rule_8_25_11_41,rule_8_25_41_11⟩,
   ⟨rule_8_31_13_47,rule_8_31_47_13⟩,
   ⟨rule_8_33_7_41,rule_8_33_41_7⟩,
   ⟨rule_11_1_11_23,rule_11_1_23_11⟩,
   ⟨rule_11_2_11_13,rule_11_2_13_11⟩,
   ⟨rule_11_26_11_37,rule_11_26_37_11⟩,
   ⟨rule_12_1_5_13,rule_12_1_13_5⟩,
   ⟨rule_12_5_17_29,rule_12_5_29_17⟩,
   ⟨rule_12_7_19_31,rule_12_7_31_19⟩,
   ⟨rule_12_13_5_37,rule_12_13_37_5⟩,
   ⟨rule_12_17_29_41,rule_12_17_41_29⟩,
   ⟨rule_12_19_31_43,rule_12_19_43_31⟩,
   ⟨rule_12_25_7_37,rule_12_25_37_7⟩,
   ⟨rule_12_29_41_53,rule_12_29_53_41⟩,
   ⟨rule_12_35_47_59,rule_12_35_59_47⟩,
   ⟨rule_12_37_7_61,rule_12_37_61_7⟩,
   ⟨rule_12_47_59_71,rule_12_47_71_59⟩,
   ⟨rule_12_49_61_73,rule_12_49_73_61⟩,
   ⟨rule_13_11_13_37,rule_13_11_37_13⟩,
   ⟨rule_17_7_17_41,rule_17_7_41_17⟩,
   ⟨rule_17_14_17_31,rule_17_14_31_17⟩,
   ⟨rule_19_5_19_43,rule_19_5_43_19⟩,
   ⟨rule_19_10_19_29,rule_19_10_29_19⟩,
   ⟨rule_23_1_23_47,rule_23_1_47_23⟩,
   ⟨rule_23_2_5_23,rule_23_2_23_5⟩,
   ⟨rule_24_1_5_7,rule_24_1_7_5⟩,
   ⟨rule_24_5_29_53,rule_24_5_53_29⟩,
   ⟨rule_24_13_37_61,rule_24_13_61_37⟩,
   ⟨rule_24_19_43_67,rule_24_19_67_43⟩,
   ⟨rule_24_23_47_71,rule_24_23_71_47⟩,
   ⟨rule_24_25_7_73,rule_24_25_73_7⟩,
   ⟨rule_24_35_59_83,rule_24_35_83_59⟩,
   ⟨rule_24_49_73_97,rule_24_49_97_73⟩,
   ⟨rule_24_55_79_103,rule_24_55_103_79⟩,
   ⟨rule_24_59_83_107,rule_24_59_107_83⟩,
   ⟨rule_24_65_89_113,rule_24_65_113_89⟩,
   ⟨rule_24_73_11_97,rule_24_73_97_11⟩,
   ⟨rule_24_77_5_101,rule_24_77_101_5⟩,
   ⟨rule_24_79_103_127,rule_24_79_127_103⟩,
   ⟨rule_24_83_107_131,rule_24_83_131_107⟩,
   ⟨rule_24_89_113_137,rule_24_89_137_113⟩,
   ⟨rule_24_101_5_149,rule_24_101_149_5⟩,
   ⟨rule_24_103_127_151,rule_24_103_151_127⟩,
   True.intro⟩

theorem Sources.short_ratio (e : Sources a m d p q) : short (U m d) (V m d) :=
  narrowed finished e

theorem two_primes (e : Hit a m d) (hp : p.Prime) (hq : q.Prime)
    (w : total a m d ∣ p^i*q^j) : d=m ∨ d=2*m := by
  rcases orient e hp hq w with f|f <;> exact (jumps f.short_ratio).2

theorem two_in_dates {a b c k : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b - Q a = 24*(k:ℤ)) (r : Q c - Q b = 24*(k:ℤ))
    (hp : p.Prime) (hq : q.Prime) (w : k ∣ p^i*q^j) :
    b-a=2*(c-b) ∨ b-a=3*(c-b) := by
  obtain ⟨d,m,rfl,rfl,e,rfl⟩ := recover ha ab bc l r
  have u := two_primes e hp hq w
  omega

end A366724.Pair
#check @A366724.Pair.two_in_dates
#print axioms A366724.Pair.finished
#print axioms A366724.Pair.two_primes
#print axioms A366724.Pair.two_in_dates
