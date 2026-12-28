import Seven
namespace A366724.RowTest
open Local
variable {K k m D i j : ℕ}

def width (k j : ℕ) := j*(k+1-j)

theorem wider (ij : i ≤ j) (le : i+j ≤ k+1) : width k i ≤ width k j := by
  have a : i ≤ k+1 := by omega
  have b : j ≤ k+1 := by omega
  have f : (i:ℤ)*(k+1-i:ℤ) ≤ (j:ℤ)*(k+1-j:ℤ) := by
    have p := mul_nonneg (show (0:ℤ) ≤ (j:ℤ)-i by omega)
      (show (0:ℤ) ≤ k+1-i-j by omega)
    linarith only [p]
  unfold width
  apply Int.ofNat_le.mp
  rw [Nat.cast_mul,Nat.cast_sub a,Nat.cast_mul,Nat.cast_sub b]
  push_cast
  exact f

theorem place (large : 500 ≤ K) (ak : K ≤ k+1) (bk : k ≤ K)
    (lo : K^2 ≤ 10*D) (hi : 40*D ≤ 9*K^2) :
    ∃ j, K ≤ 10*j ∧ 20*j ≤ 7*K ∧ (5*D ≤ K^2 → 100*j ≤ 29*K) ∧
    width k (j-1) < D ∧ D ≤ width k j := by
  let a := 7*K/20
  let b := 29*K/100
  have h : D ≤ width k a := by
    have u : 348*K ≤ 1000*a := by unfold a;omega
    have v : 65*K ≤ 100*(k+1-a) := by unfold a;omega
    unfold width
    linarith only [Nat.mul_le_mul u v,hi,Nat.zero_le (K^2)]
  have av : ∃ j, D ≤ width k j := ⟨a,h⟩
  let j := Nat.find av
  have z : D ≤ width k j := Nat.find_spec av
  have ja : j ≤ a := Nat.find_min' av h
  have small (s : 5*D ≤ K^2) : 100*j ≤ 29*K := by
    have u : 288*K ≤ 1000*b := by unfold b;omega
    have v : 71*K ≤ 100*(k+1-b) := by unfold b;omega
    have jb : j ≤ b := Nat.find_min' av (by
      unfold width
      linarith only [Nat.mul_le_mul u v,s,Nat.zero_le (K^2)])
    unfold b at jb
    omega
  have jp : 1 ≤ j := by
    by_contra! zero
    rw [show j=0 by omega,width,zero_mul] at z
    have := Nat.mul_le_mul large large
    linarith only [this,z,lo]
  have le : K ≤ 10*j := by
    apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < K)
    have o : width k j ≤ j*K := Nat.mul_le_mul_left j (by omega)
    linarith only [o,lo,z]
  have prev : width k (j-1) < D := lt_of_not_ge (Nat.find_min av
    (show j-1 < j by omega))
  exact ⟨j,le,by unfold a at ja;omega,small,prev,z⟩

theorem side_size (large : 500 ≤ K) (ak : K ≤ k+1) (lo : K ≤ 10*j)
    (hi : 20*j ≤ 7*K) (sm : 5*D ≤ K^2 → 100*j ≤ 29*K)
    (prev : width k (j-1) < D) (step : D=m ∨ (D=2*m ∧ 5*D ≤ K^2)) :
    20*(j+7)^2 ≤ 19*m := by
  have jp : 50 ≤ j := by omega
  have us : (j+7)^2 ≤ (j-1)*(j+17) := by
    have e : j-1+1=j := by omega
    linarith only [congrArg (fun t : ℕ ↦ t*(j+17)) e,jp]
  unfold width at prev
  rcases step with e|⟨e,r⟩
  · have c := Nat.mul_le_mul_left (j-1) (show 20*(j+17) ≤ 19*(k+1-(j-1)) by omega)
    linarith only [prev,us,c,e]
  have low := sm r
  have c := Nat.mul_le_mul_left (j-1) (show 40*(j+17) ≤ 19*(k+1-(j-1)) by omega)
  linarith only [prev,us,c,e]

theorem five (large : 500 ≤ K) (bk : k ≤ K) (ak : K ≤ k+1) (lo : K^2 ≤ 10*D)
    (jk : K ≤ 10*j) (jt : 20*j ≤ 7*K) (prev : width k (j-1) < D) :
    Local.span k (j+5) ≤ Local.span k j+6*D := by
  have u (i : ℕ) (a : j ≤ i) (b : i ≤ j+4) : width k i ≤ D+5*K := by
    have e : i ≤ j-1+5 := by omega
    have r := Nat.mul_le_mul e (show k+1-i ≤ k+1-(j-1) by omega)
    have s : k+1-(j-1) ≤ K := by omega
    unfold width at *
    linarith only [prev,r,s]
  have le := Nat.mul_le_mul_right K large
  have r (q : ℕ) (a : q ≤ 4) :
      Local.span k (j+q+1) ≤ Local.span k (j+q)+D+5*K := by
    rw [span_step,add_assoc]
    exact Nat.add_le_add_left (u _ (by omega) (by omega)) _
  have t0 := r 0 (by decide)
  have t1 := r 1 (by decide)
  have t2 := r 2 (by decide)
  have t3 := r 3 (by decide)
  have t4 := r 4 (by decide)
  simp only [add_zero,Nat.add_assoc] at t0 t1 t2 t3 t4
  norm_num at t0 t1 t2 t3 t4
  linarith only [t0,t1,t2,t3,t4,le,lo,Nat.zero_le K]
end A366724.RowTest
#print axioms A366724.RowTest.place
#print axioms A366724.RowTest.five
