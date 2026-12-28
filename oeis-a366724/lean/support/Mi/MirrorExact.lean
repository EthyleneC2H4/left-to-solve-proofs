import MirrorRound
namespace A366724.Mirror
open A366724.Fiber OMA.R_oeis_a366724_R2
variable {m b c : ℕ}

theorem beta_bounds : 189207115001*beta ≤ 10^12 ∧ 10^12 ≤ 189207115003*beta := by
  have nf := alpha_range.1
  have e : (10^12*alpha)^4=(10^12)^4*2 := by rw [mul_pow,alpha_four]
  have p : 1189207115001 ≤ 10^12*alpha := by
    by_contra! z
    have v := pow_le_pow_left₀ (by positivity) z.le 4
    linarith only [e,v]
  have q : 10^12*alpha ≤ 1189207115003 := by
    by_contra! z
    have v := pow_le_pow_left₀ (by positivity) z.le 4
    linarith only [e,v]
  have g := beta_range.1
  constructor <;> linarith only [mul_le_mul_of_nonneg_right p g,
    mul_le_mul_of_nonneg_right q g,reciprocal]

theorem enters (l : 10^40 ≤ m) : window (start m) (start m+m) := by
  have e : 8*start m ≤ total m ∧ total m < 8*(start m+1) := by unfold start;omega
  have r := rounded m
  have h : 8*(start m:ℝ) ≤ total m := by exact_mod_cast e.1
  have g : (total m:ℝ) < 8*((start m:ℝ)+1) := by exact_mod_cast e.2
  have k : (10:ℝ)^40 ≤ m := by exact_mod_cast l
  have u := mul_le_mul_of_nonneg_left beta_bounds.1 (Nat.cast_nonneg (α:=ℝ) m)
  have v := mul_le_mul_of_nonneg_left beta_bounds.2 (Nat.cast_nonneg (α:=ℝ) m)
  have hi : 189207115*(start m:ℝ) ≤ 10^9*m := by
    linarith only [r.1,h,u,Nat.cast_nonneg (α:=ℝ) (start m)]
  have lo : 10^9*(m:ℝ) ≤ 189207116*start m := by
    linarith only [r.2,g,v,k]
  have a : 189207115*start m ≤ 10^9*m := by exact_mod_cast hi
  have t : 10^9*m ≤ 189207116*start m := by exact_mod_cast lo
  unfold window
  norm_num at l a t ⊢
  omega

theorem huge (a : Cone b c) (z : hits b c) : 10^9989 < near b c := by
  have q := (exact_hit a).mp z
  have w := forced_root a q
  have e : 10 ≤ b := (by decide : (10:ℕ) ≤ 10^40).trans (window_iff.mpr a).1
  have p := (candidate e (by omega) (by rwa [w,show (2*c+1)/2=c by omega])).large
  have t : b ≤ 6*near b c := by exact_mod_cast (moves a).2.1
  by_contra! small
  exact p.not_ge (t.trans ((Nat.mul_le_mul_left 6 small).trans (by decide +kernel)))

theorem express (a : Cone b c) (h : hits b c) :
    endpoint (near b c) = far b c := by
  unfold endpoint
  rw [at_one a h rfl]
  have p := (moves a).1
  unfold far
  omega

def fast (m : ℕ) : Bool :=
  let t := endpoint m
  decide (¬ ((m:ℤ)^2 ∣ shortPoly t-m*shortTilt t ∧
              (t:ℤ)^2 ∣ longPoly m-t*longTilt m))

theorem fast_iff : fast m = true ↔ ¬cross m (endpoint m) := by
  unfold fast cross
  simp only [decide_eq_true_eq]

theorem full : H1 ↔ ∀ m, 10^9989 < m → fast m=true := by
  rw [exact_h1]
  constructor
  · intro h m l
    have w := enters ((by decide +kernel : (10:ℕ)^40 ≤ 10^9989).trans l.le)
    rw [fast_iff]
    intro k
    apply h _ _ w
    rw [← exact_cross (window_iff.mp w)]
    have r : far (start m) (start m+m) = endpoint m := by unfold far endpoint; omega
    rwa [r,show near (start m) (start m+m)=m by unfold near;omega]
  intro h b c w v
  have a := window_iff.mp w
  have s := fast_iff.mp (h _ (huge a v))
  rw [express a v] at s
  exact s ((exact_cross a).mpr v)

end A366724.Mirror
#check @A366724.Mirror.full
#print axioms A366724.Mirror.enters
#print axioms A366724.Mirror.full
