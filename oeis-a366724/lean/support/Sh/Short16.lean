import StrideBlock
namespace A366724.Short16
open RowTest Step
variable {k p m L : ℕ}

theorem mini_place (big : 24999 ≤ k)
    (p0 : 4 ≤ p) (p1 : p ≤ 16)
    (h : 4*m+k^2 ≤ p*k^2) (b : p*k^2 ≤ 10*m) (strong : p*k^2 ≤ 4*m+3*k^2) :
    ∃ j, 2 ≤ j ∧ 2*(j+7*p) ≤ k ∧ p*width k (j-1) < m ∧
      m ≤ p*width k j ∧ 24*p^2*(k+1-2*(j-1)) ≤ width k (j-1) := by
  have kk := Nat.mul_le_mul_right k big
  have a0 : m ≤ p*width k (k/2-7*p) := by
    let a := k/2-7*p
    have l : k+1-2*a ≤ 15*p := by unfold a;omega
    have t := Nat.mul_le_mul_left p (width_sq (show 2*a ≤ k+1 by unfold a;omega)).ge
    have v := Nat.mul_le_mul_left p (Nat.pow_le_pow_left l 2)
    have u : p^3 ≤ 16^3 := Nat.pow_le_pow_left p1 _
    change m ≤ p*width k a
    linarith only [h,t,v,kk,big,u,Nat.zero_le (p*k),Nat.zero_le p]
  have ex : ∃ i, m ≤ p*width k i := ⟨_,a0⟩
  let j := Nat.find ex
  have ja : j ≤ k/2-7*p := Nat.find_min' ex a0
  have t : m ≤ p*width k j := Nat.find_spec ex
  have jx : k^2 ≤ 10*width k j := by
    apply Nat.le_of_mul_le_mul_left _ (by omega : 0 < p)
    linarith only [t,b]
  have j0 : 2 ≤ j := by
    by_contra! low
    have u : width k j ≤ k := by
      rcases (show j=0 ∨ j=1 by omega) with e|e <;> rw [e] <;> simp [width]
    linarith only [u,jx,kk,big]
  have r : width k j ≤ width k (j-1)+k := by
    have u := width_le (show 2*(j-1) ≤ k+1 by omega) (show j-1 ≤ j by omega)
      (show j ≤ k+1 by omega) rfl
    rw [show j-(j-1)=1 by omega,one_mul] at u
    omega
  refine ⟨j,j0,by omega,lt_of_not_ge (Nat.find_min ex (by omega : j-1 < j)),t,?_⟩
  let u := k+1-2*(j-1)
  rcases le_or_gt p 10 with small|hard
  · have z := Nat.mul_le_mul (Nat.pow_le_pow_left small 2) (show u ≤ k by unfold u;omega)
    unfold u at z
    linarith only [jx,r,kk,z,Nat.zero_le k]
  have j2 : k^2 ≤ 6*width k (j-1) := by
    have z : 2*k^2 ≤ 11*width k j := by
      apply Nat.le_of_mul_le_mul_left _ (show 0 < p by omega)
      linarith only [strong,Nat.mul_le_mul_right (k^2) (show 11 ≤ p by omega),t]
    linarith only [z,r,kk,Nat.zero_le k]
  have x : 5*u ≤ 3*k := by
    by_contra! bad
    have z := Nat.pow_lt_pow_left bad (by decide : 2 ≠ 0)
    have f := width_sq (show 2*(j-1) ≤ k+1 by omega)
    unfold u at z
    linarith only [z,f,j2,kk,big]
  have z := Nat.mul_le_mul (Nat.pow_le_pow_left p1 2) x
  unfold u at z
  linarith only [j2,kk,z,Nat.zero_le k]

theorem mini (g : Grid k m false L) (full : Local.span k k ≤ L)
    (big : 24999 ≤ k) (lo : k^2 ≤ 2*m) (hi : 4*m < 15*k^2) : False := by
  let t := 4*m/k^2
  have kp : 0 < k := by omega
  have a : 0 < k^2 := by positivity
  have low : 2 ≤ t := (Nat.le_div_iff_mul_le a).mpr (by omega)
  have up : t < 15 := (Nat.div_lt_iff_lt_mul a).mpr hi
  obtain ⟨p,h,e,lim,z⟩ : ∃ p, t+2 ≤ p ∧ p ≤ t+3 ∧ p ≤ 16 ∧ p%3 ≠ 0 := by
    by_cases b : (t+2)%3=0
    · exact ⟨t+3,by omega,le_rfl,by omega,by omega⟩
    exact ⟨t+2,le_rfl,by omega,by omega,b⟩
  have f : 4*m+k^2 ≤ p*k^2 := by
    have c : 4*m < t*k^2+k^2 := Nat.lt_div_mul_add a
    linarith only [Nat.mul_le_mul_right (k^2) h,c]
  have t0 : t*k^2 ≤ 4*m := Nat.div_mul_le_self _ _
  have b : p*k^2 ≤ 10*m := by
    linarith only [lo,Nat.mul_le_mul_right (k^2) e,t0]
  have sr : p*k^2 ≤ 4*m+3*k^2 := by
    linarith only [Nat.mul_le_mul_right (k^2) e,t0]
  obtain ⟨j,x,y,c,d,w⟩ := mini_place big (by omega) (by omega) f b sr
  have r := cover g full (by omega) x y c d w (Or.inl z)
  have v := Nat.le_of_dvd (show 0 < p by omega) (Nat.gcd_dvd_left p (6*m))
  have i := Nat.mul_le_mul (show 6*p ≤ 6*16 by omega)
    (Nat.pow_le_pow_left (show p.gcd (6*m) ≤ 16 by omega) 2)
  have cap : 6*16*16^2 ≤ k := by norm_num;omega
  exact r.not_ge (i.trans cap)

end A366724.Short16
#print axioms A366724.Short16.mini
