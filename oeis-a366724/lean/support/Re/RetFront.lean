import RetRay
import OneLarge
namespace A366724.Return
open Local RowTest
variable {K m D H J : ℕ}

theorem center_step (hm : 1 ≤ m) (cap : 40*m ≤ 9*K^2) :
    ∃ D : ℕ, m ∣ D ∧ K^2 ≤ 10*D ∧ 40*D ≤ 9*K^2 := by
  rcases le_or_gt (K^2) (10*m) with lo|lo
  · exact ⟨m,dvd_refl m,lo,cap⟩
  let n := (K^2/10)/m+1
  have c : K^2/10 < n*m := (Nat.div_lt_iff_lt_mul hm).mp (Nat.lt_succ_self _)
  have b : n*m ≤ K^2/10+m := by
    unfold n
    rw [Nat.succ_mul]
    exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  exact ⟨n*m,dvd_mul_left m n,by omega,by omega⟩

theorem first_ray (g : Strip K m H J) (big : 2048 ≤ K) (hm : 1 ≤ m)
    (hs : 100*(H+4) ≤ K) (js : 2*K ≤ 5*J+4)
    (cap : 40*m ≤ 9*K^2) : False := by
  have high : 500 ≤ K := by omega
  obtain ⟨D,md,lo,hi⟩ := center_step hm cap
  obtain ⟨j,c,d,_,prev,r⟩ := place high (Nat.le_succ K) le_rfl lo hi
  have mp : 0 < D := by
    have p := Nat.pow_le_pow_left big 2
    norm_num at p
    omega
  have mD := Nat.le_of_dvd mp md
  obtain ⟨y,l,u,q⟩ := g j (by omega) (by omega)
  have z : y ≤ Local.span K (j+1) := by
    rw [span_step];unfold width at r;omega
  refine Return.seven q md (by decide : 1 ≤ 1) (s:=j) (by omega) (by omega)
    ⟨0,by simp⟩ l z (Local.span_mono K (by omega))
    ?_ ?_ (lock_one high (by omega) le_rfl c (by omega)) (lock_one high (by omega) le_rfl (by omega) (by omega))
  · intro i a b
    rw [span_step]
    exact Nat.add_le_add_left (r.trans (wider a (by omega))) _
  rw [show j+6*1-1=j+5 by omega]
  exact five high le_rfl (by omega) lo c d prev

theorem second_ray (g : Strip K m H J) (large : 2048 ≤ K)
    (hs : 100*(H+4) ≤ K) (js : (4*m ≤ K^2 ∧ 21*K ≤ 100*J+99) ∨ 29*K ≤ 100*J+99)
    (big : 9*K^2 ≤ 40*m) (cap : 25*m ≤ 9*K^2) : False := by
  have high : 500 ≤ K := by omega
  obtain ⟨j,c,d,h,r⟩ := place_two high big cap
  have fit : j+14 ≤ J := by
    rcases js with ⟨z,js⟩|js
    · have e : 5*j ≤ K := by
        by_contra! bad
        have f : K ≤ 6*(j-1) := by omega
        have v : 3*K ≤ 4*(K+1-(j-1)) := by omega
        have w := wider (Nat.le_succ (j-1)) (by omega : j-1+(j-1+1) ≤ K+1)
        unfold pairWidth width at h
        unfold width at w
        linarith only [z,h,w,Nat.mul_le_mul f v]
      omega
    omega
  have room := Local.span_mono K fit
  obtain ⟨y,lo,hi,q⟩ := g j (by omega) (by omega)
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
  refine Return.seven q (dvd_refl m) (by decide : 1 ≤ 2) (by omega) (by omega) ⟨0,by simp⟩ a b
    ((Local.span_mono K (by omega : s+6*2+1 ≤ j+14)).trans room)
    (fun i ai bi ↦ pair_pace r (by omega) (by omega)) ?_
    (lock_two high (by omega) (by omega)) (lock_two high (by omega) (by omega))
  rw [show s+6*2-1=s+11 by omega]
  exact near

end A366724.Return
#print axioms A366724.Return.first_ray
#print axioms A366724.Return.second_ray
