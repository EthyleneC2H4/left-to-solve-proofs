import SoundLimits

/- SoundShift -/
section
namespace A366724.Sound
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest
variable {x w : ℂ → ℂ} {θ t r : ℝ} {m y : ℤ}
variable {a b c d k U X M L V : ℝ}

theorem residual (s : 100 ≤ M) (r : X^3-a*X*M^2-b*M^3=c)
    (e : θ^3=a*θ+b) (l : k*M ≤ X) (p : k ≤ θ) (h : 0 ≤ k)
    (u : 0 < c) (v : c < 10*(3*k^2-a)*M) :
    0 < X-θ*M ∧ X-θ*M < 1/10 := by
  have g : 0 < M := by linarith only [s]
  have t := mul_le_mul_of_nonneg_right p g.le
  have z := mul_nonneg h g.le
  have L := pow_le_pow_left₀ z l 2
  have R := pow_le_pow_left₀ z t 2
  have C := mul_le_mul l t z (z.trans l)
  let D := X^2+X*(θ*M)+(θ*M)^2-a*M^2
  have w : (3*k^2-a)*M*M ≤ D := by
    unfold D
    linarith only [L,R,C]
  have q : 0 < (3*k^2-a)*M := by linarith only [u,v]
  have n := mul_le_mul_of_nonneg_left s q.le
  have dp : 0 < D := (mul_pos q g).trans_le w
  have f : (X-θ*M)*D=c := by
    unfold D
    linear_combination r - M^3 * e
  constructor
  · exact pos_of_mul_pos_left (f.symm ▸ u) dp.le
  apply lt_of_mul_lt_mul_right _ dp.le
  linarith only [v,w,n,f]

end
end A366724.Sound
#print axioms A366724.Sound.residual
end

/- SoundGap -/
section
namespace A366724.Sound
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest
variable {x w : ℂ → ℂ} {θ t r : ℝ} {m y : ℤ}
variable {a b c d k U X M L V : ℝ}

def Near (m x y : ℝ) := x ≠ y ∧ |x-y| * m ≤ 2^255

theorem near_frac (bp : 0 < b) (dp : 0 < d) (e : 0 < a*d-c*b)
    (u : (a*d-c*b)*M ≤ 2^255*(b*d)) : Near M (a/b) (c/d) := by
  have p := mul_pos bp dp
  have v : a/b-c/d=(a*d-c*b)/(b*d) := by
    rw [div_sub_div _ _ bp.ne' dp.ne',mul_comm c]
  have g : 0 < a/b-c/d := by rw [v];exact div_pos e p
  refine ⟨(sub_pos.mp g).ne',?_⟩
  rwa [abs_of_pos g,v,div_mul_eq_mul_div,div_le_iff₀ p]

theorem low.near (h : low θ) (s : 100 ≤ M) (p : 8*M < X) (q : X < 9*M)
    (e : X^3-47*X*M^2-144*M^3-29*X+192=0) :
    Near M (1024*(5*X+126*M-318)/(51144*X-207432*M-412680)) (bayLimit θ) := by
  obtain ⟨v,u⟩ := residual (k:=8) (c:=29*X-192) s (by linarith only [e]) h.2.2
    p.le h.1 (by norm_num) (by linarith only [s,p]) (by linarith only [s,q])
  obtain ⟨l,t,_⟩ := h
  have b : M ≤ 51144*X-207432*M-412680 := by linarith only [s,p]
  have d : 1 ≤ right θ := by unfold right;linarith only [l]
  have mp : 0 < M := by linarith only [s]
  have bp := mp.trans_le b
  have dp := zero_lt_one.trans_le d
  unfold bayLimit
  apply near_frac bp dp
  · unfold left right
    linarith only [u,t]
  have k : 1024*(5*X+126*M-318)*right θ -
      1024*left θ*(51144*X-207432*M-412680) ≤ 2^255 := by
    unfold left right
    linarith only [v,l]
  exact (mul_le_mul_of_nonneg_right k mp.le).trans (mul_le_mul_of_nonneg_left
    (b.trans (le_mul_of_one_le_right bp.le d)) (by positivity))

