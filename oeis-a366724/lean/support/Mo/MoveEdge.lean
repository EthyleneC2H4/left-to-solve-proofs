import MoveLane
import CheckedTree

namespace A366724.Moving
variable {a h l d t k m : ℕ}

structure Actual (a h l : ℕ) : Prop where
  ha : 1 ≤ a
  hh : 1 ≤ h
  hl : 1 ≤ l
  eq : P a + P (a+h+l) = 2*P (a+h)

namespace Actual
variable (e : Actual a h l)
include e

theorem fall : l < h := Quartic.descending_jump e.ha e.hh e.hl
  (by change P (a+h)-P a=P (a+h+l)-P (a+h); linarith only [e.eq])

theorem at_gap : Case a h (h+l) (h-l) := by
  have t := e.fall
  have hl := e.hl
  refine ⟨e.ha,e.hh,by omega,by omega,by omega,by omega,translate ?_⟩
  linarith only [e.eq]

theorem all_lanes : Rigid a l (h-l) := by
  have t := e.fall
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le t.le
  rw [Nat.add_sub_cancel_left]
  apply rigid
  · simpa using e.at_gap
  exact Quartic.short_jump_lower e.ha (by omega) e.hl
    (by change P (a+(l+d))-P a=P (a+(l+d)+l)-P (a+(l+d));linarith only [e.eq])

theorem bounds :
    h ≤ (10*a)^17 * (h.gcd l)^7 ∧ (h.gcd l)^2 ≤ 82*a^3*h := by
  simpa only [add_comm h l,Nat.gcd_add_self_right] using e.at_gap.two_sides

theorem tall (s : (2*a+1)^2 ≤ 2*(a+h)+1) :
    a ≤ h ∧ (10:ℤ)^2320 < 2*((a+h:ℕ):ℤ)+1 := by
  have ha := e.ha
  have hh := e.hh
  have hl := e.hl
  refine ⟨by nlinarith only [s,ha,Nat.zero_le (a^2)],?_⟩
  by_contra! bad
  exact TailEight.ordinary (a:=a) (b:=a+h) (c:=a+h+l) ha (by omega) (by omega) bad s e.eq

theorem primitive (s : (2*a+1)^2 ≤ 2*(a+h)+1) :
    10^2302 < a^17*(h.gcd l)^7 := by
  obtain ⟨ah,w⟩ := e.tall s
  simpa only [add_comm h l,Nat.gcd_add_self_right] using origin e.at_gap ah w

theorem lane (s : (2*a+1)^2 ≤ 2*(a+h)+1) (t0 : 1 ≤ t) (t1 : t ≤ 2)
    (mp : 1 ≤ m) (lump : Lump (t*l+k*(h-l)) m) : 10^2286 < a^38*m^7 := by
  obtain ⟨ah,w⟩ := e.tall s
  have sum : l+(h-l)=h := Nat.add_sub_of_le e.fall.le
  exact e.all_lanes.cost (by rwa [sum]) (by rwa [sum]) t0 t1 mp lump

theorem edges (s : (2*a+1)^2 ≤ 2*(a+h)+1) (mp : 1 ≤ m)
    (lump : Lump l m ∨ Lump h m ∨ Lump (h+l) m) : 10^2286 < a^38*m^7 := by
  obtain ⟨ah,w⟩ := e.tall s
  have sum : l+(h-l)=h := Nat.add_sub_of_le e.fall.le
  exact e.all_lanes.mainParts (by rwa [sum]) (by rwa [sum]) mp (by rwa [sum])

theorem blocks (s : (2*a+1)^2 ≤ 2*(a+h)+1) (low : a ≤ 10^60) :
    ¬(Lump l 1 ∨ Lump h 1 ∨ Lump (h+l) 1) := by
  intro v
  exact (e.edges s le_rfl v).not_ge
    ((Nat.mul_le_mul_right _ (Nat.pow_le_pow_left low 38)).trans (by decide +kernel))

theorem coprime (s : (2*a+1)^2 ≤ 2*(a+h)+1) (low : a ≤ 10^135) :
    ¬ h.Coprime l := by
  intro v
  have w := e.primitive s
  rw [v.gcd_eq_one] at w
  exact w.not_ge ((Nat.mul_le_mul_right _ (Nat.pow_le_pow_left low 17)).trans
    (by decide +kernel))

end Actual
end A366724.Moving
#check @A366724.Moving.Actual.blocks
#print axioms A366724.Moving.Actual.edges
#print axioms A366724.Moving.Actual.coprime
#print axioms A366724.Moving.Actual.blocks
