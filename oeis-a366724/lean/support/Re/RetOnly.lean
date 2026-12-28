import RetEight
namespace A366724.Return
open Local RowTest
variable {K v A x m y k L : ℕ}

theorem old_grid (c : Wall (k+1) v A x m)
    (hx : x < start k)
    (e : x+(v+1)*m+(k-v) = start k+L) : Grid k m false L := by
  intro y hy u md
  have hv := c.low
  have ak := c.ak
  have vk := c.va
  have hm := c.step
  obtain ⟨i,hi⟩ := (Nat.modEq_iff_dvd' u).mp md
  rw [mul_comm] at hi
  have iv := Nat.le_of_mul_le_mul_right (show i*m ≤ (v+1)*m by omega) hm
  by_cases lim : y ≤ Local.span k k
  · have step := start_step k (by omega)
    have old := c.prior (v+1-i) (by rw [Nat.sub_mul];omega)
    rw [Nat.sub_mul] at old
    exact pass_of hv (by omega) old (by simp only [orient,Bool.false_eq_true,↓reduceIte];omega)
  intro j _ lt a b
  simp only [orient,Bool.false_eq_true,↓reduceIte] at b
  exact lim (b.trans (Local.span_mono k lt)) |>.elim

/-- The grid obstruction needs only the numerical floor k+3 on the step
in this application. All indications of membership come from c.prior. -/
theorem interior_cost (c : Wall (k+1) v A x m) (ak : A < k) :
    17*k^2 < 10*m := by
  have high := c.big
  have va := c.va
  have left := c.left.trans_le (start_mono ak)
  have last := c.last
  rw [start_step k (by omega)] at last
  have bound : k+3 ≤ m := by
    by_contra! small
    have u := Nat.mul_le_mul (show v+1 ≤ k by omega) small.le
    have f := RowTest.formula (k:=k) (j:=k) (by omega)
    unfold RowTest.T at f
    have r : (Local.span k k:ℤ) ≤ (k:ℤ)*(k+3:ℤ) := by
      exact_mod_cast (show Local.span k k ≤ k*(k+3) by omega)
    have h : (100:ℤ) ≤ k := by omega
    linarith only [r,f,h,mul_le_mul_of_nonneg_right h (Int.natCast_nonneg k),
      mul_le_mul_of_nonneg_right h (sq_nonneg (k:ℤ))]
  let L := x+(v+1)*m+(k-v)-start k
  have e : x+(v+1)*m+(k-v)=start k+L := by unfold L;omega
  have g := old_grid c left e
  have h : Interior k (k-1) m L := by
    refine ⟨by omega,by omega,?_,g,by omega⟩
    rw [show k+1-(k-1)=2 by omega,show Local.span k 2=k by simp [Local.span]]
    omega
  exact Horizontal.rate_large (by omega) h

theorem adjacent {K : ℕ} (p : Wall K v A x m) : K=A+1 := by
  have ak := p.ak
  by_contra! z
  let k := K-1
  have e : K=k+1 := by unfold k;omega
  have u : A+2 ≤ K := by omega
  have high := interior_cost (k:=k) (v:=v) (A:=A) (x:=x) (m:=m) (by rwa [← e]) (by omega)
  have lo := (p.tight u).eight (p.shorter u)
  unfold k at high
  omega

theorem prior_stage (p : Old (k+1) v x m) : Wall (k+1) v k x m := by
  obtain ⟨a,g,h⟩ := p.hit (i:=0) (by simpa using p.base)
  obtain ⟨_,va,lo,hi⟩ := as_pos g
  rw [zero_mul,add_zero] at lo hi
  have q : Wall (k+1) v a x m := ⟨p,va,h,lo,hi⟩
  have eq : k=a := by have := adjacent q;omega
  subst a
  exact q

end A366724.Return
#check @A366724.Return.adjacent
#print axioms A366724.Return.adjacent
#print axioms A366724.Return.prior_stage
