import PinWay
namespace A366724.Pin
variable {k j K v x m n z A t : ℕ} {i w : ℤ}

theorem meet (l : 82 ≤ j) (h : k < 596) (jk : j ≤ k)
    (a : stepLo j ≤ z) (b : z ≤ stepHi k) :
    ∃ p, j ≤ p ∧ p ≤ k ∧ stepLo p ≤ z ∧ z ≤ stepHi p := by
  induction k,jk using Nat.le_induction with
  | base => exact ⟨_,le_rfl,le_rfl,a,b⟩
  | succ k jk ih =>
    rcases le_or_gt z (stepHi k) with r|r
    · obtain ⟨p,pj,pk,hp,t⟩ := ih (by omega) r
      exact ⟨p,pj,by omega,hp,t⟩
    have c := (route_data (l.trans jk) (by omega)).1.1
    exact ⟨k+1,by omega,le_rfl,by omega,b⟩

theorem trips_mono (h : k ≤ K) : trips k ≤ trips K := by
  unfold trips
  split_ifs <;> omega

structure Bar (k n m : ℕ) : Prop where
  lo : lower (up k) ≤ n*m
  hi : n*m ≤ upper (up k)
  shape : floorY (up k)+2400*m ≤ roofY (up k)

theorem pick (l : 82 ≤ k) (h : k < 596) (c : trips k ≤ n)
    (a : stepLo k ≤ 24*(n*m)) (b : 24*(n*m) ≤ stepHi k) : Bar k n m := by
  have pt : 0 < trips k := by unfold trips;split_ifs <;> decide
  refine ⟨?_,?_,?_⟩
  · change (level k-4*k^2+23)/24 ≤ _
    unfold stepLo at a
    omega
  · change _ ≤ stepHi k/24
    omega
  have u := (route_data l h).1.2
  have t := Nat.mul_le_mul_right m c
  apply Nat.le_of_mul_le_mul_left _ pt
  linarith only [b,t,u]

theorem dispatch (h : K < 600) (hm : 1 ≤ m) (p : Sites K A m) :
    ∃ k n, 82 ≤ k ∧ A+4 ≤ k ∧ k+4 ≤ K ∧ Bar k n m := by
  obtain ⟨ready,j,l,v,e,wd⟩ := p
  let n := stepHi (K-4)/(24*m)
  have r : 0 < 24*m := by omega
  have a : trips K ≤ n := (Nat.le_div_iff_mul_le r).mpr ready
  have b : n*(24*m) ≤ stepHi (K-4) := Nat.div_mul_le_self _ _
  have u : stepHi (K-4) < n*(24*m)+24*m := Nat.lt_div_mul_add r
  have eq : n*(24*m)=24*(n*m) := by ring
  obtain ⟨k,jk,kk,m0,m1⟩ := meet (z:=24*(n*m)) l (by omega : K-4 < 596) e (by omega) (by omega)
  exact ⟨k,n,by omega,by omega,by omega,pick (by omega) (by omega)
    ((trips_mono (by omega : k ≤ K)).trans a) m0 m1⟩

theorem ends_walk {q : Task} (l : lower q ≤ z) (h : z ≤ upper q) (i w : ℤ) :
    w+min (walk q 0 (lower q) i) (walk q 0 (upper q) i) ≤ walk q w z i ∧
    walk q w z i ≤ w+max (walk q 0 (lower q) i) (walk q 0 (upper q) i) := by
  have le := Int.ofNat_le.mpr l
  have he := Int.ofNat_le.mpr h
  rcases le_total 0 i with a|a
  · have x := mul_le_mul_of_nonneg_left le a
    have y := mul_le_mul_of_nonneg_left he a
    constructor
    · apply (add_le_add_right (min_le_right _ _) _).trans
      unfold walk
      linarith only [y]
    apply le_trans _ (add_le_add_right (le_max_left _ _) _)
    unfold walk
    linarith only [x]
  have x := mul_le_mul_of_nonpos_left le a
  have y := mul_le_mul_of_nonpos_left he a
  constructor
  · apply (add_le_add_right (min_le_left _ _) _).trans
    unfold walk
    linarith only [x]
  apply le_trans _ (add_le_add_right (le_max_right _ _) _)
  unfold walk
  linarith only [y]

theorem safe (l : 82 ≤ k) (h : k < 596) (bar : Bar k n m)
    (wl : (floorY (up k):ℤ) ≤ 100*w) (wh : 100*w ≤ roofY (up k))
    (hi : |i| ≤ 3) :
    50*(stage (up k) i:ℤ)^3 ≤ 100*walk (up k) w (n*m) i ∧
    100*walk (up k) w (n*m) i ≤ 390*(stage (up k) i:ℤ)^3 := by
  have g := (route_data l h).2 i hi
  simp only [fits,decide_eq_true_eq] at g
  have t := ends_walk bar.lo bar.hi i w
  omega

end A366724.Pin
#print axioms A366724.Pin.dispatch
#print axioms A366724.Pin.safe
