import QuadTable
import QuadScale

namespace A366724.Planes
variable {s D a b c : ℤ}

def idx (x : F) : Fin 13 := ⟨x.val,ZMod.val_lt x⟩

theorem idx_eq (x : F) : ((idx x).val:F)=x := ZMod.natCast_zmod_val x

theorem against {s a b c : F} {t : ℕ} (h : miss s a b c t)
    (e : ∃ z : F, rootPoly (slice s 1 a b c 1 0 (t/13:ℕ) (t%13:ℕ)) z=0) : False := by
  obtain ⟨z,r⟩ := e
  exact h (idx z) (by rwa [idx_eq])

theorem pivot (h : Splits 1 D a b c) (dp : (D:F) ≠ 0) :
    (a:F)= -D ∧ (b:F)=2*D ∧ (c:F)=0 := by
  let i := (a/D:F)
  let j := (b/D:F)
  let k := (c/D:F)
  rcases exceptional (idx i) (idx j) (idx k) with ⟨u,v,w⟩|fail
  · have x : i= -1 := by rw [← idx_eq i,u];decide
    have y : j=2 := by rw [← idx_eq j,v];decide
    have z : k=0 := by rw [← idx_eq k,w];decide
    unfold i at x
    unfold j at y
    unfold k at z
    rw [div_eq_iff dp] at x y z
    simpa using And.intro x (And.intro y z)
  rw [idx_eq,idx_eq,idx_eq] at fail
  apply (against fail _).elim
  simpa only [Int.cast_one] using h.monic dp
    ((pick deck ((idx i).val+13*(idx j).val+169*(idx k).val))/13)
    ((pick deck ((idx i).val+13*(idx j).val+169*(idx k).val))%13)

theorem no_middle (h : Splits (-2) D a b c) (dp : (D:F) ≠ 0)
    (af : (a:F)=0) (bf : (b:F)=0) : False := by
  let k := (c/D:F)
  have f := mid_exclude (idx k)
  rw [idx_eq] at f
  apply against f
  simpa only [Int.cast_neg,Int.cast_ofNat,af,bf,zero_div] using h.monic dp
    ((pick belt (idx k).val)/13) ((pick belt (idx k).val)%13)

end A366724.Planes
#print axioms A366724.Planes.pivot
#print axioms A366724.Planes.no_middle
