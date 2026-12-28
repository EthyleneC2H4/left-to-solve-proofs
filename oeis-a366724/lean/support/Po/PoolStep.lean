import NoTwo

namespace A366724.Pool
open Local RowTest

variable {k v m L x : ℕ} {u : ℕ → ℕ}

theorem step_floor (a : Interior k v m L) (high : 69 ≤ k) : k^2 < 2*m := by
  rcases lt_or_ge k 500 with b|b
  · by_contra! small
    have large := a.gap
    have vk := a.vk
    have e := Local.span_mono k (show 2 ≤ k+1-v by omega)
    rw [show Local.span k 2=k by simp [Local.span]] at e
    have aux : (k-1+1)*m < tripleRate k := by
      rw [Nat.sub_add_cancel (by omega : 1 ≤ k)]
      have f := triple_form (by omega : 3 ≤ k)
      have p : (69:ℤ) ≤ k := by omega
      have q : 2*(m:ℤ) ≤ (k:ℤ)^2 := by exact_mod_cast small
      have r := mul_le_mul_of_nonneg_right p (Int.natCast_nonneg k)
      have u := mul_le_mul_of_nonneg_left q (Int.natCast_nonneg k)
      exact_mod_cast (show (k:ℤ)*m < tripleRate k by linarith only [f,p,r,u])
    have t : Two k (k-1) m L := by
      refine ⟨⟨by omega,a.hm,?_,a.grid,a.full⟩,high,by omega,aux⟩
      rw [show k+1-(k-1)=2 by omega,show Local.span k 2=k by simp [Local.span]]
      omega
    exact (short69.glue (short89.glue short300) high b t).elim
  have h := strong a b
  omega

theorem all_steps (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    (u (v+1)-1)^2 < 2*m := by
  have high := (Merged.after_70 hv hm p).2
  have two := RowTest.multi hv hm p
  obtain ⟨L,g⟩ := middle hv hm p (show u 0 < u (v+1)-1 by omega) (by omega)
  exact step_floor g (by omega)

theorem start_ge (k : ℕ) (hk : 2 ≤ k) : k ≤ start k := by
  induction k,hk using Nat.le_induction with
  | base => exact le_rfl
  | succ n h ih => rw [start_step n h];omega

theorem lift_slot {o : ℕ} (s : slot k o v) :
    slot k (o+(k-v)) k := by
  rcases s with ⟨z,e⟩|⟨j,r,w,hj,jk,rj,jw,eq,ve⟩|⟨z,e⟩
  · exact Or.inl ⟨by omega,rfl⟩
  · exact Or.inr (Or.inl ⟨j,r,k-j,hj,jk,rj,by omega,by omega,by omega⟩)
  exact Or.inr (Or.inr ⟨by omega,rfl⟩)

end A366724.Pool
#print axioms A366724.Pool.all_steps
#print axioms A366724.Pool.lift_slot
