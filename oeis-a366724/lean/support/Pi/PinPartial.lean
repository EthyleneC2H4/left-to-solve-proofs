import PinClose
import PinUp82
import PinUp132
import PinUp182
import PinUp232
import Link600
namespace A366724.Pin
open Local

theorem first200 : Band true 82 282 := joinB (joinB batchUp82 batchUp132)
  (joinB batchUp182 batchUp232)

theorem left (r : Band true 282 596) : After600.Early := by
  intro v x m u hv hm _ p _ _ l h near _ _ a b _
  obtain ⟨k,k0,k1,fail⟩ := require_up (by omega) (by omega) p rfl near l h a b
  exact fail (joinB first200 r k k0 k1)

theorem shrink {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) : 16*v < u (v+1) ∨
      286 ≤ u (v+1) ∧ u (v+1) < 600 := by
  rcases lt_or_ge (16*v) (u (v+1)) with h|h
  · exact Or.inl h
  have hi := Exact600.terminal hv hm p h
  have lo := (Link100.after100 hv hm p).1
  refine Or.inr ⟨?_,hi⟩
  have e := RowTest.three hv hm p
  have f := Pool.all_steps hv hm p
  obtain ⟨w,g⟩ := A366724.Inner.path_cap hv hm p rfl h lo
  obtain ⟨_,va,l0,r0⟩ := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at l0 r0
  have gap := gap_fit (show v < u (v+1) by omega) (Rigid.ends hv hm p rfl).1
  obtain ⟨L,inK⟩ := RowTest.middle hv hm p (show u 0 < u (v+1)-1 by omega) (by omega)
  have hstep := flat_block (by omega) inK f (batchFlatFull _ (by omega) (by omega))
  have hsites := sites lo hi g gap (bar_limit w hm lo hi g) l0 w.top hstep
  obtain ⟨k,n,l,j,kk,b⟩ := dispatch hi hm hsites
  have pts (i : ℕ) (lt : x+i*m < start (u (v+1))) : pos v (x+i*m) := by
    have y := Nat.le_of_mul_le_mul_right
      (show i*m ≤ (v+1)*m by have := w.last;omega) hm
    exact (as_pos (p _ y)).1
  by_contra! bad
  exact vertical l (by omega) (by omega) b hm
    (r0.trans_le (start_mono (by omega))) kk pts (first200 _ l (by omega))

end A366724.Pin
#print axioms A366724.Pin.first200
#print axioms A366724.Pin.left
#print axioms A366724.Pin.shrink
