import PlaceOne
namespace A366724.RowTest
open Local

variable {K k m D j L P Q v : ℕ} {rev : Bool}

theorem lock_one (large : 500 ≤ K) (ak : K ≤ k+1) (bk : k ≤ K)
    (bottom : K ≤ 10*j) (top : 2*j ≤ K) : lock k rev j 1 := by
  let d : ℤ := if rev then (j:ℤ)+3*1 else k+1-j
  have h : (K:ℤ)+30 ≤ 10*d := by unfold d; split <;> omega
  have c : 53 ≤ d := by omega
  have u := mul_nonneg (show 0 ≤ d-53 by omega) (show 0 ≤ d-3 by omega)
  change barred k d 1
  refine ⟨by decide,by omega,?_,?_⟩
  · linarith only [u,c]
  · linarith only [u,c,h,show (k:ℤ) ≤ K by omega]

theorem short_grid (g : Grid k m rev L) (large : 500 ≤ K) (ak : K ≤ k+1) (bk : k ≤ K)
    (hm : K ≤ m) (lo : K^2 ≤ 10*D) (hi : 40*D ≤ 9*K^2)
    (step : D=m ∨ (D=2*m ∧ 5*D ≤ K^2)) : 40*L < 19*m*K := by
  obtain ⟨j,c,d,s,prev,r⟩ := place large ak bk lo hi
  have fit := side_size large ak c d s prev step
  refine bounded_end (by omega) (by omega) bk fit ?_
  by_contra! cap
  have h := Local.span_mono k (show j ≤ j+7 by omega)
  obtain ⟨y,low,near,co⟩ := next_hit (by omega : 1 ≤ m) (h.trans cap)
  have mD : m ≤ D := by omega
  have md : m ∣ D := by
    rcases step with e|⟨e,_⟩
    · rw [e]
    · rw [e]; exact dvd_mul_left _ _
  have z : y ≤ Local.span k (j+1) := by
    rw [span_step];unfold width at r;omega
  refine seven g md (by decide : 1 ≤ 1) (by omega) (by omega) co low z cap
    ?_ ?_ (lock_one large ak bk c (by omega)) (lock_one large ak bk (by omega) (by omega))
  · intro i a b
    rw [span_step]
    exact Nat.add_le_add_left (r.trans (wider a (by omega))) _
  rw [show j+6*1-1=j+5 by omega]
  exact five large bk ak lo c d prev

theorem Band.medium (a : Band K v m P Q) (high : 500 ≤ K)
    (base : 7*K^2 ≤ 100*m) (top : 40*m ≤ 9*K^2) : False := by
  rcases le_or_gt (K^2) (10*m) with lo|lo
  · exact both a high
      (short_grid a.front high (by omega) le_rfl a.hm lo top (Or.inl rfl))
      (short_grid a.back high (by omega) (by omega) a.hm lo top (Or.inl rfl))
  have lb : K^2 ≤ 10*(2*m) := by omega
  have ub : 40*(2*m) ≤ 9*K^2 := by omega
  have e : 2*m=m ∨ (2*m=2*m ∧ 5*(2*m) ≤ K^2) := Or.inr ⟨rfl,by omega⟩
  exact both a high
    (short_grid a.front high (by omega) le_rfl a.hm lb ub e)
    (short_grid a.back high (by omega) (by omega) a.hm lb ub e)
end A366724.RowTest
#print axioms A366724.RowTest.Band.medium
