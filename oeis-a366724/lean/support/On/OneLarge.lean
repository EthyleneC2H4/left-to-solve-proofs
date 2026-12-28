import PlaceTwo
namespace A366724.RowTest
open Local
variable {K m L v P Q : ℕ}

theorem two_window (g : Grid K m false L) (high : 500 ≤ K)
    (hm : 1 ≤ m) (big : 9*K^2 ≤ 40*m) (cap : 25*m ≤ 9*K^2) :
    ∃ t, 2 ≤ t ∧ t ≤ K+1 ∧ 25*t^2 ≤ 2*K^2 ∧ L < Local.span K t := by
  obtain ⟨j,c,d,h,r⟩ := place_two high big cap
  have fit := Nat.pow_le_pow_left (show 25*(j+14) ≤ 7*K by omega) 2
  refine ⟨j+14,by omega,by omega,by linarith only [fit,Nat.zero_le (K^2)],?_⟩
  by_contra! room
  have jL := (Local.span_mono K (show j ≤ j+14 by omega)).trans room
  obtain ⟨y,lo,hi,co⟩ := next_hit hm jL
  obtain ⟨s,js,sj,a,b⟩ : ∃ s, j ≤ s ∧ s ≤ j+1 ∧
      Local.span K s ≤ y ∧ y ≤ Local.span K (s+1) := by
    rcases le_or_gt y (Local.span K (j+1)) with l|l
    · exact ⟨j,le_rfl,by omega,lo,l⟩
    have e := pair_step K j
    exact ⟨j+1,by omega,le_rfl,l.le,show y ≤ Local.span K (j+2) by omega⟩
  have near : Local.span K (s+11) ≤ Local.span K s+6*m := by
    have e := eleven high c d h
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

theorem Band.large (a : Band K v m P Q) (high : 500 ≤ K) : False := by
  by_cases low : 100*m ≤ 7*K^2
  · exact a.tiny high low
  by_cases medium : 40*m ≤ 9*K^2
  · exact a.medium high (by omega) medium
  have hm := a.hm
  obtain ⟨t,hj,jk,fit,e⟩ := two_window a.front high (by omega) (by omega) (a.step_cap high)
  exact front_only a high (by omega) hj jk fit e
end A366724.RowTest
#print axioms A366724.RowTest.Band.large
