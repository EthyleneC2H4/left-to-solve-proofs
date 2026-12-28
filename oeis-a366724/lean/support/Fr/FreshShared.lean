import FreshThree

namespace A366724.Fresh
open Contact Secant
variable {a m d p q r w : ℕ}

theorem after_cancel (e : Hit a m d) (hr : r.Prime) (t : ¬r ∣ raw m d)
    (v : total a m d ∣ p*q*r*w) :
    common m d^2*pack m d ∣ p*q*(24*w*V m d) := by
  have f : common m d^2*pack m d ∣ raw m d := by
    rw [(identities e).1]
    exact mul_dvd_mul (pow_dvd_pow _ (by decide : 2 ≤ 3)) (dvd_refl _)
  have co := (hr.coprime_iff_not_dvd.mpr (fun a ↦ t (a.trans f))).symm
  have b := Solution.split e
  rw [relate] at b
  apply co.dvd_of_dvd_mul_left
  refine (dvd_mul_right _ (jval a m d).natAbs).trans ((dvd_of_eq b.symm).trans ?_)
  exact (mul_dvd_mul (dvd_refl _) (mul_dvd_mul (dvd_refl _) v)).trans (dvd_of_eq (by ring))

theorem contains (e : Hit a m d) (hq : q.Prime) (hp : p.Prime) (ne : p ≠ q)
    (h : p ∣ common m d) (s : 0 < w)
    (v : common m d^2*pack m d ∣ p*q*(24*w*V m d)) :
    common m d*pack m d ≤ (V m d+2*U m d)*(24*w*V m d) := by
  let x := 24*w*V m d
  let g := common m d
  have y := Solution.vp e
  have z : 0 < x := by unfold x;positivity
  have t : 1 ≤ V m d+2*U m d := by omega
  have b : g*(g*pack m d) ∣ p*q*x := by
    rw [← mul_assoc,← sq]
    exact v
  have r : g*pack m d ∣ q*x := by
    apply Nat.dvd_of_mul_dvd_mul_left hp.pos
    rw [← mul_assoc p q x]
    exact (mul_dvd_mul h (dvd_refl _)).trans b
  have f : g*pack m d ∣ x → g*pack m d ≤ (V m d+2*U m d)*x := by
    intro a
    exact (Nat.le_of_dvd z a).trans (Nat.le_mul_of_pos_left x t)
  by_cases a : q ∣ g
  · apply f
    have k := (hp.coprime_iff_not_dvd.mpr (fun s ↦ ne
      ((Nat.prime_dvd_prime_iff_eq hp hq).mp s))).mul_dvd_of_dvd_of_dvd h a
    exact Nat.dvd_of_mul_dvd_mul_left (Nat.mul_pos hp.pos hq.pos)
      ((mul_dvd_mul k (dvd_refl _)).trans b)
  by_cases c : q ∣ pack m d
  · have l : q ≤ V m d+2*U m d := by
      rw [pack,hq.dvd_mul,hq.dvd_mul,factor,factor,one_mul] at c
      have u := e.up
      rcases c with (l|l)|l <;> have k := Nat.le_of_dvd (by positivity) l <;> omega
    exact (Nat.le_of_dvd (Nat.mul_pos hq.pos z) r).trans (Nat.mul_le_mul_right _ l)
  apply f
  exact (hq.coprime_iff_not_dvd.mpr (fun h ↦ not_or.mpr ⟨a,c⟩ (hq.dvd_mul.mp h))).symm.dvd_of_dvd_mul_left r

theorem shared (e : Hit a m d) (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q)
    (h : p ∣ common m d) (s : 0 < w)
    (v : common m d^2*pack m d ∣ p*q*(24*w*V m d)) :
    10*(m+d) < 1032*w := by
  have u := contains e hq hp ne h s v
  have l := (decomposed m d).1
  have up := e.up
  rw [pack,factor,factor,one_mul] at u
  rw [factor,one_mul] at l
  rw [← l]
  have k : common m d*(V m d+U m d)*U m d ≤ 24*w*V m d := by
    apply Nat.le_of_mul_le_mul_left _ (by positivity : 0 < V m d+2*U m d)
    linarith only [u]
  apply Nat.lt_of_mul_lt_mul_left (a:=U m d)
  linarith only [k,Nat.mul_lt_mul_of_pos_left (ratio e) s]

end A366724.Fresh
#print axioms A366724.Fresh.shared
