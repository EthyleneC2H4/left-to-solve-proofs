import NoSingle
namespace A366724.RowTest
open Local
variable {k v x m L : ℕ} {u : ℕ → ℕ}

structure Interior (k v m L : ℕ) : Prop where
  vk : v < k
  hm : k+1 ≤ m
  gap : 3+Local.span k (k+1-v) ≤ m
  grid : Grid k m false L
  full : Local.span k k ≤ L

theorem middle (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (left : u 0 < k) (right : k < u (v+1)) : ∃ L, Interior k v m L := by
  obtain ⟨_,vk,_,hi⟩ := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at hi
  have l := hi.trans_le (start_mono left)
  have r := (start_mono right).trans (as_pos (p _ le_rfl)).2.2.1
  have path : line v x m := fun i hi ↦ (as_pos (p i hi)).1
  have ak : start k ≤ start (k+1) := start_mono (Nat.le_succ k)
  obtain ⟨g,d⟩ := crossing_gap hv hm (show v ≤ k by omega) path (by omega) r
  rw [start_step k (by omega)] at r
  exact ⟨x+(v+1)*m+(k-v)-start k,by omega,g,d,front hv hm (by omega) path l (by omega),by omega⟩

def rate (k : ℕ) := area k k+3
def tripleRate (k : ℕ) := rate (k-1)+rate k+rate (k+1)

theorem rise (h : 2 ≤ k) : start (k+1) = start k + rate k := by
  rw [start_step _ h,rate,area_eq (by omega),add_assoc]

structure Two (k v m L : ℕ) : Prop extends Interior k v m L where
  high : 69 ≤ k
  close : k+1 < 3*v
  room : (v+1)*m < tripleRate k

theorem two_of (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (h : u (v+1)=u 0+2) : ∃ L, Two (u 0+1) v m L := by
  have a := (Merged.after_70 hv hm p).2
  obtain ⟨L,g⟩ := middle hv hm p (show u 0 < u 0+1 by omega) (by omega)
  have c : u 0+1+1 < 3*v := by
    by_contra! far
    have leap {i j : ℕ} := @Cross.all_distinct v x m u hv hm p (by omega) i j
    have r := leap (show 0 < 1 by decide) (by omega)
    have s := leap (show 1 < 2 by decide) (by omega)
    have t := leap (show 2 < v+1 by omega) le_rfl
    omega
  have l := (as_pos (p 0 (by omega))).2.2.1
  rw [zero_mul,add_zero] at l
  have r := (as_pos (p _ le_rfl)).2.2.2
  rw [h,rise (by omega : 2 ≤ u 0+2)] at r
  change x+(v+1)*m < start (u 0+1+1) + rate (u 0+1+1) at r
  rw [rise (by omega : 2 ≤ u 0+1),rise (by omega : 2 ≤ u 0)] at r
  refine ⟨L,g,by omega,c,?_⟩
  rw [tripleRate,Nat.add_sub_cancel]
  omega

theorem Two.floor (e : Two k v m L) : (k+1)/3+1 ≤ v := by
  have := e.close;omega

theorem Two.guarantee {r w : ℕ} (a : Two k v m L) (mu : m ≤ r)
    (h : lowerOK (k+1) r w) : w ≤ v := by
  have cap := a.floor
  have high := a.high
  rcases of_decide_eq_true h with h|⟨hw,wk,g⟩
  · omega
  by_contra! bad
  have e := Local.span_mono k (show k+1+1-w ≤ k+1-v by omega)
  have := a.gap
  rw [Nat.add_sub_cancel,area_eq (by omega)] at g
  omega

end A366724.RowTest
#print axioms A366724.RowTest.two_of
