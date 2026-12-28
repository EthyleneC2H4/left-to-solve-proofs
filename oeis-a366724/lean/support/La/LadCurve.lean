import LadRate
namespace A366724.Ladder
open Bend
variable {K L v x m d B : ℕ} {u : ℕ → ℕ}

noncomputable def points (v : ℕ) (u : ℕ → ℕ) (i : ℕ) : ℝ := u (v+1-i)
noncomputable def view (v x m i : ℕ) := root (x+(v+1-i)*m)

theorem built (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (lv : L ≤ v) (lb : v+1 ≤ B^4*(v+1-L)) :
    Route (points v u) (view v x m) K B (step (x+(v+1)*m) m) L := by
  have a := Step2048.distant (by omega : 2 ≤ v) hm p
  let t := x+(v+1)*m
  have h : 0 < (stamp t:ℝ) := by unfold stamp;positivity
  refine ⟨?_,by positivity,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · exact_mod_cast (show 0 < K by omega)
  · change 0 < 24*(m:ℝ)/stamp t
    positivity
  · have u1 := climb (show 1*m ≤ x+(v+1)*m by rw [Nat.succ_mul v];omega)
    simpa only [Nat.cast_one,one_mul] using u1
  · intro i hi
    have z := (length hv hm p e hi lv lb).1
    unfold points
    exact_mod_cast (show 1 ≤ u (v+1-i) by omega)
  · intro i
    use (u (v+1-i) : ℤ)
    simp [points]
  · intro i hi
    have z := Cross.all_distinct (by omega : 2 ≤ v) hm p (by omega)
      (show v+1-(i+1) < v+1-i by omega) (by omega)
    unfold points
    rw [le_sub_iff_add_le]
    exact_mod_cast (show 1+u (v+1-(i+1)) ≤ u (v+1-i) by omega)
  · intro i _
    unfold view root stamp
    positivity
  · intro i hi
    obtain ⟨l,w,h⟩ := length hv hm p e hi lv lb
    exact center (by omega) l w (p _ (by omega)) h
  intro i hi
  unfold view
  rw [root_pow,root_pow,root_pow]
  change _=24*(m:ℝ)/stamp t*stamp t
  rw [div_mul_cancel₀ _ h.ne']
  rw [show v+1-i=v+1-(i+1)+1 by omega,Nat.succ_mul]
  unfold stamp
  push_cast
  ring

theorem count (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (lv : L ≤ v) (lb : v+1 ≤ B^4*(v+1-L))
    (budget : (64*B*2^d)^3 ≤ K^2) : pile L (d+1) ≤ K := by
  have h := (built hv hm p e lv lb).force (rate hv hm p e budget)
  rw [points,Nat.sub_zero,← e] at h
  exact_mod_cast h
end A366724.Ladder
#print axioms A366724.Ladder.count
