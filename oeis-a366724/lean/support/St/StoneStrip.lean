import WedgeLocus
namespace A366724.Stone
open Wedge

set_option maxRecDepth 12000 in
set_option maxHeartbeats 3500000 in
theorem large_prime : Nat.Prime 4308527017 := by norm_num

theorem strip {p g c : ℕ} (hp : p.Prime) (v : ¬p ∣ c) (f : g^2 ∣ p*c) : g^2 ∣ c := by
  have h : p.Coprime g := hp.coprime_iff_not_dvd.mpr (by
    intro a
    have y := (pow_dvd_pow_of_dvd a 2).trans f
    rw [pow_two] at y
    exact v (Nat.dvd_of_mul_dvd_mul_left hp.pos y))
  exact (h.symm.pow_left 2).dvd_of_dvd_mul_left f

theorem source {g : ℕ} (h : g^2 ∣ 2464477453724) : g ∣ 2 := by
  rw [show 2464477453724=11*(13*(4308527017*4)) by decide] at h
  have k := strip (by decide : Nat.Prime 11) (by decide : ¬11 ∣ 13*(4308527017*4)) h
  have l := strip (by decide : Nat.Prime 13) (by decide : ¬13 ∣ 4308527017*4) k
  have f := strip large_prime (by decide : ¬4308527017 ∣ 4) l
  have w : g ≤ 2 := by nlinarith [Nat.le_of_dvd (by decide) f]
  exact (show ∀ r : Fin 3, r.val^2 ∣ 4 → r.val ∣ 2 by decide) ⟨g,by omega⟩ f

theorem root_divisor {a b c n : ℕ} (v : ∀ t : ℕ, t^2 ∣ c → t ∣ n)
    (h : a^2 ∣ c*b^2) : a ∣ n*b := by
  by_cases z : b=0
  · rw [z,mul_zero];exact dvd_zero a
  let g := a.gcd b
  have p : 0 < g := Nat.gcd_pos_of_pos_right _ (Nat.pos_of_ne_zero z)
  have k : g*(a/g)=a := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have l : g*(b/g)=b := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have f : (a/g)^2 ∣ c*(b/g)^2 := by
    apply Nat.dvd_of_mul_dvd_mul_left (pow_pos p 2)
    rw [← mul_pow,k,mul_left_comm,← mul_pow,l]
    exact h
  have u := Nat.coprime_div_gcd_div_gcd p
  have r := v (a/g) (((u.pow_left 2).pow_right 2).dvd_of_dvd_mul_right f)
  have d : g*(a/g) ∣ b*n := mul_dvd_mul (Nat.gcd_dvd_right _ _) r
  rwa [k,mul_comm b] at d

theorem halve {g x : ℤ} (h : g^2 ∣ 2464477453724*x^2) : g ∣ 2*x := by
  have w := Int.natAbs_dvd_natAbs.mpr h
  rw [Int.natAbs_pow,Int.natAbs_mul,Int.natAbs_pow] at w
  apply Int.natAbs_dvd_natAbs.mp
  rw [Int.natAbs_mul]
  exact root_divisor (fun _ ↦ source) w

end A366724.Stone
#print axioms A366724.Stone.halve
