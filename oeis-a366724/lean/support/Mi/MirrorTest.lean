import MirrorConverse
namespace A366724.Mirror
open A366724.Fiber OMA.R_oeis_a366724_R2
variable {b c m t : ℕ}

def wedge (m t : ℕ) : Prop :=
  let b := (t-m)/2
  t=m+2*b+1 ∧ 11*m<t ∧ t<12*m ∧ window b (b+m)

theorem inside (z : window b c) :
    10^39 < near b c ∧ wedge (near b c) (far b c) := by
  unfold near far wedge
  dsimp only
  unfold window at *
  norm_num at z ⊢
  omega

theorem outside (z : wedge m t) :
    window ((t-m)/2) ((t-m)/2+m) ∧ near ((t-m)/2) ((t-m)/2+m)=m ∧
      far ((t-m)/2) ((t-m)/2+m)=t := by
  unfold wedge at z
  obtain ⟨p,_,_,r⟩ := z
  unfold near far
  exact ⟨r,by omega,by omega⟩

theorem long_free (l : 10^39 < m) : longPoly m ≠ 0 := by
  have p : 100 ≤ m := le_trans (by decide) l.le
  obtain ⟨a,rfl⟩ := Nat.exists_eq_add_of_le p
  unfold longPoly
  push_cast
  apply ne_of_gt
  ring_nf
  positivity

theorem belongs (l : 10^39 < m) (h : cross m t) :
    t ∈ (longPoly m).natAbs.divisors := by
  have e : (t:ℤ) ∣ longPoly m := by
    have d := (dvd_pow_self _ (by decide : 2≠0)).trans h.2
    exact (dvd_sub_left (dvd_mul_right _ _)).mp d
  exact Nat.mem_divisors.mpr ⟨Int.ofNat_dvd.mp (Int.dvd_natAbs.mpr e),
    (Int.natAbs_pos.mpr (long_free l)).ne'⟩

def below (m t : ℕ) : Bool :=
  decide (t=m+2*((t-m)/2)+1 ∧ 11*m<t ∧ t<12*m ∧
    10^40 ≤ (t-m)/2 ∧ 1189207115*((t-m)/2) ≤ 10^9*((t-m)/2+m) ∧
    10^9*((t-m)/2+m) ≤ 1189207116*((t-m)/2) ∧
    (t:ℤ)^2 ∣ longPoly m-t*longTilt m ∧ (m:ℤ)^2 ∣ shortPoly t-m*shortTilt t)

theorem below_iff : below m t = true ↔ wedge m t ∧ cross m t := by
  rw [below,decide_eq_true_eq]
  unfold wedge cross window
  dsimp only
  tauto

def reject (m : ℕ) : Bool :=
  if 10^39 < m then !(decide (∃ t ∈ (longPoly m).natAbs.divisors, below m t = true)) else true

theorem reject_iff : reject m = false ↔ 10^39 < m ∧ ∃ t, wedge m t ∧ cross m t := by
  by_cases l : 10^39 < m
  · rw [reject,if_pos l,Bool.not_eq_false',decide_eq_true_eq]
    simp only [below_iff,l,true_and]
    exact ⟨fun ⟨t,_,u⟩ ↦ ⟨t,u⟩,fun ⟨t,w,u⟩ ↦ ⟨t,belongs l u,w,u⟩⟩
  rw [reject,if_neg l]
  simp only [l,false_and,Bool.true_eq_false]

theorem short_iff : H1 ↔ ∀ m, reject m=true := by
  rw [exact_h1]
  constructor
  · intro q m
    by_contra! z
    obtain ⟨_,t,u,v⟩ := (reject_iff (m:=m)).mp (by simpa using z)
    obtain ⟨w,a,d⟩ := outside u
    apply q _ _ w
    rw [← exact_cross (window_iff.mp w),a,d]
    exact v
  intro q b c w h
  obtain ⟨l,u⟩ := inside w
  have e := reject_iff.mpr ⟨l,_,u,(exact_cross (window_iff.mp w)).mpr h⟩
  rw [q] at e
  contradiction

end A366724.Mirror
#check @A366724.Mirror.short_iff
#print axioms A366724.Mirror.belongs
#print axioms A366724.Mirror.reject_iff
#print axioms A366724.Mirror.short_iff
