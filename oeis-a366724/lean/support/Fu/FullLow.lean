import TwoRatio
namespace A366724.RowTest
open Local
variable {K m L j v : ℕ}

theorem place_middle (large : 500 ≤ K) (lo : 9*K^2 ≤ 40*m) (hi : 100*m ≤ 49*K^2) :
    ∃ j, K ≤ 8*j ∧ 20*j ≤ 9*K ∧ pairWidth K (j-1) < m ∧ m ≤ pairWidth K j := by
  let a := 9*K/20
  have up : m ≤ pairWidth K a := by
    have u : 448*K ≤ 1000*a := by unfold a;omega
    have v : 55*K ≤ 100*(K+1-a) := by unfold a;omega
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

theorem eleven_middle (high : 500 ≤ K) (lo : K ≤ 8*j) (hi : 20*j ≤ 9*K)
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


theorem middle_two (g : Grid K m false L) (high : 500 ≤ K)
    (hm : 1 ≤ m) (big : 9*K^2 ≤ 40*m) (cap : 100*m ≤ 49*K^2)
    (full : Local.span K K ≤ L) : False := by
  obtain ⟨j,c,d,h,r⟩ := place_middle high big cap
  have room : Local.span K (j+14) ≤ L :=
    (Local.span_mono K (by omega : j+14 ≤ K)).trans full
  have jL := (Local.span_mono K (show j ≤ j+14 by omega)).trans room
  obtain ⟨y,lo,hi,co⟩ := next_hit hm jL
  obtain ⟨s,js,sj,a,b⟩ : ∃ s, j ≤ s ∧ s ≤ j+1 ∧
      Local.span K s ≤ y ∧ y ≤ Local.span K (s+1) := by
    rcases le_or_gt y (Local.span K (j+1)) with l|l
    · exact ⟨j,le_rfl,by omega,lo,l⟩
    have e := pair_step K j
    exact ⟨j+1,by omega,le_rfl,l.le,show y ≤ Local.span K (j+2) by omega⟩
  have near : Local.span K (s+11) ≤ Local.span K s+6*m := by
    have e := eleven_middle high c d h
    rcases (show s=j ∨ s=j+1 by omega) with e'|e'
    · subst s
      have w := wider (show j ≤ j+11 by omega) (show j+(j+11) ≤ K+1 by omega)
      rw [show j+12=(j+11)+1 by omega,span_step K (j+11),span_step K j] at e
      unfold width at w
      omega
    rw [e',show j+1+11=j+12 by omega]
    exact e
  refine seven g (dvd_refl m) (by decide : 1 ≤ 2) (by omega) (by omega) co a b
    ((Local.span_mono K (by omega : s+6*2+1 ≤ j+14)).trans room)
    (fun i ai bi ↦ pair_pace r (by omega) (by omega)) ?_
    (lock_two high (by omega) (by omega)) (lock_two high (by omega) (by omega))
  rw [show s+6*2-1=s+11 by omega]
  exact near


theorem Interior.low_step (e : Interior K v m L) (high : 500 ≤ K)
    (cap : 100*m ≤ 49*K^2) : False := by
  have k := e.hm
  have g := e.grid
  have hm : K ≤ m := by omega
  have full := e.full
  by_cases small : 100*m ≤ 7*K^2
  · obtain ⟨j,h,i,_,u,w⟩ := root_room high hm small
    have b := wide g (by omega) (show 2 ≤ j by omega) (by omega)
      (u.trans (Nat.mul_le_mul_left _ (by omega)))
      (w.trans_le (Nat.pow_le_pow_left (by simp only [base,Bool.false_eq_true,↓reduceIte];omega) 3))
    exact b.not_ge ((Local.span_mono K (show j+3 ≤ K by omega)).trans full)
  by_cases top : 40*m ≤ 9*K^2
  · have t : 40*L < 19*m*K := by
      rcases le_or_gt (K^2) (10*m) with lo|lo
      · exact short_grid g high (by omega) le_rfl hm lo top (Or.inl rfl)
      exact short_grid (D:=2*m) g high (by omega) le_rfl hm (by omega) (by omega)
        (Or.inr ⟨rfl,by omega⟩)
    have d := formula (k:=K) (j:=K) (by omega)
    unfold T at d
    have q : 40*(Local.span K K:ℤ) < 19*(m:ℤ)*K := by
      exact_mod_cast (show 40*Local.span K K < 19*m*K by omega)
    have r := mul_le_mul_of_nonneg_right
      (show 40*(m:ℤ) ≤ 9*(K:ℤ)^2 by exact_mod_cast top) (Int.natCast_nonneg K)
    have c := mul_le_mul_of_nonneg_right (show (500:ℤ) ≤ K by omega) (Int.natCast_nonneg K)
    linarith only [d,q,r,c,pow_nonneg (Int.natCast_nonneg K) 3,Int.natCast_nonneg K]
  exact middle_two g high (by omega) (by omega) cap full

end A366724.RowTest
#print axioms A366724.RowTest.Interior.low_step