end
end A366724.Sound
#print axioms A366724.Sound.near_frac
#print axioms A366724.Sound.low.near
end

/- SoundSlope -/
section
namespace A366724.Sound
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest
variable {x w : ℂ → ℂ} {θ t r : ℝ} {m y : ℤ}
variable {a b c d k U X M L V : ℝ}

def place (X M : ℝ) := (55*M-63)/(55*X-450)

theorem high.placed (h : high θ) (s : 100 ≤ M) (p : 14*M < X) (q : X < 15*M)
    (e : X^3-111*X*M^2-1600*M^3-261*X+5184=0) :
    6/100 ≤ place X M ∧ place X M < 1/θ ∧ 1/θ ≤ 7/100 ∧
    (1/θ-place X M)*M ≤ 1 := by
  obtain ⟨v,u⟩ := residual (k:=14) (c:=261*X-5184) s (by linarith only [e]) h.2.2
    p.le (by linarith only [h.1]) (by norm_num)
    (by linarith only [s,p]) (by linarith only [s,q])
  obtain ⟨l,t,_⟩ := h
  have z : 700*M ≤ 55*X-450 := by linarith only [s,p]
  have mp : 0 < M := by linarith only [s]
  have bp : 0 < 55*X-450 := by linarith only [mp,z]
  have tp : 0 < θ := by linarith only [l]
  unfold place
  rw [le_div_iff₀ bp,div_lt_div_iff₀ bp tp,div_le_iff₀ tp,
    div_sub_div _ _ tp.ne' bp.ne']
  refine ⟨by linarith only [q,s],by linarith only [v,l],by linarith only [l],?_⟩
  rw [div_mul_eq_mul_div,div_le_iff₀ (mul_pos tp bp)]
  have d : 1*(55*X-450)-θ*(55*M-63) ≤ 500 := by linarith only [u,t]
  linarith only [mul_le_mul_of_nonneg_right d mp.le, mul_le_mul l z
    (by positivity) tp.le,mp]

def num (u : ℝ) :=
  155206348000*u^3+27425917200*u^2+569055520*u+92290352-439441090000*u^4
def den (u : ℝ) :=
  160650*u+10891-(96103125*u^4+13590250*u^3+2606475*u^2)

end
end A366724.Sound
#print axioms A366724.Sound.high.placed
end

/- SoundVary -/
section
namespace A366724.Sound
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest
variable {x w : ℂ → ℂ} {θ t r : ℝ} {m y : ℤ}
variable {a b c d k U X M L V : ℝ}

theorem box (l : 6/100 ≤ U) (h : U ≤ 7/100) :
    1 ≤ num U ∧ num U ≤ 10^10 ∧ 0 < den U ∧ den U ≤ 10^6 := by
  have g := (show (0:ℝ) ≤ 6/100 by norm_num)
  have u := pow_le_pow_left₀ g l 2
  have v := pow_le_pow_left₀ g l 3
  have w := pow_le_pow_left₀ g l 4
  have p := pow_le_pow_left₀ (g.trans l) h 2
  have q := pow_le_pow_left₀ (g.trans l) h 3
  have r := pow_le_pow_left₀ (g.trans l) h 4
  unfold num den
  exact ⟨by linarith,by linarith,by linarith,by linarith⟩

