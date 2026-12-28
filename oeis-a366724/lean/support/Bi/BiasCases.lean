import BiasRange
namespace A366724.Bias
open Chord

variable {q : Sector} {k d A B i s t : ℤ} {g : Bool}
def wide : Sector := ⟨68,71⟩
def common : Range := ⟨-180000,150000⟩
def one (i s : ℤ) := tighten wide i s common [(0,0)]

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 8000 in
theorem sparse : ∀ i : Fin 7, ∀ s : Fin 221,
    let a := (i.val:ℤ)-3
    let b := (s.val:ℤ)-110
    a ≠ 0 → retain (one a b) → -6 ≤ b ∧ b ≤ 32 := by decide +kernel

theorem short (p : Within q k d) (qh : q.h ≤ 71)
    (lo : low g*k^2-120*d^2 ≤ 10*B) (hi : 10*B ≤ high g*k^2-120*d^2)
    (orig : ∃ r, evaluate k d A B 0 0 r)
    (a : evaluate k d A B i s t) (nz : i ≠ 0) (ip : |i| ≤ 3) (sp : |s| ≤ 110) :
    -6 ≤ s ∧ s ≤ 32 := by
  have kp := p.large
  have dom : Within wide k d := by
    have x := (mul_le_mul_of_nonneg_right p.l0 (by omega : 0 ≤ k)).trans p.low
    have y := p.high.trans (mul_le_mul_of_nonneg_right qh (by omega : 0 ≤ k))
    exact ⟨by decide,by decide,by decide,kp,x,y⟩
  have ra := start dom lo hi
  have ok : allows common (theta B d) := by
    cases g <;> norm_num [allows,initial,anchor,low,high,wide,common] at ra ⊢ <;> omega
  have f : allows (one i s) (theta B d) :=
    tight dom ok a (by simp [orig])
  have ix := abs_le.mp ip
  have sx := abs_le.mp sp
  have z := sparse ⟨(i+3).toNat,by omega⟩ ⟨(s+110).toNat,by omega⟩
  dsimp only at z
  rw [show ((i+3).toNat:ℤ)-3=i by omega,show ((s+110).toNat:ℤ)-110=s by omega] at z
  exact z nz (decide_eq_true (f.1.trans f.2))

end A366724.Bias
#print axioms A366724.Bias.short
