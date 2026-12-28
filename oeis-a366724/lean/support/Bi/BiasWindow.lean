import BiasVisit
import ChordGrid
namespace A366724.Bias
open Local
open Seven (heading Token value cost change motion)
variable {k d b r : ℤ} {g : Bool}

def bottom (g : Bool) : ℤ := if g then 3100 else 3060
def band (g : Bool) (k a : ℤ) := bottom g*k^3 ≤ 1000*a ∧ 1000*a ≤ 3185*k^3

theorem center (kp : 590 ≤ k) (c : Token k d r) (h : band g k (cost k d r)) :
    Chord.ratio k d ∧ 100*d ≤ 71*k ∧ (g=true → 69*k ≤ 100*d) := by
  obtain ⟨dl,du,rl,ru⟩ := c
  obtain ⟨l,u⟩ := h
  have f := mul_le_mul_of_nonneg_left du (show 0 ≤ 3*k+2 by omega)
  have z := mul_le_mul_of_nonneg_right kp (sq_nonneg k)
  have w := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  have c : 3060*k^3 ≤ 1000*cost k d r := by
    unfold bottom at l
    cases g <;> norm_num at l <;> linarith only [l,show 0 < k^3 by positivity]
  unfold cost at l u c
  have dl68 : 68*k ≤ 100*d := by
    by_contra! g
    have t := Nine.increase (show 0 ≤ 100*d by omega) g.le (show 68*k ≤ 100*k by omega)
    unfold Nine.F at t
    linarith only [t,c,f,z,w,kp,show 0 ≤ d*r by positivity]
  have du71 : 100*d ≤ 71*k := by
    by_contra! g
    have t := Nine.increase (show 0 ≤ 71*k by omega) g.le (show 100*d ≤ 100*k by omega)
    unfold Nine.F at t
    have a := mul_nonneg (show 0 ≤ 3*k+2-6*r by omega) (show 0 ≤ d by omega)
    linarith only [t,u,a,show 0 < k^3 by positivity]

  refine ⟨⟨dl68,by omega⟩,du71,?_⟩
  intro eg
  subst g
  by_contra! n
  have t := Nine.increase (show 0 ≤ 100*d by omega) n.le (show 69*k ≤ 100*k by omega)
  have ff := mul_le_mul_of_nonneg_left n.le (show 0 ≤ 3*k+2 by omega)
  unfold Nine.F at t
  change 3100*k^3 ≤ _ at l
  linarith only [t,l,ff,z,w,kp,show 0 ≤ d*r by positivity]

section Placement
variable {K k v x m n : ℕ} {i a : ℤ}
theorem remains (big : 590 ≤ k) (near : band g k a)
    (lim : headingOK k b) (pi : |i| ≤ 3) :
    ((k:ℤ)+i)^3 ≤ a+change k b i ∧ 10*(a+change k b i) ≤ 39*((k:ℤ)+i)^3 := by
  have kp : (590:ℤ) ≤ k := by omega
  have ki := abs_le.mp pi
  have lo := pow_le_pow_left₀ (by omega : 0 ≤ (k:ℤ)-3)
    (show (k:ℤ)-3 ≤ k+i by omega) 3
  have hi := pow_le_pow_left₀ (by omega : 0 ≤ (k:ℤ)+i)
    (show (k:ℤ)+i ≤ k+3 by omega) 3
  have w := mul_le_mul_of_nonneg_right kp (Int.natCast_nonneg k)
  have gr := mul_le_mul_of_nonneg_right kp (sq_nonneg (k:ℤ))
  obtain ⟨l,r⟩ := abs_le.mp (change_bound (by omega) pi lim)
  have c := near.1
  unfold bottom at c
  have y := near.2
  cases g <;> norm_num at c <;> constructor <;> linarith only [lo,hi,l,r,c,y,w,gr,kp]


theorem choose (_big : 590 ≤ k) (small : 24000*m ≤ (3185-bottom g)*(k:ℤ)^3) (hm : 1 ≤ m) (x v : ℕ) :
    ∃ y : ℤ, (m:ℤ) ∣ y-x ∧ band g k (value k v y) := by
  let a := 3185*(k:ℤ)^3-1000*value k v x
  let q := a/(24000*m)
  have pos : 0 < 24000*(m:ℤ) := by positivity
  have small1 : 24000*(m:ℤ) ≤ (3185-bottom g)*(k:ℤ)^3 := small
  have p : 0 ≤ a-24000*(m:ℤ)*q ∧ a-24000*(m:ℤ)*q < 24000*m := by
    unfold q
    rw [← Int.emod_def]
    exact ⟨Int.emod_nonneg _ pos.ne',Int.emod_lt_of_pos _ pos⟩
  refine ⟨(x:ℤ)-m*q,⟨-q,by ring⟩,?_⟩
  have y : value k v ((x:ℤ)-m*q) = value k v x + 24*m*q := by unfold value;ring
  unfold a at p
  rw [y]
  constructor <;> linarith only [p.1,p.2,small1]


theorem feasible (big : 590 ≤ k) (vk : v+3 ≤ k)
    (sm : 24000*m ≤ (3185-bottom g)*(k:ℤ)^3) (be : headingOK k (heading k n m))
    (left : x < Local.start (k-3)) (right : k+3 < K)
    (hm : 1 ≤ m) (p : ∀ j : ℕ, x+j*m < Local.start K → pos v (x+j*m)) :
    ∃ d r, Token k d r ∧ band g k (cost k d r) ∧ Chord.visits k (heading k n m) d r := by
  obtain ⟨y,md,z⟩ := choose big sm hm x v
  have hits (i : ℤ) (w : |i| ≤ 3) :
      ∃ d t, Token (k+i) d t ∧ cost (k+i) d t = value k v y+change k (heading k n m) i := by
    have ix := abs_le.mp w
    let j := ((k:ℤ)+i).toNat
    have e : (j:ℤ)=k+i := by unfold j;omega
    obtain ⟨fl,fu⟩ := remains big z be w
    have h := motion e y n m v
    rw [← h,← e] at fl fu
    rw [← h,← e]
    refine Chord.select_hit (m:=m) (K:=K) (by omega) (by omega)
      (left.trans_le (start_mono (by omega))) (by omega) p ?_ fl fu
    rw [show y+i*n*m-x=(y-x)+i*n*m by ring]
    exact dvd_add md (dvd_mul_left _ _)
  obtain ⟨d,t,ht,eq⟩ := hits 0 (by decide)
  simp [change] at ht eq
  refine ⟨d,t,ht,by rwa [eq],?_⟩
  intro i wi
  rw [eq]
  exact hits i wi


end Placement
end A366724.Bias
#print axioms A366724.Bias.center
#print axioms A366724.Bias.feasible
