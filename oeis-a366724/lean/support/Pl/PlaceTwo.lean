import Mid
namespace A366724.RowTest
open Local

variable {K m i j s : ℕ}

def pairWidth (K j : ℕ) := width K j+width K (j+1)

theorem place_two (large : 500 ≤ K) (lo : 9*K^2 ≤ 40*m) (hi : 25*m ≤ 9*K^2) :
    ∃ j, K ≤ 8*j ∧ 4*j ≤ K ∧ pairWidth K (j-1) < m ∧ m ≤ pairWidth K j := by
  let a := K/4
  have up : m ≤ pairWidth K a := by
    have u : 24*K ≤ 100*a := by unfold a;omega
    have v : 3*K ≤ 4*(K+1-a) := by unfold a;omega
    have h := wider (Nat.le_succ a) (by unfold a;omega : a+(a+1) ≤ K+1)
    unfold pairWidth width at *
    linarith only [Nat.mul_le_mul u v,h,hi]
  have ex : ∃ i, m ≤ pairWidth K i := ⟨a,up⟩
  let j := Nat.find ex
  have b : j ≤ a := Nat.find_min' ex up
  have z : m ≤ pairWidth K j := Nat.find_spec ex
  have c : K ≤ 8*j := by
    by_contra! bad
    have h : width K j ≤ width K (j+1) := wider (Nat.le_succ j) (by omega : j+(j+1) ≤ K+1)
    have d : m ≤ 2*((j+1)*(K-j)) := by
      unfold pairWidth at z
      have t : m ≤ 2*width K (j+1) := by omega
      rwa [width,show K+1-(j+1)=K-j by omega] at t
    have p : (0:ℤ) ≤ ((K:ℤ)-8*j)*(7*K-8*(j:ℤ)) :=
      mul_nonneg (by omega) (by omega)
    have r : (m:ℤ) ≤ 2*((j:ℤ)+1)*(K-j:ℤ) := by
      have t := Int.ofNat_le.mpr d
      rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_sub (by omega)] at t
      push_cast at t
      linarith only [t]
    have l : 9*(K:ℤ)^2 ≤ 40*m := by exact_mod_cast lo
    have t := mul_le_mul_of_nonneg_right (show (500:ℤ) ≤ K by omega) (Int.natCast_nonneg K)
    linarith only [p,r,l,t,show (500:ℤ) ≤ K by omega,Int.natCast_nonneg j]
  exact ⟨j,c,by unfold a at b;omega,
    lt_of_not_ge (Nat.find_min ex (by omega : j-1 < j)),z⟩

theorem pair_step (K j : ℕ) :
    Local.span K j+pairWidth K j=Local.span K (j+2) := by
  rw [span_step K (j+1),span_step K j,add_assoc]
  rfl

theorem pair_pace (e : m ≤ pairWidth K j) (ij : j ≤ i) (le : j+i+2 ≤ K+1) :
    Local.span K i+m ≤ Local.span K (i+2) := by
  rw [← pair_step]
  exact Nat.add_le_add_left (e.trans (Nat.add_le_add (wider ij (by omega))
    (wider (Nat.add_le_add_right ij 1) (by omega)))) _

theorem eleven (high : 500 ≤ K) (lo : K ≤ 8*j) (hi : 4*j ≤ K)
    (prev : pairWidth K (j-1) < m) :
    Local.span K (j+12) ≤ Local.span K (j+1)+6*m := by
  have a := formula (k:=K) (j:=j+1) (by omega)
  have b := formula (k:=K) (j:=j+12) (by omega)
  have c := formula (k:=K) (j:=j-1) (by omega)
  rw [Nat.cast_sub (by omega)] at c
  push_cast at a b c
  unfold T at a b c
  have d := pair_step K (j-1)
  rw [show j-1+2=j+1 by omega] at d
  have e : (Local.span K (j+1):ℤ) ≤ Local.span K (j-1)+(m:ℤ) := by omega
  have r : (0:ℤ) ≤ (8*(j:ℤ)-K)*(7*K-8*(j:ℤ)) := mul_nonneg (by omega) (by omega)
  have u := mul_le_mul_of_nonneg_right (show (500:ℤ) ≤ K by omega) (Int.natCast_nonneg K)
  have v : (K:ℤ) ≤ 8*j := by omega
  exact_mod_cast (show (Local.span K (j+12):ℤ) ≤ Local.span K (j+1)+6*(m:ℤ) by
    linarith only [a,b,c,e,r,u,v,Int.natCast_nonneg K])

theorem lock_two (high : 500 ≤ K) (hj : 2 ≤ j) (le : 2*j ≤ K) :
    lock K false j 2 := by
  let d := (K:ℤ)+1-j
  have h : (K:ℤ) ≤ 2*d := by unfold d;omega
  have t : 250 ≤ d := by omega
  have z := mul_le_mul_of_nonneg_right t (show 0 ≤ d by omega)
  change barred K d 2
  exact ⟨by decide,by omega,by linarith only [z,t,Int.natCast_nonneg K],
    by linarith only [z,h,t]⟩

end A366724.RowTest
#print axioms A366724.RowTest.place_two
#print axioms A366724.RowTest.eleven
