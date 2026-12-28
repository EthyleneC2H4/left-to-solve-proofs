import PinRoom
namespace A366724.Pin
open Local Quartic
variable {K v A k r x m w : ℕ} {u : ℕ → ℕ}

theorem block_use (v0 : K+4 ≤ 2*v)
    (lower : anti K v ≤ 24*m*(v+1)) (upper : 24*m*(v+1) < space K r)
    (g : blocks K r w=true) : 24*m ≤ w := by
  by_contra! bad
  let b := (space K r-1)/(w+1)-1
  have t : v+1 ≤ (space K r-1)/(w+1) := by
    rw [Nat.le_div_iff_mul_le (by omega),mul_comm]
    exact (Nat.mul_le_mul_right _ bad).trans (by omega)
  have d : v ≤ b := by unfold b;omega
  have h : b < K ∧ (2*b < K+4 ∨ space K r ≤ anti K b) := of_decide_eq_true g
  have e := decreasing v0 d h.1
  omega

theorem space_fit (lo : 100 ≤ K) (cap : r ≤ 36) (a : K ≤ A+r)
    (l : start A ≤ x) (h : x+(v+1)*m < start (K+1)) :
    24*m*(v+1) < space K r := by
  have z := (start_mono (show K-r ≤ A by omega)).trans l
  have t : 24*m*(v+1)=24*((v+1)*m) := by ring
  rw [t,space,start_agree (by omega),start_agree (by omega)]
  omega

theorem gap_fit (vk : v < K) (d : Rigid.distance K v ≤ 24*(m:ℤ)) :
    anti K v ≤ 24*m*(v+1) := by
  unfold Rigid.distance at d
  apply Int.ofNat_le.mp
  unfold anti
  push_cast [Nat.cast_sub (by omega : 1 ≤ K-v),Nat.cast_sub vk.le]
  linarith only [mul_le_mul_of_nonneg_right d (by positivity : 0 ≤ (v:ℤ)+1),
    Int.natCast_nonneg v]

structure Sites (K A m : ℕ) : Prop where
  enough : trips K*(24*m) ≤ stepHi (K-4)
  take : ∃ j, 82 ≤ j ∧ A+4 ≤ j ∧ j ≤ K-4 ∧
      stepLo j+24*m ≤ stepHi (K-4)

theorem sites (lo : 100 ≤ K) (hi : K < 600)
    (v0 : K+4 ≤ 2*v) (t : anti K v ≤ 24*m*(v+1)) (sm : m ≤ limitM K)
    (l : start A ≤ x) (h : x+(v+1)*m < start (K+1))
    (hor : 234*(K-1)^2 < 100*m) : Sites K A m := by
  have e := all_good.mp ready_all (K-100) (by omega)
  rw [Nat.add_sub_of_le lo] at e
  simp only [ready,Bool.and_eq_true,decide_eq_true_eq] at e
  obtain ⟨⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,f⟩,g⟩,z,y⟩ := e
  refine ⟨(Nat.mul_le_mul_left _ (Nat.mul_le_mul_left 24 sm)).trans y,?_⟩
  have force {i w} (r : i ≤ 36) (k : K ≤ A+i) (e : blocks K i w=true) : 24*m ≤ w :=
    block_use v0 t (space_fit lo r k l h) e
  suffices ∃ r, 12 ≤ r ∧ A+r ≤ K ∧ 24*m ≤ width K r by
    obtain ⟨r,r0,rk,wd⟩ := this
    refine ⟨leftEnd K r,le_max_left _ _,?_,?_,?_⟩
    · unfold leftEnd;omega
    · unfold leftEnd;omega
    unfold width at wd
    omega
  rcases le_or_gt K (A+11) with s|s
  · have := force (by decide) s a
    omega
  rcases le_or_gt K (A+12) with t0|t0
  · exact ⟨12,le_rfl,by omega,force (by decide) t0 b⟩
  rcases le_or_gt K (A+14) with t1|t1
  · exact ⟨13,by decide,by omega,force (by decide) t1 c⟩
  rcases le_or_gt K (A+19) with t2|t2
  · exact ⟨15,by decide,by omega,force (by decide) t2 d⟩
  rcases le_or_gt K (A+31) with t3|t3
  · exact ⟨20,by decide,by omega,force (by decide) t3 f⟩
  rcases le_or_gt K (A+36) with t4|t4
  · exact ⟨32,by decide,by omega,force (by decide) t4 g⟩
  exact ⟨37,by decide,by omega,(Nat.mul_le_mul_left 24 sm).trans z⟩

end A366724.Pin
#print axioms A366724.Pin.block_use
#print axioms A366724.Pin.sites
