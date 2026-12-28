import PinPartial
import FenceUse
namespace A366724.Pin
open Local

theorem advance {B : ℕ} (z : Band true 82 B) {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) : 16*v < u (v+1) ∨
      B+4 ≤ u (v+1) ∧ u (v+1) < 600 := by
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
    (r0.trans_le (start_mono (by omega))) kk pts (z _ l (by omega))


end A366724.Pin

namespace A366724.Fence
open Local Depot Quartic
variable {N B t v m x : ℕ} {u : ℕ → ℕ}

theorem ones (hn : 100 ≤ N) (a : Safe 100 N)
    (low : start 100 ≤ t) (high : t < start N) (hm : 1 ≤ m)
    (e : ∀ i < 1+2, i*m ≤ t ∧ pos 1 (t-i*m)) : False := by
  obtain ⟨K,b,w⟩ := pair_one t m e
  have ge : 100 ≤ K := by
    by_contra! bad
    have f := w.final.hi.trans (ceil_order (by decide : 1 ≤ 1) w.final.level (show K ≤ 99 by omega))
    rw [show start 100=4244921 by decide +kernel] at low
    norm_num [ceil24,floor24,width24] at f
    omega
  have top : K < N := by
    by_contra! bad
    have f := (floor_order (show 1 ≤ N by omega) bad).trans w.final.lo
    have g := cast_floor (show 1 ≤ N by omega)
    rw [start_agree (by omega)] at g
    omega
  have blt : b < K := by
    by_contra! bad
    have g := w.final.hi
    rw [ceil24,width24,if_pos rfl,if_neg (by omega : K ≠ 1)] at g
    have h := (floor_order w.final.level bad).trans w.prev.lo
    have mt := (e 1 (by decide)).1
    omega
  exact exclude le_rfl w blt (by omega) (a K ge top)

theorem restricted (a : Safe 100 N) (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (far : 16*v < u (v+1)) : N ≤ u (v+1) := by
  by_contra! h
  have b := Cross.all_distinct hv hm p (by omega) (show v < v+1 by omega) le_rfl
  have w := a _ (Link100.after100 hv hm p).1 h
  exact exclude (by omega) (endings hv p) b far w

theorem complete (hn : 100 ≤ N) (a : Safe 100 N)
    (z : Pin.Band true 82 B) (cap : N ≤ B+4 ∨ 596 ≤ B) :
    passes N=true := by
  apply (remaining_iff (by omega : 2 ≤ N)).mp
  intro t v m low high posv hm p
  rcases lt_or_ge t (start 100) with before|after
  · exact Depot.remaining t v m low before posv hm p
  rcases eq_or_lt_of_le posv with eq|hv
  · subst v;exact ones hn a after high hm p
  obtain ⟨x,u,eq,h⟩ := extract_path hv p
  have last := (as_pos (h _ le_rfl)).2.2.1
  have lt : u (v+1) < N := by
    by_contra! ge
    have := start_mono ge
    omega
  rcases Pin.advance z hv hm h with f|f
  · exact lt.not_ge (restricted a hv hm h f)
  omega

end A366724.Fence
#print axioms A366724.Pin.advance
#print axioms A366724.Fence.ones
#print axioms A366724.Fence.restricted
#print axioms A366724.Fence.complete
