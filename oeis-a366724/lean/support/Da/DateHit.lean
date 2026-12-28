import DateRaw
namespace A366724.Dates
open Local Depot Quartic
variable {k v x y j r t o : ℕ}

theorem exact_index (pk : 2 ≤ k) (e : phase y=k)
    (l : floor24 k ≤ 24*y)
    (eq : 24*(y+delay j r)=floor24 k+24*k*col j r) (small : delay j r < k) :
    index y=col j r := by
  unfold index
  rw [e]
  have q : 0 < 24*k := by omega
  apply Nat.le_antisymm
  · apply Nat.le_of_lt_succ
    rw [Nat.div_lt_iff_lt_mul q,Nat.succ_mul (col j r),mul_comm (col j r)]
    omega
  rw [Nat.le_div_iff_mul_le q,mul_comm (col j r)]
  omega

theorem read (big : 6 ≤ k) (hv : 1 ≤ v) (close : 3*v ≤ k)
    (far : v^3 < 3*k) (room : v ≤ 2 ∨ 2048 < k)
    (p : Cross.located v x k) (e : y+v=x+1) :
    phase y=k ∧ 70 ≤ y ∧ mark v y=true := by
  have pk := p
  obtain ⟨o,ha,c,d⟩ := p
  have vo := (Cross.shifted (by omega : v < k) d).2.2
  have na : 24*(x+1)=floor24 k+24*o := by
    rw [← cast_floor (by omega : 1 ≤ k)] at c
    exact_mod_cast c
  have low : floor24 k ≤ 24*y := by omega
  have high : 70 ≤ y := by
    have := floor_order (by decide : 1 ≤ 6) big
    rw [show floor24 6=1680 by decide] at this
    omega
  have ph := within big close hv pk e low
  rcases d with h|⟨j,r,w,hj,jk,rj,_,eq,vj⟩|h
  · omega
  · have z := number hj jk r
    have shape : 24*(y+delay j r)=floor24 k+24*k*col j r := by linarith only [z,eq,vj,e,na]
    have vj' : j ≤ v := by omega
    have charge := (pay hj rj).trans_le (Nat.pow_le_pow_left vj' 3)
    have ci := exact_index ha ph low shape (by omega)
    have o1 : ordinary y=j := by
      simp only [ordinary,ph,ci,decode_group hj rj,show col j r-triangle j=r by
        unfold col;omega]
      rw [if_pos ⟨ha,hj,rj,shape⟩]
    refine ⟨ph,high,?_⟩
    rw [mark,if_neg (by omega),decide_eq_true_eq,ph,rank,if_neg (by omega),
      if_neg (by omega),o1]
    exact ⟨close,far,room,hj,vj'⟩
  omega

theorem rebuild (hk : 2 ≤ k) (hj : 1 ≤ j) (jv : j ≤ v) (vk : v < k)
    (hr : r < j) (h : 24*(y+delay j r)=floor24 k+24*k*col j r) (e : y+v=x+1) :
    Cross.located v x k := by
  let o := 1+A366724.span k j+r*(k+1-j)+(v-j)
  have z := number hj (show j < k by omega) r
  refine ⟨o,hk,?_,Or.inr (Or.inl ⟨j,r,v-j,hj,by omega,hr,by omega,rfl,by omega⟩)⟩
  have p : 24*(x+1)=floor24 k+24*o := by
    unfold o
    linarith only [z,h,e,Nat.sub_add_cancel jv]
  rw [← cast_floor (by omega : 1 ≤ k)]
  exact_mod_cast p

theorem from_mark (high : 70 ≤ y) (h : mark v y=true)
    (e : y+v=x+1) : pos v x := by
  simp only [mark,if_neg (by omega : ¬ y < 70),decide_eq_true_eq,rank,
    if_neg (by omega : ¬ y ≤ 1),if_neg (by omega : ¬(y=4 ∨ y=5 ∨ y=12))] at h
  obtain ⟨l,_,_,a,b⟩ := h
  unfold ordinary at a b
  dsimp only at a b
  split at a
  · rename_i q
    rw [if_pos q] at b
    obtain ⟨hk,hj,hr,h⟩ := q
    exact (as_pos (rebuild hk hj b (by omega) hr h e)).1
  omega

end A366724.Dates
#print axioms A366724.Dates.read
#print axioms A366724.Dates.from_mark
