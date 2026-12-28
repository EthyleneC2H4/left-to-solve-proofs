import BayDual
import BayEight

/-! Consequences of the descent classes at a varying prime. -/
namespace A366724.Bay
open Elm

def Rule {p : ℕ} [Fact p.Prime] (i : ℕ) (N L : ZMod p) (r t : ℤ) :=
  ((L=0 → N ≠ 0 → Residue (mark p r t i)) ∧
    Residue ((N-L*r)*L*mark p r t i))

structure Admitted (x m : ℤ) (i : ℕ) : Prop where
  eq : plane x m=0
  small : i < 4
  three : (3:ℤ) ∣ x ↔ i=0 ∨ i=3
  parity : (4:ℤ) ∣ x ↔ i=0 ∨ i=3
  test : ∀ (p : ℕ) [Fact p.Prime], Disc p → ∀ r t : ℤ, Chart p r t →
    Rule i ((num x m:ℤ):ZMod p) ((den x m:ℤ):ZMod p) r t

variable {p : ℕ} [Fact p.Prime] {i : ℕ} {P : Base} {r t x m : ℤ}

theorem weighted (u : Matches P i) (e : Chart p r t) (d : Disc p)
    {N L : ZMod p} (a : L*P.u=N*P.v) : Rule i N L r t := by
  constructor
  · intro z y
    have k := (mul_eq_zero.mp (show N*(P.v:ZMod p)=0 by rw [← a,z,zero_mul])).resolve_left y
    exact u.at_infinity e d k
  by_cases w : (P.v:ZMod p)=0
  · have k := (mul_eq_zero.mp (show L*(P.u:ZMod p)=0 by rw [a,w,mul_zero])).resolve_right (P.nonvanish w)
    exact ⟨0,by rw [k];ring⟩
  obtain ⟨f,g⟩ := P.square
  have h : Residue (P.v:ZMod p) := ⟨f,by rw [g,Int.cast_pow]⟩
  apply Residue.cancel w h
  have y := (show Residue (L^2) from ⟨_,rfl⟩).mul (u.first e d)
  convert y using 1
  linear_combination -L*mark p r t i*a

theorem admitted (h : Reviewed) (f : plane x m=0) (v : den x m ≠ 0) :
    ∃ i, Admitted x m i := by
  obtain ⟨P,k⟩ := transfer f v
  obtain ⟨j,g⟩ := choose_class h P
  have a : den x m*P.u=num x m*P.v := by
    rw [← shift_eq] at k
    linear_combination k
  have u := g.1
  unfold Kind at u
  have b : (3:ℤ) ∣ x ↔ j=0 ∨ j=3 := by
    have y := triple k
    omega
  refine ⟨j,f,by omega,b,(all_integers h f).symm.trans b,?_⟩
  intro p hp d r t e
  exact weighted g e d (by rw [← Int.cast_mul,← Int.cast_mul,a])

end A366724.Bay
#print axioms A366724.Bay.admitted
