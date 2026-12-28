import NetData
import TwinTop
import NoTwo

namespace A366724.Inner
open Local Arc
variable {v K x m A : ℕ} {u : ℕ → ℕ}

theorem path_cap (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (near : K ≤ 16*v) (lo : 100 ≤ K) :
    Run K v x m ∧ K+4 ≤ 2*v := by
  obtain ⟨_,va,l,r⟩ := as_pos (p 0 (by omega))
  obtain ⟨_,vk,a,b⟩ := as_pos (p (v+1) le_rfl)
  have two := RowTest.multi hv hm p
  have z := (Rigid.dichotomy hv hm p).resolve_right (by omega)
  rw [← e] at vk a b two z
  have v0 : K+4 ≤ 2*v := by
    by_contra! bad
    have w := Nat.pow_le_pow_left bad.le 2
    have t := Nat.pow_le_pow_left (show 8*(K+4) ≤ 9*(K-7) by omega) 2
    linarith only [w,t,z,Nat.zero_le (v^2)]
  have t := TwoArc.total2 (r:=K-v) (K:=K) (v:=v) (by omega)
    (by omega) (by omega) (Rigid.ends hv hm p e).2
  exact ⟨⟨hv,by omega,vk,t,a,b,fun i h ↦ (as_pos (p i h)).1⟩,v0⟩

end A366724.Inner
#print axioms A366724.Inner.path_cap
