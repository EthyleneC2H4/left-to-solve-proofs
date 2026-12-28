import FullPhase
namespace A366724.RowTest
open Local
variable {k p m j s y q : ℕ}

theorem trap (hp : 1 ≤ p) (l : Local.span k j ≤ y) (r : y ≤ Local.span k (j+p)) :
    ∃ i, j ≤ i ∧ i < j+p ∧ Local.span k i ≤ y ∧ y ≤ Local.span k (i+1) := by
  induction p,hp using Nat.le_induction with
  | base => exact ⟨j,le_rfl,by omega,l,r⟩
  | succ n _ ih =>
    rcases le_or_gt y (Local.span k (j+n)) with h|h
    · obtain ⟨i,a,b,c,d⟩ := ih h
      exact ⟨i,a,by omega,c,d⟩
    exact ⟨j+n,by omega,by omega,h.le,by rw [Nat.add_assoc];exact r⟩

theorem inside_lock (hp : 1 ≤ p) (pr : p%3 ≠ 0) (large : 100*p^3 ≤ k)
    (left : 2 ≤ j) (space : 2*(j+3*p) ≤ k) : lock k false j p := by
  let d : ℤ := (k:ℤ)+1-j
  have kp : (1:ℤ) ≤ k := by omega
  have pp : (1:ℤ) ≤ p := by omega
  have g : 100*(p:ℤ)^3 ≤ k := by exact_mod_cast large
  have lk : 2*(d-2*p) ≥ k := by unfold d;omega
  have dk : d ≤ k := by unfold d;omega
  have l := mul_le_mul (show (k:ℤ) ≤ 2*d by omega) lk (by omega) (by omega)
  have h : -(6*(k:ℤ)*p) ≤ (3*(k:ℤ)-4*(d-2*p))*p-3*(k+1-d+p) := by
    have e := mul_le_mul_of_nonneg_right (show -(k:ℤ) ≤ 3*(k:ℤ)-4*(d-2*p) by omega)
      (Int.natCast_nonneg p)
    have f := mul_le_mul_of_nonneg_left pp (Int.natCast_nonneg k)
    linarith only [e,f,lk,kp,pp]
  have h' : (3*(k:ℤ)-4*(d-2*p))*p+3*(k+1-d+3*p) ≤ 6*k*(p:ℤ) := by
    have e := mul_le_mul_of_nonneg_right (show 3*(k:ℤ)-4*(d-2*p) ≤ (k:ℤ) by omega)
      (Int.natCast_nonneg p)
    have f := mul_le_mul_of_nonneg_left pp (Int.natCast_nonneg k)
    linarith only [e,f,lk,kp,pp,show 6*(p:ℤ) ≤ k by omega]
  have cap := mul_le_mul_of_nonneg_left g (Int.natCast_nonneg k)
  have hi := mul_le_mul_of_nonneg_left h' (sq_nonneg (p:ℤ))
  have lo := mul_le_mul_of_nonneg_left h (sq_nonneg (p:ℤ))
  have q : (p:ℤ)%3 ≠ 0 := by omega
  have pos := pow_pos (show (0:ℤ)<k by omega) 2
  change barred k d p
  exact ⟨q,by unfold d;omega,by linarith only [lo,cap,l,pos],by linarith only [hi,cap,l,pos]⟩

theorem base_width (lo : 2 ≤ j) (a : j ≤ s) (b : s+q ≤ j+7*p)
    (_jk : j ≤ k) :
    Local.span k (s+q) ≤ Local.span k s+q*(width k (j-1)+7*p*k) := by
  induction q with
  | zero => simp
  | succ q ih =>
    specialize ih (by omega)
    have u := Nat.mul_le_mul (show s+q ≤ j-1+7*p by omega)
       (show k+1-(s+q) ≤ k+1-(j-1) by omega)
    have w := Nat.mul_le_mul_left (7*p) (show k+1-(j-1) ≤ k by omega)
    rw [Nat.add_mul (j-1)] at u
    rw [← add_assoc,span_step,Nat.succ_mul]
    unfold width at *
    omega

theorem span_floor (a : 2*(j+q) ≤ k) :
    Local.span k j+q*width k j ≤ Local.span k (j+q) := by
  induction q with
  | zero => simp
  | succ q ih =>
    specialize ih (by omega)
    have le := wider (Nat.le_add_right j q) (show j+(j+q) ≤ k+1 by omega)
    rw [← add_assoc,span_step,Nat.succ_mul]
    unfold width at *
    omega

theorem row_choice (large : 100 ≤ k) (low : p*k < m) (high : 6*m ≤ p*k^2) :
    ∃ j, 2 ≤ j ∧ 4*j ≤ k ∧ p*width k (j-1) < m ∧ m ≤ p*width k j := by
  let a := k/4
  have u := Nat.mul_le_mul (show 24*k ≤ 100*a by unfold a;omega)
    (show 3*k ≤ 4*(k+1-a) by unfold a;omega)
  have cap : k^2 ≤ 6*width k a := by unfold width;linarith only [u,Nat.zero_le (k^2)]
  have x : m ≤ p*width k a := by linarith only [high,Nat.mul_le_mul_left p cap]
  have ex : ∃ i, m ≤ p*width k i := ⟨a,x⟩
  let j := Nat.find ex
  have ja : j ≤ a := Nat.find_min' ex x
  have z : m ≤ p*width k j := Nat.find_spec ex
  have t : 2 ≤ j := by
    by_contra! h
    have : width k j ≤ k := by
      rcases (show j=0 ∨ j=1 by omega) with q|q <;> rw [q] <;> simp [width]
    exact low.not_ge (z.trans (Nat.mul_le_mul_left p this))
  exact ⟨j,t,by unfold a at ja;omega,lt_of_not_ge (Nat.find_min ex (by omega : j-1<j)),z⟩
end A366724.RowTest
#print axioms A366724.RowTest.inside_lock
#print axioms A366724.RowTest.row_choice
