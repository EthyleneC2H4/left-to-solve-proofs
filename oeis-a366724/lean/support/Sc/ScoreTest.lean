import ScoreHigh
namespace A366724.Fiber
open OMA.R_oeis_a366724_R2
variable {b c : ℕ}

theorem size_of_root (bp : 10^9990 < b) (h : Y b=2*c+1) :
    (residual b c).natAbs ≤ 10^5*b^3 := by
  have bounds := cone_of_root bp h
  have sz := bounds.limits
  have y : (2*c+1)^4 ≤ 2*(2*b+1)^4 ∧ 2*(2*b+1)^4 < (2*c+2)^4 := by
    have w := between (2*b+1)
    change Y b^4 ≤ _ ∧ _ < (Y b+1)^4 at w
    rw [h] at w
    exact w
  have e : 16*residual b c =
      (2*(c:ℤ)+1)^4-2*(2*(b:ℤ)+1)^4+58*(2*(2*(b:ℤ)+1)^2-(2*(c:ℤ)+1)^2)+
      768*((2*(c:ℤ)+1)-2*(2*(b:ℤ)+1))+2247 := by
    unfold residual rhs;ring
  have u : (2*(c:ℤ)+1)^4 ≤ 2*(2*(b:ℤ)+1)^4 := by exact_mod_cast y.1
  have v : 2*(2*(b:ℤ)+1)^4 < (2*(c:ℤ)+2)^4 := by exact_mod_cast y.2
  have d : (c:ℤ) ≤ 2*b := by omega
  have a := pow_le_pow_left₀ (Int.natCast_nonneg c) d 2
  have q := pow_le_pow_left₀ (Int.natCast_nonneg c) d 3
  have t : (1:ℤ) ≤ b := by omega
  have m := pow_le_pow_right₀ t (by decide : 2 ≤ 3)
  have r := pow_le_pow_right₀ t (by decide : 1 ≤ 3)
  apply Int.ofNat_le.mp
  rw [Int.natCast_natAbs,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Nat.cast_pow,abs_le]
  constructor <;>
    linarith only [a,q,t,m,r,e,u,v,d,Int.natCast_nonneg c,sq_nonneg (c:ℤ),
      pow_nonneg (Int.natCast_nonneg c) 3,sq_nonneg (b:ℤ)]

theorem test_to_zero (bp : 10^9990 < b) (h : Y b=2*c+1)
    (big : b^10 < (score b c)^3) : 24+poly c=2*poly b := by
  have bounds := cone_of_root bp h
  have e : (rawA b c:ℤ) = 164*(b:ℤ)-110*((c:ℤ)+1) := by
    have f := bounds.cr
    have p := bounds.bh
    unfold rgt denom at f
    unfold M at p
    unfold rawA
    norm_num at f p
    omega
  have z : residual b c=0 := by
    by_contra nz
    have rp : 0 < (residual b c).natAbs := Int.natAbs_pos.mpr nz
    have cap : score b c ≤ 10^18*b^3 := by
      apply (Nat.le_of_dvd (by positivity) (score_div e)).trans
      have t := Nat.mul_le_mul (by decide : 18301250*51250 ≤ 10^13)
        (size_of_root bp h)
      rwa [← mul_assoc,← pow_add] at t
    have x := Nat.pow_le_pow_left cap 3
    rw [mul_pow,← pow_mul b] at x
    have k : ((10:ℕ)^18)^3 < b := lt_trans
      (by decide +kernel : ((10:ℕ)^18)^3 < 10^9990) bp
    have f := Nat.mul_le_mul_right (b^(3*3)) k.le
    rw [← pow_succ'] at f
    exact big.not_ge (x.trans f)
  unfold residual rhs at z
  unfold poly
  linear_combination z

theorem detects (hb : 10 ≤ b) (odd : Y b%2=1) :
    24+poly (Y b/2)=2*poly b ↔
    10^9990 < b ∧ b^10 < (score b (Y b/2))^3 := by
  constructor
  · intro e
    have t := candidate hb odd e
    exact ⟨t.large,large_score t⟩
  exact fun g ↦ test_to_zero g.1 (by omega) g.2

def fires (b : ℕ) : Bool :=
  decide (10^9990 < b ∧ Y b%2=1 ∧ b^10 < (score b (Y b/2))^3)

theorem equivalent : H1 ↔ ∀ b, fires b=false := by
  change (∀ b, 10 ≤ b → Y b%2=1 → 24+poly (Y b/2) ≠ 2*poly b) ↔ _
  constructor
  · intro h b
    rw [fires,decide_eq_false_iff_not]
    rintro ⟨large,odd,t⟩
    have hb : 10 ≤ b := le_trans (by decide +kernel : (10:ℕ) ≤ 10^9990) large.le
    exact h b hb odd ((detects hb odd).mpr ⟨large,t⟩)
  intro h b hb odd e
  have f := (detects hb odd).mp e
  have q := h b
  rw [fires,decide_eq_false_iff_not] at q
  exact q ⟨f.1,odd,f.2⟩

theorem score_finish (g : ∀ b, fires b=false) (h : H2) (t : H3) :
    type_of% @OMA.S_oeis_a366724.main :=
  OMA.R_oeis_a366724_R2.main (equivalent.mpr g) h t

end A366724.Fiber
#check @A366724.Fiber.detects
#check @A366724.Fiber.equivalent
#check @A366724.Fiber.score_finish
#print axioms A366724.Fiber.detects
#print axioms A366724.Fiber.equivalent
#print axioms A366724.Fiber.score_finish
