import DateHit
namespace A366724.Dates
open Local
variable {v k x y m t : ℕ}

theorem badge : Pin.all (fun a ↦ Pin.all (fun b ↦
    tiny (a+1) b == (mask 7 (a+1)).testBit (b+a)) 70) 2=true := by decide +kernel

theorem early (a : 1 ≤ v) (b : v ≤ 2) (t : y < 70) (e : y+v=x+1) :
    mark v y=true ↔ pos v x := by
  have h := Pin.all_good.mp (Pin.all_good.mp badge (v-1) (by omega)) y t
  rw [beq_iff_eq,Nat.sub_add_cancel a,show y+(v-1)=x by omega] at h
  have s : x < start 7 := by
    have g : 71 < start 7 := by decide +kernel
    omega
  rw [mark,if_pos t,h,mask_iff (by decide : 2 ≤ 7),and_iff_left s]

theorem back (hv : 1 ≤ v) (h : mark v y=true) (e : y+v=x+1) : pos v x := by
  rcases lt_or_ge y 70 with t|t
  · have b : v ≤ 2 := by
      have z := h
      rw [mark,if_pos t,tiny,decide_eq_true_eq] at z
      rcases z with ⟨eq,_⟩|⟨eq,_⟩ <;> omega
    exact (early hv b t e).mp h
  exact from_mark t h e

theorem low_label (hv : 1 ≤ v) (vb : v ≤ 2)
    (p : pos v x) (e : y+v=x+1) : mark v y=true := by
  rcases lt_or_ge y 70 with a|a
  · exact (early hv vb a e).mpr p
  rcases p with ⟨t,_⟩|⟨k,o,pk,eq,g⟩
  · omega
  have l : 6 ≤ k := by
    by_contra! h
    have b := (in_phase pk g).2.2
    have z := start_mono (show k+1 ≤ 6 by omega)
    rw [show start 6=69 by decide +kernel] at z
    omega
  have h : Cross.located v x k := by
    refine ⟨o,pk,?_,?_⟩
    · rw [start_agree pk]
      omega
    exact (by unfold slot at g; simp only [span_agree] at g;exact g)
  have d := Nat.pow_le_pow_left vb 3
  norm_num at d
  exact (read l hv (by omega) (by omega) (Or.inl vb) h e).2.2

theorem forward (hv : 1 ≤ v) (hm : 1 ≤ m) (p : line v x m)
    (e : y+v=x+1) : ∀ i ≤ v+1, mark v (y+i*m)=true := by
  rcases le_or_gt v 2 with b|b
  · exact fun i hi ↦ low_label hv b (p i hi) (by omega)
  have full (i : ℕ) : ∃ k, Cross.located v (x+min i (v+1)*m) k :=
    packed_other (by omega : 2 ≤ v) (p _ (min_le_right _ _))
  choose u loc using full
  have path : Cross.path v x m u := by
    intro i hi
    simpa only [min_eq_left hi] using loc i
  have v0 : 9*v ≤ v^3 := by
    have q := Nat.pow_le_pow_left b 2
    have c := Nat.mul_le_mul_left v q
    linarith only [c]
  intro i hi
  obtain ⟨big,h⟩ := Opening.all_large b hm path hi
  exact (read (by omega : 6 ≤ u i) hv (by omega) h (Or.inr big) (path i hi)
    (by omega : (y+i*m)+v=(x+i*m)+1)).2.2

end A366724.Dates
#print axioms A366724.Dates.back
#print axioms A366724.Dates.forward
