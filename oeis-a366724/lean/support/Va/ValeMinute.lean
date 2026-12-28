import ValeSeal1p0
namespace A366724.Vale

def check_num (v : ℤ) (i : ℕ) := if maybe i (-v) 0 then decide ((i:ℤ)=8220*v) else true
def check_denom (n : ℕ) :=
  let v := (n:ℤ)^2
  Ark.walk (check_num v) 23 0 (Ark.select (-v) (432*v) 4300001 stored1p0)

set_option maxRecDepth 16000 in
set_option maxHeartbeats 12000000 in
theorem small_done : ∀ d : Fin 23, 1 ≤ d.val → check_denom d.val=true := by decide +kernel

theorem only {x v w : ℤ} (xp : 0 < x) (vp : 0 < v) (wp : 0 < w)
    (h : 8219*v < x) (low : x ≤ 4300000) (f : norm x (-v) 0=w^2)
    (s : ∃ d : ℤ, v=d^2) : x=8220*v := by
  obtain ⟨d,e⟩ := s
  have de : v=(d.natAbs:ℤ)^2 := by rw [Int.natCast_natAbs,sq_abs,e]
  have r : d.natAbs < 23 := by
    by_contra! u
    have y : (23:ℤ)^2 ≤ v := de ▸ pow_le_pow_left₀ (by decide) (by exact_mod_cast u) 2
    norm_num at y
    omega
  have dp : 1 ≤ d.natAbs := Int.natAbs_pos.mpr (by intro a;rw [a] at e;norm_num at e;omega)
  have t := small_done ⟨_,r⟩ dp
  simp only [check_denom,← de] at t
  obtain ⟨l,c,q⟩ := tested1p0
  have sq : norm x (-v) 0=(w.toNat:ℤ)*w.toNat := by rw [f,Int.toNat_of_nonneg wp.le,pow_two]
  have flag := survives (b:=-v) (k:=0) (x:=432*v) (j:=x.toNat) c
    (show x.toNat < 4300001 by omega) (r:=w.toNat) (by
      rw [Int.toNat_of_nonneg xp.le]
      push_cast
      rw [show 432*(-v)+1*(432*v+x)=x by ring]
      exact sq)
  rw [← q] at flag
  have a := Ark.walk_bit t (show x.toNat < 1 <<< 23 by
    rw [show 1 <<< 23=(8388608:ℕ) by decide];omega) flag
  rw [zero_add,check_num,Int.toNat_of_nonneg xp.le,actual_square sq (by omega),if_pos rfl] at a
  exact of_decide_eq_true a

end A366724.Vale
#print axioms A366724.Vale.only
