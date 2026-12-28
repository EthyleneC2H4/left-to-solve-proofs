import Wide
namespace A366724.RowTest
open Local

variable {k K v m x P Q : ℕ}

theorem crossing_gap (hv : 2 ≤ v) (hm : 1 ≤ m) (vk : v ≤ k) (p : line v x m)
    (lo : x < start (k+1)) (hi : start (k+1) ≤ x+(v+1)*m) :
    k+1 ≤ m ∧ 3+Local.span k (k+1-v) ≤ m := by
  rcases eq_or_lt_of_le vk with e|e
  · subst k
    have g := (border_gap hv hm p le_rfl lo hi).1
    rw [show v+1-v=1 by omega,show Local.span v 1=0 by simp [Local.span]]
    omega
  let i := (start (k+1)-1-x)/m
  have l : i*m ≤ start (k+1)-1-x := Nat.div_mul_le_self _ _
  have u : start (k+1)-1-x < (i+1)*m := by
    rw [← Nat.div_lt_iff_lt_mul hm]; exact Nat.lt_succ_self _
  have ile : i < v+1 := Nat.lt_of_mul_lt_mul_right (by omega : i*m < (v+1)*m)
  have b := right_floor hv vk (show start (k+1) ≤ x+(i+1)*m by omega) (p _ ile)
  have a : x+i*m+(k-v) ≤ start k+Local.span k (v+1) := by
    by_cases mid : start k ≤ x+i*m
    · obtain ⟨o,eq,s⟩ := same_phase (by omega) mid (by omega) (p i ile.le)
      rcases row_rep s with ⟨f,_⟩|⟨j,r,_,_,jv,_,h⟩
      · omega
      have := Local.span_mono k (show j+1 ≤ v+1 by omega)
      omega
    have := Local.span_ge_k (k:=k) (j:=v+1) (by omega)
    omega
  have r := reflect (k:=k) (j:=v+1) (by omega)
  rw [show k+2-(v+1)=k+1-v by omega,span_step k k,show k+1-k=1 by omega,mul_one] at r
  have g := Local.span_ge_k (k:=k) (j:=k+1-v) (by omega)
  rw [Nat.succ_mul,start_step k (by omega)] at b
  omega

structure Band (K v m P Q : ℕ) : Prop where
  high : 70 ≤ K
  vk : v < K
  close : K < 3*v
  hm : K ≤ m
  gap : 3+Local.span (K-1) (K-v) ≤ m
  front : Grid K m false P
  back : Grid (K-1) m true Q
  cp : P ≤ Local.span K (K+1)
  cq : Q ≤ Local.span (K-1) K
  sum : P+Q+3=(v+1)*m+K

theorem one_band {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (h : u (v+1) = u 0+1) : ∃ P Q, Band (u (v+1)) v m P Q := by
  have high := (Merged.after_70 hv hm p).2
  have close : u (v+1) < 3*v := by
    by_contra! far
    have a := Cross.all_distinct hv hm p far (show 0 < 1 by decide) (by omega)
    have b := Cross.all_distinct hv hm p far (show 1 < v+1 by omega) le_rfl
    omega
  obtain ⟨_,vk,lo,bx⟩ := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at lo bx
  obtain ⟨_,_,hi,top⟩ := as_pos (p (v+1) le_rfl)
  rw [h] at hi top
  have path : line v x m := fun i r ↦ (as_pos (p i r)).1
  obtain ⟨g,d⟩ := crossing_gap hv hm vk path bx hi
  obtain ⟨P,Q,p1,q1,c,o,z⟩ := split hv hm vk path lo bx hi top
  rw [h]
  exact ⟨P,Q,high.trans_eq h,by omega,by omega,g,d,p1,q1,c,o,z⟩

def capacity (K : ℕ) := area K (K+1)+area (K-1) K+3-K

theorem Band.width (a : Band K v m P Q) : (v+1)*m ≤ capacity K := by
  have := a.cp
  have := a.cq
  have := a.sum
  rw [capacity,area_eq le_rfl,area_eq (by omega)]
  omega

theorem Band.floor (a : Band K v m P Q) : K/3+1 ≤ v := by
  have := a.close
  omega

end A366724.RowTest
#print axioms A366724.RowTest.one_band
