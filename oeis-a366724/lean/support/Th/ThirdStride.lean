import TwoRatio
namespace A366724.RowTest
open Local
variable {K j m i s L y : ℕ}

theorem gap_three (large : 500 ≤ K) (bot : K ≤ 5*j) (top : 100*j ≤ 27*K)
    (low : 49*K^2 ≤ 100*m) (high : 20*m ≤ 11*K^2) :
    stop3 K false j 3 m := by
  let h : ℤ := K+1-(j:ℤ)-3
  have a : 72*(K:ℤ) ≤ 100*h := by unfold h; omega
  have b : 10*h ≤ 8*(K:ℤ) := by unfold h; omega
  have k : (500:ℤ) ≤ K := by omega
  have z := mul_nonneg (show 0 ≤ h by omega) (show 0 ≤ h-3 by omega)
  have c := mul_le_mul_of_nonneg_right k (Int.natCast_nonneg K)
  have l : 49*(K:ℤ)^2 ≤ 100*m := by exact_mod_cast low
  have r : 20*(m:ℤ) ≤ 11*(K:ℤ)^2 := by exact_mod_cast high
  simp only [stop3,Bool.false_eq_true,↓reduceIte,separated,T,Nat.cast_ofNat]
  intro n nlo
  rcases le_or_gt n 11 with e|e
  · have prod := mul_nonneg (show 0 ≤ 100*h-72*(K:ℤ) by omega)
      (show 0 ≤ 700*h-396*(K:ℤ) by omega)
    have m₁ := mul_le_mul_of_nonneg_left e z
    have s : 0 ≤ h := by omega
    unfold h at prod m₁ s
    exfalso
    linarith only [nlo,prod,m₁,s,k,c,l]
  have prod := mul_nonneg (show 0 ≤ 10*h-7*(K:ℤ) by omega)
    (show 0 ≤ 8*(K:ℤ)-10*h by omega)
  have m₁ := mul_le_mul_of_nonneg_left (show 12 ≤ n by omega) z
  have g : h ≤ (K:ℤ) := by omega
  unfold h at prod m₁ g
  linarith only [prod,m₁,g,k,c,r]

theorem place_three (large : 500 ≤ K)
    (lo : 49*K^2 ≤ 100*m) (hi : 20*m ≤ 11*K^2) :
    ∃ j, K ≤ 5*j ∧ 4*j ≤ K ∧
       Local.span K j+m ≤ Local.span K (j+3) ∧
       Local.span K (j+13) ≤ Local.span K (j+2)+4*m := by
  let a := K/4
  have up : m+2 ≤ 3*width K (a+1) := by
    have u : K ≤ 4*(a+1) := by unfold a;omega
    have v : 3*K ≤ 4*(K+1-(a+1)) := by unfold a;omega
    unfold width
    linarith only [Nat.mul_le_mul u v,hi,Nat.mul_le_mul large large]
  have ex : ∃ i, m+2 ≤ 3*width K (i+1) := ⟨a,up⟩
  let j := Nat.find ex
  have b : j ≤ a := Nat.find_min' ex up
  have z : m+2 ≤ 3*width K (j+1) := Nat.find_spec ex
  have d : 4*j ≤ K := by unfold a at b;omega
  have e : (m:ℤ)+2 ≤ 3*((j:ℤ)+1)*(K-j:ℤ) := by
    unfold width at z
    have t := Int.ofNat_le.mpr z
    rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_sub (by omega)] at t
    push_cast at t
    linarith only [t]
  have k : (500:ℤ) ≤ K := by omega
  have sc := mul_le_mul_of_nonneg_right k (Int.natCast_nonneg K)
  have c : K ≤ 5*j := by
    by_contra! bad
    have g := mul_nonneg (show 0 ≤ (K:ℤ)-5*j by omega)
      (show 0 ≤ 4*(K:ℤ)-5*j by omega)
    have t : 49*(K:ℤ)^2 ≤ 100*m := by exact_mod_cast lo
    linarith only [e,g,t,sc,k,Int.natCast_nonneg j]
  have prev : 3*width K j < m+2 := by
    have t := lt_of_not_ge (Nat.find_min ex (by omega : j-1 < j))
    rwa [show j-1+1=j by omega] at t
  have p : 3*(j:ℤ)*(K+1-j:ℤ) ≤ (m:ℤ)+2 := by
    unfold width at prev
    have t := Int.ofNat_lt.mpr prev
    rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_sub (by omega)] at t
    push_cast at t
    linarith only [t]
  have step (q : ℕ) (small : q ≤ 13) :
      6*(Local.span K (j+q):ℤ) = T K ((j:ℤ)+q) := by
    have t := formula (k:=K) (j:=j+q) (by omega)
    rwa [Nat.cast_add] at t
  have t0 := formula (k:=K) (j:=j) (by omega)
  have t2 := step 2 (by decide)
  have t3 := step 3 (by decide)
  have t13 := step 13 (by decide)
  push_cast at t2 t3 t13
  unfold T at t0 t2 t3 t13
  refine ⟨j,c,d,?_,?_⟩
  · exact_mod_cast (show (Local.span K j:ℤ)+m ≤ Local.span K (j+3) by
      linarith only [e,t0,t3])
  have prod := mul_nonneg (show 0 ≤ 5*(j:ℤ)-K by omega)
    (show 0 ≤ 4*(K:ℤ)-5*j by omega)
  have low : (K:ℤ) ≤ 5*j := by omega
  exact_mod_cast (show (Local.span K (j+13):ℤ) ≤ Local.span K (j+2)+4*(m:ℤ) by
    linarith only [t2,t13,p,k,sc,prod,low])
end A366724.RowTest
#print axioms A366724.RowTest.gap_three
#print axioms A366724.RowTest.place_three
