import ValeLocal
import ValeCases
import ValeRange

namespace A366724.Vale
open Elm

def bound : ℕ → ℕ
  | 1 => 1469900
  | 3 => 3057500
  | 4 => 3703800
  | 12 => 7704200
  | 64 => 23517600
  | 192 => 48918500
  | 256 => 59260500
  | 768 => 123266800
  | _ => 0

theorem Base.large (P : Base) : Height P (bound P.g) := by
  constructor
  · rcases P.choices with e|e|e|e|e|e|e|e <;> rw [e] <;> decide
  rcases P.choices with e|e|e|e|e|e|e|e <;> rw [e] <;> decide


theorem is_square {r a : ℤ} (p : 0 < r) (e : a^3=r^2) : ∃ n : ℕ, 0 < n ∧ a=(n:ℤ)^2 := by
  have d : a ∣ r := (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
    (by rw [← e];exact pow_dvd_pow _ (by decide))
  obtain ⟨k,rfl⟩ := d
  have h : a ≠ 0 := left_ne_zero_of_mul p.ne'
  refine ⟨k.natAbs,Int.natAbs_pos.mpr (right_ne_zero_of_mul p.ne'),?_⟩
  rw [Int.natCast_natAbs,sq_abs]
  apply mul_left_cancel₀ (pow_ne_zero 2 h)
  rw [← pow_succ,e,mul_pow]


def Reviewed := ∀ g, Cases g → Covered g (bound g) (tested g)

theorem base_verified (h : Reviewed) (P : Base) :
    ∃ a d : Elm ℤ, P.A*a=d^2 ∧ d ≠ 0 ∧ ∃ i, i < 8 ∧ ∃ v : Elm ℤ, a*delta i=v^2 := by
  obtain ⟨a,d,b,k,u,e,t⟩ := representative P.large
  refine ⟨a,d,k,u,?_⟩
  by_cases y : a.y=0 ∧ a.z=0
  · have q : a=emb a.x := Elm.ext rfl y.1 y.2
    obtain ⟨n,p,s⟩ := norm_square k u
    rw [q,Nm_emb,← sq] at s
    obtain ⟨i,_,w⟩ := is_square (by omega : (0:ℤ) < n) s
    have aa : a=emb ((i:ℤ)^2) := q.trans (congrArg emb w)
    exact ⟨0,by decide,emb (i:ℤ),by rw [aa,delta,mul_one,map_pow]⟩
  exact h _ P.choices _ _ _ (box_inside b k u t y) (must (link b))

end A366724.Vale
#print axioms A366724.Vale.Base.large
#print axioms A366724.Vale.base_verified
