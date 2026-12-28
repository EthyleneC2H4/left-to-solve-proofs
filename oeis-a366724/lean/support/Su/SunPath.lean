import SunRoot
namespace A366724.Sun
open Bend Ladder
noncomputable section
variable {x m v K n : ℕ} {u : ℕ → ℕ}

def stages (u : ℕ → ℕ) : Signal := fun i ↦ u (i+1)
theorem whole (u : ℕ → ℕ) : Whole (wave (stages u)) := by
  intro i
  exact ⟨(u (i+1+1):ℤ)-u (i+1),by unfold wave stages;push_cast;rfl⟩

theorem first_moment (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (d : 10*n+1 ≤ v) (fee : (64*(v+1)*2^(4*n))^3 ≤ K^2) :
    1 ≤ plain (wave (stages u)) n := by
  have h : v+1 ≤ (v+1)^4*(v+1-v) := by
    rw [show v+1-v=1 by omega,mul_one]
    exact Nat.le_self_pow (by decide) _
  have q := built hv hm p e le_rfl h
  have r : ∀ j ≤ v, stages u j=points v u (v-j) := by
    intro j jv
    unfold stages points
    rw [show v+1-(v-j)=j+1 by omega]
  rw [plain_eq,reflected r (by omega : 6*n+4*n+1 ≤ v)]
  exact q.positive (by omega) (rate hv hm p e fee)

theorem fits (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (d : 10*n+1 ≤ v) :
    Near K (4*(v+1:ℝ)) (wave (stages u)) (signal root (x+m) m) (10*n) ∧
    root (x+m+m)-root (x+m) ≤ K := by
  have h : v+1 ≤ (v+1)^4*(v+1-v) := by
    rw [show v+1-v=1 by omega,mul_one]
    exact Nat.le_self_pow (by decide) _
  have q := built hv hm p e le_rfl h
  have scale (i : ℕ) (t : i ≤ v) :
      0 ≤ (u (i+1):ℝ)+1/2-root (x+(i+1)*m) ∧
      (K:ℝ)*((u (i+1):ℝ)+1/2-root (x+(i+1)*m)) ≤ 4*(v+1:ℝ) := by
    have f := q.edge (v-i) (by omega)
    unfold points view at f
    rw [show v+1-(v-i)=i+1 by omega,Nat.cast_add,Nat.cast_one] at f
    exact f
  constructor
  · refine ⟨q.kp.le,?_⟩
    intro i j
    obtain ⟨a,b⟩ := scale i (by omega)
    obtain ⟨c,f⟩ := scale (i+1) (by omega)
    unfold wave stages signal
    rw [show x+m+(i+1)*m=x+(i+1+1)*m by ring,show x+m+i*m=x+(i+1)*m by ring,
      ← abs_of_pos q.kp,← abs_mul,abs_le]
    have z := mul_nonneg q.kp.le a
    have w := mul_nonneg q.kp.le c
    constructor <;> linarith only [z,w,b,f]
  have y := (scale 1 (by omega)).1
  rw [show x+(1+1)*m=x+m+m by ring] at y
  have k : (u (1+1):ℝ) ≤ K := by
    exact_mod_cast (Cross.path_mono p (show 1+1 ≤ v+1 by omega) le_rfl).trans_eq e.symm
  linarith only [k,y,unit_root (x+m)]

theorem growth (hv : 321 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : 3125^((v-1)/10) ≤ 2*K := by
  let n := (v-1)/10
  have sn : 10*n+1 ≤ v := by unfold n;omega
  have b := exp25 (by omega) hm p e
  obtain ⟨g,h,t⟩ := budget b (show 32 ≤ n by unfold n;omega) sn (by unfold n;omega)
  have one := first_moment (by omega) hm p e sn g
  obtain ⟨a,s⟩ := fits (by omega) hm p e sn
  have kp : (0:ℝ) < K := by exact_mod_cast (lt_of_lt_of_le (by positivity) b)
  obtain ⟨r,w,q⟩ := doubled
  have y := exactness (whole u) one a kp (by positivity)
    (by exact_mod_cast h) (by exact_mod_cast t) moving q w s
  exact_mod_cast y

theorem exponential (hv : 321 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : 5^v ≤ (6250*K)^2 := by
  have w := Nat.pow_le_pow_left (growth hv hm p e) 2
  have y : 5^v ≤ 5^(10*((v-1)/10)+10) :=
    Nat.pow_le_pow_right (by decide) (by omega)
  apply y.trans
  rw [pow_add,pow_mul]
  rw [show ((3125:ℕ)^((v-1)/10))^2=(5^10)^((v-1)/10) by
    rw [← pow_mul,← pow_mul,show (3125:ℕ)=5^5 by decide,← pow_mul,
      show 5*((v-1)/10*2)=10*((v-1)/10) by omega]] at w
  linarith only [w]

end
end A366724.Sun
#check @A366724.Sun.growth
#print axioms A366724.Sun.growth
#print axioms A366724.Sun.exponential
