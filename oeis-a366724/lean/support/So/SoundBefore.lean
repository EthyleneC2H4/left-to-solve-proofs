import CoreEight
namespace A366724.Restore
open Local RowTest
variable {K v A x m y k L : ℕ}

theorem old_grid (c : Before (k+1) v A x m)
    (hx : x < start k)
    (e : x+(v+1)*m+(k-v) = start k+L) : Grid k m false L := by
  intro y hy u md
  have hv := c.hv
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
theorem interior_cost (c : Before (k+1) v A x m) (ak : A < k) :
    5*k^2 < m := by
  have high := c.high
  have va := c.va
  have left := c.first.trans_le (start_mono ak)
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
  exact power32 h (by omega)

theorem last_only (c : Before K v A x m) : K=A+1 ∧ 2*m ≤ A^2 := by
  obtain ⟨width,_,sm⟩ := few c
  have va := c.va
  have ak := c.ak
  have big := c.high
  have eq : K=A+1 := by
    by_contra! bad
    let k := K-1
    have h : K=k+1 := by unfold k;omega
    have t := interior_cost (k:=k) (A:=A) (x:=x) (m:=m) (v:=v) (by rwa [← h]) (by omega : A < k)
    have d := Nat.pow_le_pow_left (show v ≤ k by omega) 2
    linarith only [sm,t,d,Nat.zero_le (v^2)]
  have pace := Seven.fine_step (by omega : 10^16 ≤ v) va ak width c.base c.top
  rw [show K-A+1=2 by omega] at pace
  exact ⟨eq,by linarith only [pace,Nat.pow_le_pow_left va 2,Nat.zero_le (v^2)]⟩

theorem toward (c : Before (k+1) v k x m) (vk : v ≤ k)
    (e : x+(k-v)+L = start k+Local.span k (k+1))
    (ly : y ≤ L) (yc : y ≡ L [MOD m]) (ky : k ≤ y) :
    ∃ t, t+(k-v)+y = start k+Local.span k (k+1) ∧ Local.pos v t := by
  obtain ⟨i,hi⟩ := (Nat.modEq_iff_dvd' ly).mp yc
  rw [mul_comm] at hi
  have step := start_step k (by have := c.hv;omega)
  rw [span_step,show k+1-k=1 by omega,mul_one] at e ⊢
  exact ⟨x+i*m,by omega,c.prior i (by omega)⟩
end A366724.Restore
#print axioms A366724.Restore.last_only
