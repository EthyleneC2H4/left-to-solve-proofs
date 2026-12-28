import FullLow
import ThirdStride
namespace A366724.RowTest
open Local

variable {k j t s m y L p : ℕ}

theorem slide (jt : j ≤ t) (tk : 2*t+p ≤ k+1) :
    Local.span k t+Local.span k (j+p) ≤ Local.span k j+Local.span k (t+p) := by
  induction t,jt using Nat.le_induction with
  | base => exact le_rfl
  | succ t le ih =>
    specialize ih (by omega)
    have w := wider (show t ≤ t+p by omega) (show t+(t+p) ≤ k+1 by omega)
    unfold width at w
    rw [show t.succ+p=t+p+1 by omega,span_step k t,span_step k (t+p)]
    omega

theorem three_at (g : Grid k m false L) (full : Local.span k k ≤ L)
    (hj : 2 ≤ j) (jk : j+6 < k) (md : y ≡ L [MOD m])
    (a : y ≤ Local.span k (j+1)) (b : Local.span k (j+6) ≤ y+2*m)
    (pace : ∀ i, j ≤ i → i ≤ j+4 → Local.span k i+m ≤ Local.span k (i+3))
    (no : stop3 k false j 3 m) : False := by
  have e0 := pace j le_rfl (by omega)
  have e1 := pace (j+1) (by omega) (by omega)
  have e3 := pace (j+3) (by omega) (by omega)
  have e4 := pace (j+4) (by omega) le_rfl
  rw [show j+1+3=j+3+1 by omega] at e1
  rw [show j+3+3=j+6 by omega] at e3
  rw [show j+4+3=j+6+1 by omega,show j+4=j+3+1 by omega] at e4
  have cr (z : ℕ) (r : z < k) := (Local.span_mono k (show z+1 ≤ k by omega)).trans full
  have r := mark g hj (by omega) md (by omega) a (cr _ (by omega))
  have s := mark g (show 2 ≤ j+3 by omega) (by omega) (keep (dvd_refl m) md 1)
    (by omega) (by omega) (cr _ (by omega))
  have t := mark g (show 2 ≤ j+6 by omega) jk (keep (dvd_refl m) md 2)
    b (by omega) (cr _ jk)
  exact trio (by omega) (by omega) r s t no

theorem Interior.high_step {v : ℕ} (e : Interior k v m L) (large : 500 ≤ k)
    (bot : 49*k^2 ≤ 100*m) (cap : 20*m ≤ 11*k^2) : False := by
  obtain ⟨j,c,d,w,z⟩ := place_three large bot cap
  have hm := e.hm
  have full := e.full
  have g := e.grid
  have a := (Local.span_mono k (show j ≤ k by omega)).trans full
  obtain ⟨y,lo,hi,co⟩ := next_hit (by omega : 1 ≤ m) a
  obtain ⟨s,js,sj,left,right⟩ : ∃ s, j ≤ s ∧ s ≤ j+2 ∧
      Local.span k s ≤ y ∧ y ≤ Local.span k (s+1) := by
    rcases le_or_gt y (Local.span k (j+1)) with r|r
    · exact ⟨j,le_rfl,by omega,lo,r⟩
    rcases le_or_gt y (Local.span k (j+2)) with t|t
    · exact ⟨j+1,by omega,by omega,r.le,t⟩
    exact ⟨j+2,by omega,le_rfl,t.le,show y ≤ Local.span k (j+3) by omega⟩
  have pace (i : ℕ) (l : j ≤ i) (h : i ≤ j+11) :
      Local.span k i+m ≤ Local.span k (i+3) := by
    have := slide l (show 2*i+3 ≤ k+1 by omega)
    omega
  rcases le_or_gt (Local.span k (s+6)) (y+2*m) with b|b
  · exact three_at g full (by omega) (by omega) co right b
      (fun i l h ↦ pace i (by omega) (by omega))
      (gap_three large (by omega) (by omega) bot cap)
  have close : Local.span k (s+11) ≤ Local.span k s+4*m := by
    have t := slide sj (show 2*(j+2)+11 ≤ k+1 by omega)
    rw [show j+2+11=j+13 by omega] at t
    omega
  refine three_at g full (show 2 ≤ s+5 by omega) (by omega) (keep (dvd_refl m) co 2)
    ?_ ?_ (fun i l h ↦ pace i (by omega) (by omega))
    (gap_three large (by omega) (by omega) bot cap)
  · exact b.le
  · rw [show s+5+6=s+11 by omega];omega

theorem strong {v : ℕ} (e : Interior k v m L) (large : 500 ≤ k) : 11*k^2 < 20*m := by
  by_contra! top
  rcases le_or_gt (100*m) (49*k^2) with c|c
  · exact e.low_step large c
  exact e.high_step large c.le top

theorem Two.large {v : ℕ} (e : Two k v m L) (big : 500 ≤ k) : False :=
  (strong e.toInterior big).not_ge (e.slope big)

end A366724.RowTest
#print axioms A366724.RowTest.strong
#print axioms A366724.RowTest.Two.large