theorem slopes (l : 6/100 ≤ U) (h : U < V) (b : V ≤ 7/100) :
    0 < num V-num U ∧ num V-num U ≤ 10^13*(V-U) ∧
    0 < den U-den V ∧ den U-den V ≤ 10^10*(V-U) := by
  have up : 0 ≤ U := by linarith only [l]
  have vp := up.trans h.le
  have d := sub_pos.mpr h
  have A : 12/100*(V-U) ≤ V^2-U^2 := by
    linarith only [mul_le_mul_of_nonneg_right
      (show 12/100 ≤ V+U by linarith only [l,h]) d.le]
  have B : V^2-U^2 ≤ 14/100*(V-U) := by
    linarith only [mul_le_mul_of_nonneg_right
      (show V+U ≤ 14/100 by linarith only [h,b]) d.le]
  have u := pow_le_pow_left₀ up (h.le.trans b) 2
  have v := pow_le_pow_left₀ vp b 2
  have p := sub_nonneg.mpr (pow_le_pow_left₀ up h.le 2)
  have q := sub_nonneg.mpr (pow_le_pow_left₀ up h.le 3)
  have r := sub_nonneg.mpr (pow_le_pow_left₀ up h.le 4)
  have C : V^3-U^3 ≤ 1*(V-U) := by
    linarith only [mul_le_mul_of_nonneg_right b p,mul_le_mul_of_nonneg_right u d.le,B,d]
  have D : V^4-U^4 ≤ 14/10000*(V-U) := by
    linarith only [mul_le_mul_of_nonneg_right (add_le_add v u) p,B,d]
  unfold num den
  refine ⟨?_,?_,?_,?_⟩ <;> linarith only [A,B,C,D,p,q,r,d]

end
end A366724.Sound
#print axioms A366724.Sound.box
#print axioms A366724.Sound.slopes
end

/- SoundClose -/
section
namespace A366724.Sound
open Finset Polynomial Orchid Rind Filter
open scoped Topology
noncomputable section

open Wisp Seam Stem Lilt Hawk Crest
variable {x w : ℂ → ℂ} {θ t r : ℝ} {m y : ℤ}
variable {a b c d k U X M L V : ℝ}

def frac (u : ℝ) := 8100*den u/num u

theorem vary (s : 100 ≤ M) (l : 6/100 ≤ U) (h : U < V) (b : V ≤ 7/100)
    (k : (V-U)*M ≤ 1) : Near M (frac U) (frac V) := by
  obtain ⟨p,f,q,g⟩ := box l (h.le.trans b)
  obtain ⟨t,_,_,_⟩ := box (l.trans h.le) b
  obtain ⟨A,B,C,D⟩ := slopes l h b
  have r := zero_lt_one.trans_le p
  have w := zero_lt_one.trans_le t
  have u : 0 ≤ M := by linarith only [s]
  unfold frac
  apply near_frac r w
  · linarith only [mul_pos A q,mul_pos C r]
  have d : 8100*den U*num V-8100*den V*num U ≤ 2^255*(V-U) := by
    linarith only [mul_le_mul B g q.le (by have := sub_pos.mpr h;positivity),
      mul_le_mul D f r.le (by have := sub_pos.mpr h;positivity),h]
  apply (mul_le_mul_of_nonneg_right d u).trans
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left (k.trans (one_le_mul_of_one_le_of_one_le p t)) (by positivity)

theorem high.frac_eq (h : high θ) : valeLimit θ=frac (1/θ) := by
  have p : 0 < θ := by linarith only [h.1]
  have n : den (1/θ)=bottom θ/θ^4 := by
    unfold den bottom
    field_simp
  have u : num (1/θ)=top θ/θ^4 := by
    unfold num top
    field_simp
  rw [frac,valeLimit,n,u,← mul_div_assoc,div_div_div_cancel_right₀ (by positivity : θ^4 ≠ 0)]

theorem high.near (h : high θ) (s : 100 ≤ M) (p : 14*M < X) (q : X < 15*M)
    (e : X^3-111*X*M^2-1600*M^3-261*X+5184=0) :
    Near M (frac (place X M)) (valeLimit θ) := by
  rw [h.frac_eq]
  obtain ⟨l,v,b,k⟩ := h.placed s p q e
  exact vary s l v b k

end
end A366724.Sound
#print axioms A366724.Sound.vary
#print axioms A366724.Sound.high.frac_eq
#print axioms A366724.Sound.high.near
end
