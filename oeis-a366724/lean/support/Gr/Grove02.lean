import LiltDelta
import LiltSymmetry
import Mathlib.Analysis.Complex.ExponentialBounds
import LiltReflect

/- SeamFormula -/
section
namespace A366724.GroveSeam
open Lilt
noncomputable section
variable {F : Type} [CommRing F]

def d1 (b c y : F) := -2*b*y-4*c*y^2
def d2 (a b c y : F) := (b^2-4*a*c)*y^2-4*c*y
def n1 (a b y : F) := 1+2*a*y+b*y^2
def n2 (b c y : F) := b*y+2*c*y^2

def qterm (x d e : F) := 1+d*x+e*x^2
def pterm (x w y u n m : F) := y+n*x+m*x^2+2*w*u

def skew (x y d e n m : F) := (n-y*d)+2*(m-y*e)*x+(m*d-n*e)*x^2
def fine (a b c x d e : F) :=
  1+(2*a-d)*x+3*(b-e)*x^2+(4*c+b*d-2*a*e)*x^3+(2*c*d-b*e)*x^4

theorem bottom (a b c x y : F) :
    base a b c x y=qterm x (d1 b c y) (d2 a b c y) := by
  unfold base qterm d1 d2
  ring

theorem top (a b c x w y u : F) :
    shift a b c x w y u=pterm x w y u (n1 a b y) (n2 b c y) := by
  unfold shift mix pterm n1 n2
  ring

theorem first (a b c x y : F) :
    dm a b c x y*base a b c x y - db a b c x y*mix a b c x y =
      skew x y (d1 b c y) (d2 a b c y) (n1 a b y) (n2 b c y) := by
  unfold dm db base mix skew d1 d2 n1 n2
  ring

theorem second (a b c x y : F) :
    Lilt.slope a b c x*base a b c x y - 2*rhs a b c x*db a b c x y =
      fine a b c x (d1 b c y) (d2 a b c y) := by
  unfold Lilt.slope rhs curve base db fine d1 d2
  ring

def addition (a b c x w y u : F) :=
    w*skew x y (d1 b c y) (d2 a b c y) (n1 a b y) (n2 b c y)+
    u*fine a b c x (d1 b c y) (d2 a b c y)

theorem combine {a b c x w y u z v : F}
    (f : w^2=rhs a b c x)
    (g : base a b c x y*z=shift a b c x w y u)
    (h : db a b c x y*w*z+base a b c x y*v=dm a b c x y*w+Lilt.slope a b c x*u) :
    base a b c x y^2 * v=addition a b c x w y u := by
  rw [addition,← first,← second,← f]
  unfold shift at g
  linear_combination base a b c x y*h - db a b c x y*w*g

end
end A366724.GroveSeam
#print axioms A366724.GroveSeam.first
#print axioms A366724.GroveSeam.second
#print axioms A366724.GroveSeam.combine
end

/- StemDouble -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

variable {R : Type} [CommRing R]

def bot (a b c x : R) := base a b c x x

def botD (a b c x : R) := -4*b*x-24*c*x^2+4*(b^2-4*a*c)*x^3

def top (a b c x : R) := 4*rhs a b c x

def step (a b c x : R) :=
  Lilt.slope a b c x * bot a b c x - rhs a b c x * botD a b c x

def high (a b c p q : R) := 4*p*(q^3+a*p*q^2+b*p^2*q+c*p^3)
def low (a b c p q : R) := (q^2-b*p^2)^2-4*c*p^2*(2*p*q+a*p^2)

theorem bot_expand (a b c x : R) :
    bot a b c x=1-2*b*x^2-8*c*x^3+(b^2-4*a*c)*x^4 := by
  unfold bot base
  ring

theorem high_id (a b c v q : R) :
    high a b c (v*q) q=top a b c v*q^4 := by
  unfold high top rhs curve
  ring

theorem low_id (a b c v q : R) :
    low a b c (v*q) q=bot a b c v*q^4 := by
  unfold low bot base
  ring

set_option maxHeartbeats 2000000 in
theorem doubling_law (a b c x : R) :
    high a b c (top a b c x) (bot a b c x)=16*rhs a b c x*step a b c x^2 := by
  unfold high top step Lilt.slope rhs curve botD
  rw [bot_expand]
  ring

theorem keep {a b c x y : R} [IsDomain R]
    (e : y*bot a b c x=top a b c x) (four : (4:R) ≠ 0) :
    rhs a b c y*bot a b c x^4=4*rhs a b c x*step a b c x^2 := by
  have k := high_id a b c y (bot a b c x)
  rw [e,doubling_law] at k
  unfold top at k
  apply mul_left_cancel₀ four
  linear_combination -k

end
end A366724.GroveStem
#print axioms A366724.GroveStem.bot_expand
#print axioms A366724.GroveStem.high_id
#print axioms A366724.GroveStem.low_id
#print axioms A366724.GroveStem.doubling_law
#print axioms A366724.GroveStem.keep
end

/- StemPos -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

structure Params (a b c : ℝ) : Prop where
  small : |a| ≤ 1/100
  first : -1 ≤ b
  upper : b ≤ -1/20
  second : -1 ≤ c
  neg : c ≤ -1/4
  discr : 0 ≤ b^2-4*a*c
  limit : a+b+c ≤ -1

variable {a b c x : ℝ}

theorem Params.den (p : Params a b c) (h : 0 ≤ x) : 1 ≤ bot a b c x := by
  rw [bot_expand]
  have f : 0 ≤ -2*b := by linarith only [p.upper]
  have g : 0 ≤ -8*c := by linarith only [p.neg]
  linarith only [mul_nonneg f (sq_nonneg x),mul_nonneg g (pow_nonneg h 3),
    mul_nonneg p.discr (pow_nonneg h 4)]

theorem Params.limitX (p : Params a b c) (e : 0 ≤ rhs a b c x) : x ≤ 1 := by
  by_contra! z
  have x₀ : 0 < x := by linarith only [z]
  have v : x ≤ x^2 := by nlinarith
  have u : x ≤ x^3 := by nlinarith [mul_le_mul_of_nonneg_right v x₀.le]
  have t : 0 ≤ curve a b c x := nonneg_of_mul_nonneg_right e x₀
  unfold curve at t
  linarith only [z,t,mul_le_mul_of_nonneg_right p.limit x₀.le,
    mul_le_mul_of_nonpos_left v (by linarith only [p.upper] : b ≤ 0),
    mul_le_mul_of_nonpos_left u (by linarith only [p.neg] : c ≤ 0)]

def twice {R : Type} [Field R] (a b c x : R) := top a b c x / bot a b c x

theorem Params.forward (p : Params a b c) (h : 0 ≤ x) (e : 0 ≤ rhs a b c x) :
    0 ≤ twice a b c x ∧ 0 ≤ rhs a b c (twice a b c x) := by
  have d : 0 < bot a b c x := lt_of_lt_of_le zero_lt_one (p.den h)
  refine ⟨div_nonneg (show 0 ≤ 4*rhs a b c x by positivity) d.le,?_⟩
  have eq : twice a b c x*bot a b c x=top a b c x := div_mul_cancel₀ _ d.ne'
  apply nonneg_of_mul_nonneg_left _ (pow_pos d 4)
  rw [keep eq (by norm_num)]
  positivity

theorem Params.gate (p : Params a b c) (h : |x| ≤ 1/4) : 0 < curve a b c x := by
  have b₁ : |b| ≤ 1 := abs_le.mpr ⟨p.first,by linarith only [p.upper]⟩
  have c₁ : |c| ≤ 1 := abs_le.mpr ⟨p.second,by linarith only [p.neg]⟩
  have r := mul_le_mul p.small h (abs_nonneg _) (by norm_num)
  have s := mul_le_mul b₁ (pow_le_pow_left₀ (abs_nonneg _) h 2) (by positivity) zero_le_one
  have t := mul_le_mul c₁ (pow_le_pow_left₀ (abs_nonneg _) h 3) (by positivity) zero_le_one
  rw [← abs_mul,abs_le] at r
  rw [← abs_pow,← abs_mul,abs_le] at s t
  unfold curve
  linarith only [r.1,s.1,t.1]

end
end A366724.GroveStem
#print axioms A366724.GroveStem.Params.den
#print axioms A366724.GroveStem.Params.limitX
#print axioms A366724.GroveStem.Params.forward
#print axioms A366724.GroveStem.Params.gate
end

/- StemForce -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

variable {a b c t y : ℝ}

theorem Params.drive (p : Params a b c) (h : 0 ≤ t) (l : t ≤ 1/4) :
    1/2 ≤ Lilt.slope a b c t := by
  have a₁ := (abs_le.mp p.small).1
  have e : t^2 ≤ 1/16 := by linarith only [pow_le_pow_left₀ h l 2]
  have v : t^3 ≤ 1/64 := by linarith only [pow_le_pow_left₀ h l 3]
  unfold Lilt.slope
  linarith only [l,e,v,mul_le_mul_of_nonneg_right a₁ h,
    mul_le_mul_of_nonneg_right p.first (sq_nonneg t),
    mul_le_mul_of_nonneg_right p.second (pow_nonneg h 3)]

theorem Params.cut (p : Params a b c) (h : 0 ≤ t) (l : t ≤ 1) :
    Lilt.slope a b c t + 1 ≤ 4*curve a b c t := by
  have a₁ := (abs_le.mp p.small).1
  have f : t^2 ≤ 1 := by linarith only [pow_le_pow_left₀ h l 2]
  unfold Lilt.slope curve
  linarith only [l,f,mul_le_mul_of_nonneg_right a₁ h,
    mul_le_mul_of_nonneg_right p.first (sq_nonneg t)]

theorem Params.bounded (p : Params a b c) (h : 0 ≤ t) (l : t ≤ 1)
    (v : y^2=rhs a b c t) : |y| ≤ 2 := by
  have b₀ : b ≤ 0 := by linarith only [p.upper]
  have c₀ : c ≤ 0 := by linarith only [p.neg]
  have u := (abs_le.mp p.small).2
  unfold rhs curve at v
  have e : y^2 ≤ 2 := by
    linarith only [v,l,pow_le_pow_left₀ h l 2,mul_le_mul_of_nonneg_right u (sq_nonneg t),
      mul_nonpos_of_nonpos_of_nonneg b₀ (pow_nonneg h 3),
      mul_nonpos_of_nonpos_of_nonneg c₀ (pow_nonneg h 4)]
  rw [abs_le]
  constructor <;> nlinarith only [e]

theorem Params.brake (p : Params a b c) (h : 1/4 ≤ t) (l : t ≤ 1) (w : 0 ≤ y)
    (v : y^2=rhs a b c t) : Lilt.slope a b c t-32*y ≤ -1 := by
  have g : 0 < t := by linarith
  have t₀ : 0 ≤ curve a b c t :=
    nonneg_of_mul_nonneg_right (show 0 ≤ rhs a b c t by rw [← v];positivity) g
  have u := (abs_le.mp (p.bounded g.le l v)).2
  unfold rhs at v
  linarith only [p.cut g.le l,v,mul_le_mul_of_nonneg_right h t₀,
    mul_le_mul_of_nonneg_left u w]

theorem Params.last (p : Params a b c) (h : 1/4 ≤ t) (e : curve a b c t=0)
    (z : 0 ≤ rhs a b c y) : y ≤ t := by
  by_contra! l
  have t₀ : 0 < t := by linarith
  have k : 0 ≤ curve a b c y := nonneg_of_mul_nonneg_right z (t₀.trans l)
  have a₁ := (abs_le.mp p.small).2
  have r : a + b*(t+y)+c*(t^2+t*y+y^2) < 0 := by
    linarith only [a₁,h,l,mul_le_mul_of_nonneg_right p.upper
      (by linarith only [h,l] : 0 ≤ t+y),
      mul_nonpos_of_nonpos_of_nonneg (by linarith only [p.neg] : c ≤ 0)
        (by have : 0 < y := t₀.trans l;positivity : 0 ≤ t^2+t*y+y^2)]
  unfold curve at e k
  linarith only [e,k,mul_neg_of_pos_of_neg (sub_pos.mpr l) r]

end
end A366724.GroveStem
#print axioms A366724.GroveStem.Params.drive
#print axioms A366724.GroveStem.Params.cut
#print axioms A366724.GroveStem.Params.bounded
#print axioms A366724.GroveStem.Params.brake
#print axioms A366724.GroveStem.Params.last
end

/- StemNorm -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

structure Unit (a b c : ℂ) : Prop where
  left : ‖a‖ ≤ 1
  mid : ‖b‖ ≤ 1
  right : ‖c‖ ≤ 1

variable {a b c p q : ℂ} {u v : ℝ}
theorem first (s : Unit a b c) (h : ‖p‖ ≤ u) (k : ‖q‖ ≤ v) :
    ‖high a b c p q‖ ≤ 4*u*(v^3+u*v^2+u^2*v+u^3) := by
  have x : 0 ≤ u := (norm_nonneg _).trans h
  have y : 0 ≤ v := (norm_nonneg _).trans k
  have e : ‖4*p‖ ≤ 4*u := by rw [norm_mul];norm_num;linarith
  have g (t z : ℂ) {w : ℝ} (f : ‖t‖ ≤ 1) (j : ‖z‖ ≤ w) : ‖t*z‖ ≤ w :=
    (norm_mul_le _ _).trans ((mul_le_of_le_one_left (norm_nonneg _) f).trans j)
  unfold high
  apply (norm_mul_le _ _).trans
  apply mul_le_mul e _ (norm_nonneg _) (by positivity)
  apply (norm_add_le _ _).trans
  apply add_le_add _ (g _ _ s.right (by rw [norm_pow];gcongr))
  apply (norm_add_le _ _).trans
  apply add_le_add _ ?_
  · apply (norm_add_le _ _).trans
    apply add_le_add
    · rw [norm_pow];gcongr
    rw [mul_assoc]
    exact g _ _ s.left (by rw [norm_mul,norm_pow];gcongr)
  rw [mul_assoc]
  exact g _ _ s.mid (by rw [norm_mul,norm_pow];gcongr)

theorem second (s : Unit a b c) (h : ‖p‖ ≤ u) (k : ‖q‖ ≤ v) :
    ‖low a b c p q‖ ≤ (v^2+u^2)^2+4*u^2*(2*u*v+u^2) := by
  have x : 0 ≤ u := (norm_nonneg _).trans h
  have y : 0 ≤ v := (norm_nonneg _).trans k
  have g (t : ℂ) (f : ‖t‖ ≤ 1) : ‖t*p^2‖ ≤ u^2 := by
    rw [norm_mul,norm_pow]
    exact (mul_le_of_le_one_left (by positivity) f).trans (by gcongr)
  unfold low
  apply (norm_sub_le _ _).trans
  apply add_le_add
  · rw [norm_pow]
    apply pow_le_pow_left₀ (norm_nonneg _)
    exact (norm_sub_le _ _).trans (add_le_add (by rw [norm_pow];gcongr) (g _ s.mid))
  apply (norm_mul_le _ _).trans
  apply mul_le_mul _ _ (norm_nonneg _) (by positivity)
  · rw [mul_assoc,norm_mul]
    have t := g _ s.right
    norm_num
    simpa only [norm_mul,norm_pow] using t
  exact (norm_add_le _ _).trans (add_le_add (by
    rw [norm_mul,norm_mul]
    norm_num
    gcongr) (g _ s.left))

end
end A366724.GroveStem
#print axioms A366724.GroveStem.first
#print axioms A366724.GroveStem.second
end

/- StemTight -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

def smallP (s : ℝ) := (2+32*s)*s
def smallQ (s : ℝ) := 1+16*s^2

variable {s : ℝ}

theorem close (h : 0 ≤ s) (l : s ≤ 1/256) :
    0 ≤ smallP s ∧ smallP s ≤ 3*s ∧ 0 ≤ smallQ s ∧ smallQ s ≤ 1+s := by
  unfold smallP smallQ
  exact ⟨by positivity,by nlinarith only [h,mul_le_mul_of_nonneg_right l h],
    by positivity,by nlinarith only [h,mul_le_mul_of_nonneg_right l h]⟩

theorem small_first (h : 0 ≤ s) (l : s ≤ 1/256) :
    4*smallP s*((smallQ s)^3+smallP s*(smallQ s)^2+(smallP s)^2*smallQ s+(smallP s)^3) ≤
      smallP (4*s) := by
  obtain ⟨a,b,c,d⟩ := close h l
  have q : (1+4*s)^3 ≤ 1+14*s := by
    have e : s^2 ≤ s/256 := by nlinarith only [mul_le_mul_of_nonneg_left l h]
    linarith only [h,e,mul_le_mul_of_nonneg_left l (sq_nonneg s)]
  have w : (smallQ s+smallP s)^3 ≤ 1+14*s :=
    (pow_le_pow_left₀ (by positivity) (by linarith only [b,d] : smallQ s+smallP s ≤ 1+4*s) 3).trans q
  refine le_trans (b:=4*smallP s*(1+14*s)) ?_ ?_
  · apply mul_le_mul_of_nonneg_left _ (by positivity)
    linarith only [w,mul_nonneg a (sq_nonneg (smallQ s)),mul_nonneg c (sq_nonneg (smallP s))]
  unfold smallP
  linarith only [sq_nonneg s,mul_le_mul_of_nonneg_right l (sq_nonneg s)]

theorem small_second (h : 0 ≤ s) (l : s ≤ 1/256) :
    ((smallQ s)^2+(smallP s)^2)^2+4*(smallP s)^2*(2*smallP s*smallQ s+(smallP s)^2)
      ≤ smallQ (4*s) := by
  obtain ⟨a,b,c,d⟩ := close h l
  have p : (smallP s)^2 ≤ 9*s^2 := by
    linarith only [pow_le_pow_left₀ a b 2]
  have sq : s^2 ≤ 1/65536 := by
    linarith only [pow_le_pow_left₀ h l 2]
  have q : (smallQ s)^2 ≤ 1+33*s^2 := by
    unfold smallQ
    linarith only [sq_nonneg s,mul_le_mul_of_nonneg_right sq (sq_nonneg s)]
  have z : ((smallQ s)^2+(smallP s)^2)^2 ≤ 1+85*s^2 := by
    have m : (smallQ s)^2+(smallP s)^2 ≤ 1+42*s^2 := by linarith only [q,p]
    apply (pow_le_pow_left₀ (by positivity) m 2).trans
    linarith only [sq_nonneg s,mul_le_mul_of_nonneg_right sq (sq_nonneg s)]
  have t : 2*smallP s*smallQ s+(smallP s)^2 ≤ 1 := by
    linarith only [p,l,sq,mul_le_mul b d c (by positivity)]
  have u := mul_le_mul_of_nonneg_left t (sq_nonneg (smallP s))
  conv_rhs => unfold smallQ
  linarith only [z,u,p,sq_nonneg s]

end
end A366724.GroveStem
#print axioms A366724.GroveStem.small_first
#print axioms A366724.GroveStem.small_second
end

/- StemGrow -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

variable {a b c p q : ℂ} {s R : ℝ}

theorem far (t : Unit a b c) (h : ‖p‖ ≤ R) (k : ‖q‖ ≤ R) :
    ‖high a b c p q‖ ≤ 16*R^4 ∧ ‖low a b c p q‖ ≤ 16*R^4 := by
  constructor
  · apply (first t h k).trans
    exact le_of_eq (by ring)
  apply (second t h k).trans
  exact le_of_eq (by ring)

def Mark (p q : ℂ) (s : ℝ) :=
  (s ≤ 1/64 → ‖p‖ ≤ smallP s ∧ ‖q‖ ≤ smallQ s) ∧
  (1/64 < s → ‖p‖ ≤ Real.exp (1024*s)/3 ∧ ‖q‖ ≤ Real.exp (1024*s)/3)

theorem warm (u : 0 ≤ s) (v : s ≤ 1/64) :
    smallP s ≤ 2 ∧ smallQ s ≤ 2 := by
  unfold smallP smallQ
  have e := mul_le_mul v v u (by norm_num)
  constructor <;> linarith only [e,v,u]

theorem rise (h : 1/64 < s) : (16:ℝ)*2^4 ≤ Real.exp (1024*s)/3 := by
  have w : (2:ℝ)^16 ≤ Real.exp 16 := by
    have l := pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_two.le 16
    rw [← Real.exp_nat_mul] at l
    norm_num at l ⊢
    exact l
  have e := w.trans (Real.exp_le_exp.mpr (by linarith only [h] : (16:ℝ) ≤ 1024*s))
  linarith only [e]

theorem again (s : ℝ) :
    16*(Real.exp (1024*s)/3)^4 ≤ Real.exp (1024*(4*s))/3 := by
  rw [show 1024*(4*s)=(4:ℕ)*(1024*s) by push_cast;ring,Real.exp_nat_mul]
  linarith only [show 0 ≤ (Real.exp (1024*s))^4 by positivity]

theorem amplify (t : Unit a b c) (u : 0 ≤ s) (m : Mark p q s) :
    Mark (high a b c p q) (low a b c p q) (4*s) := by
  constructor
  · intro h
    obtain ⟨x,y⟩ := m.1 (by linarith only [h])
    have v : s ≤ 1/256 := by linarith only [h]
    exact ⟨(first t x y).trans (small_first u v),(second t x y).trans (small_second u v)⟩
  intro l
  rcases le_or_gt s (1/64) with e|e
  · obtain ⟨x,y⟩ := m.1 e
    obtain ⟨w,z⟩ := warm u e
    obtain ⟨r,f⟩ := far t (x.trans w) (y.trans z)
    exact ⟨r.trans (rise l),f.trans (rise l)⟩
  obtain ⟨x,y⟩ := m.2 e
  obtain ⟨r,f⟩ := far t x y
  exact ⟨r.trans (again s),f.trans (again s)⟩

theorem Mark.all (u : 0 ≤ s) (m : Mark p q s) :
    ‖p‖ ≤ 2*Real.exp (1024*s) ∧ ‖q‖ ≤ 2*Real.exp (1024*s) := by
  have z := Real.one_le_exp (by positivity : 0 ≤ 1024*s)
  rcases le_or_gt s (1/64) with l|l
  · obtain ⟨a,b⟩ := m.1 l
    obtain ⟨f,g⟩ := warm u l
    constructor <;> linarith
  obtain ⟨a,b⟩ := m.2 l
  constructor <;> linarith

end
end A366724.GroveStem
#print axioms A366724.GroveStem.amplify
#print axioms A366724.GroveStem.Mark.all
end

/- StemTiny -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Filter
open scoped Topology

variable {x w : ℂ → ℂ} {a b c : ℂ}

theorem small_seed (s : Seed a b c x w) : ∀ᶠ t in 𝓝 (0:ℂ), ‖x t‖ ≤ 2*‖t‖^2 := by
  have e := s.vel.analyticOrderAt_eq_one_of_zero_deriv_ne_zero s.w0
    (by rw [(seed_slope s).deriv];norm_num)
  have o : analyticOrderAt w 0 = ((1:ℕ):ℕ∞) := by simpa only [Nat.cast_one] using e
  obtain ⟨g,h,_,v⟩ := s.vel.analyticOrderAt_eq_natCast.mp o
  simp only [sub_zero,pow_one,smul_eq_mul] at v
  have j := (seed_slope s).unique
    (((hasDerivAt_id' (0:ℂ)).mul h.differentiableAt.hasDerivAt).congr_of_eventuallyEq v)
  simp only [one_mul,zero_mul,add_zero] at j
  have gc := (analytic_curve a b c s.reg).continuousAt
  have b₀ : curve a b c (x 0)=1 := by simp [s.x0,curve]
  have n : curve a b c (x 0) ≠ 0 := by rw [b₀];exact one_ne_zero
  let y := fun t ↦ g t^2 / curve a b c (x t)
  have l : ContinuousAt y 0 := (h.continuousAt.pow 2).div gc n
  have z : ‖y 0‖ < 2 := by simp [y,b₀,← j]
  filter_upwards [l.norm.eventually (gt_mem_nhds z),s.near,v,gc.eventually_ne n] with t k f r p
  have m : x t= y t*t^2 := by
    have u := f.energy
    rw [r,rhs] at u
    unfold y
    field_simp
    linear_combination -u
  rw [m,norm_mul,norm_pow]
  exact mul_le_mul_of_nonneg_right (le_of_lt k) (sq_nonneg _)

theorem warm_seed (s : Seed a b c x w) : ∀ᶠ t in 𝓝 (0:ℂ), Mark (x t) 1 (‖t‖^2) := by
  have j : ∀ᶠ t in 𝓝 (0:ℂ), ‖t‖^2 < 1/64 :=
    (continuousAt_id.norm.pow 2).eventually (gt_mem_nhds (by norm_num))
  filter_upwards [small_seed s,j] with t k r
  constructor
  · intro _
    rw [norm_one]
    unfold smallP smallQ
    exact ⟨by linarith only [k,show 0 ≤ ‖t‖^4 by positivity],
      by linarith only [show 0 ≤ ‖t‖^4 by positivity]⟩
  intro v
  exact (v.not_ge r.le).elim

end
end A366724.GroveStem
#print axioms A366724.GroveStem.small_seed
#print axioms A366724.GroveStem.warm_seed
end

/- StemReal -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Filter
open scoped Topology

open scoped ComplexConjugate
def RealMark (a b c : ℝ) (p q : ℂ) :=
  ∃ y d : ℝ, p=y*q ∧ q=(d:ℂ) ∧ 1 ≤ d ∧ 0 ≤ y ∧ 0 ≤ rhs a b c y

variable {x w : ℂ → ℂ} {a b c : ℝ}

theorem params_unit (k : Params a b c) : Unit a b c := by
  constructor
  · rw [Complex.norm_real,Real.norm_eq_abs];linarith only [k.small]
  · rw [Complex.norm_real,Real.norm_eq_abs,abs_le]
    exact ⟨k.first,by linarith only [k.upper]⟩
  rw [Complex.norm_real,Real.norm_eq_abs,abs_le]
  exact ⟨k.second,by linarith only [k.neg]⟩

theorem off_axis (k : Params a b c) (s : Seed a b c x w) :
    ∀ᶠ t in 𝓝 (0:ℂ), conj t=t → RealMark a b c (x t) 1 := by
  have g : ∀ᶠ t in 𝓝 (0:ℂ), ‖x t‖ < 1/4 :=
    s.reg.continuousAt.norm.eventually (gt_mem_nhds (by norm_num [s.x0]))
  obtain ⟨m,n⟩ := real_seed s (by simp) (by simp) (by simp)
  filter_upwards [g,m,n,s.near] with t r hx hw l
  intro h
  rw [h] at hx hw
  obtain ⟨y,yy⟩ := Complex.conj_eq_iff_real.mp hx
  obtain ⟨v,vv⟩ := Complex.conj_eq_iff_real.mp hw
  have e := l.energy
  rw [vv,yy] at e
  have p : v^2=rhs a b c y := by
    apply Complex.ofReal_injective
    unfold rhs curve at *
    push_cast
    exact e
  have q : 0 ≤ rhs a b c y := by rw [← p];positivity
  rw [yy,Complex.norm_real,Real.norm_eq_abs] at r
  exact ⟨y,1,by rw [yy,mul_one],by simp,le_rfl,
    nonneg_of_mul_nonneg_left q (k.gate r.le),q⟩

theorem real_next (k : Params a b c) {p q : ℂ} (m : RealMark a b c p q) :
    RealMark a b c (high a b c p q) (low a b c p q) := by
  obtain ⟨y,d,h,rfl,r,t,e⟩ := m
  obtain ⟨j,f⟩ := k.forward t e
  have l := k.den t
  have n := lt_of_lt_of_le zero_lt_one l
  refine ⟨twice a b c y,bot a b c y*d^4,?_,?_,one_le_mul_of_one_le_of_one_le l
    (one_le_pow₀ r),j,f⟩
  · rw [h,high_id,low_id,← mul_assoc]
    congr 1
    have v : twice a b c y*bot a b c y=top a b c y := div_mul_cancel₀ _ n.ne'
    apply Eq.symm
    unfold bot top base rhs curve at v ⊢
    exact_mod_cast v
  rw [h,low_id]
  unfold bot base
  push_cast
  rfl

theorem RealMark.norm {p q : ℂ} (m : RealMark a b c p q) : 1 ≤ ‖q‖ := by
  obtain ⟨y,d,_,rfl,e,_⟩ := m
  rw [Complex.norm_real,Real.norm_eq_abs,abs_of_pos (lt_of_lt_of_le zero_lt_one e)]
  exact e

end
end A366724.GroveStem
#print axioms A366724.GroveStem.params_unit
#print axioms A366724.GroveStem.off_axis
#print axioms A366724.GroveStem.real_next
#print axioms A366724.GroveStem.RealMark.norm
end

/- StemPatch -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Filter
open scoped Topology

open scoped ComplexConjugate
structure Patch (a b c : ℝ) (x : ℂ → ℂ) (r : ℝ) (p q : ℂ → ℂ) : Prop where
  pos : 0 < r
  ap : ∀ t, ‖t‖ < r → AnalyticAt ℂ p t
  aq : ∀ t, ‖t‖ < r → AnalyticAt ℂ q t
  agree : ∀ᶠ t in 𝓝 (0:ℂ), p t=x t*q t
  small : ∀ t, ‖t‖ < r → Mark (p t) (q t) (‖t‖^2)
  real : ∀ t, ‖t‖ < r → conj t=t → RealMark a b c (p t) (q t)

def ExistsPatch (a b c : ℝ) (x : ℂ → ℂ) (r : ℝ) : Prop := ∃ p q, Patch a b c x r p q

variable {x w p q : ℂ → ℂ} {a b c r : ℝ}

theorem local_patch (k : Params a b c) (s : Seed a b c x w) :
    ∃ r : ℝ, 0 < r ∧ ExistsPatch a b c x r := by
  obtain ⟨r,d,u⟩ := Metric.mem_nhds_iff.mp
    (s.reg.eventually_analyticAt.and ((warm_seed s).and (off_axis k s)))
  have e (t : ℂ) (v : ‖t‖ < r) := u (show t ∈ Metric.ball (0:ℂ) r by simpa using v)
  refine ⟨r,d,x,fun _ ↦ 1,d,fun t v ↦ (e t v).1,fun _ _ ↦ analyticAt_const,
    by simp,fun t v ↦ (e t v).2.1,fun t v ↦ (e t v).2.2⟩

theorem half (t : ℂ) : ‖t/2‖=‖t‖/2 := by rw [norm_div];norm_num

theorem Patch.double (k : Params a b c) (s : Seed a b c x w)
    (l : Patch a b c x r p q) : ExistsPatch a b c x (2*r) := by
  let y := fun t : ℂ ↦ p (t/2)
  let z := fun t : ℂ ↦ q (t/2)
  have m (t : ℂ) (h : ‖t‖ < 2*r) : ‖t/2‖ < r := by rw [half];linarith
  have g (t : ℂ) : AnalyticAt ℂ (fun u : ℂ ↦ u/2) t :=
    analyticAt_id.div analyticAt_const (by norm_num)
  have yy (t : ℂ) (h : ‖t‖ < 2*r) : AnalyticAt ℂ y t :=
    AnalyticAt.comp (f:=fun u : ℂ ↦ u/2) (x:=t) (l.ap _ (m t h)) (g t)
  have zz (t : ℂ) (h : ‖t‖ < 2*r) : AnalyticAt ℂ z t :=
    AnalyticAt.comp (f:=fun u : ℂ ↦ u/2) (x:=t) (l.aq _ (m t h)) (g t)
  refine ⟨fun t ↦ high (a:ℂ) b c (y t) (z t),fun t ↦ low (a:ℂ) b c (y t) (z t),
    mul_pos (by norm_num) l.pos,?_,?_,?_,?_,?_⟩
  · intro t h
    have py := yy t h
    have qz := zz t h
    unfold high
    fun_prop
  · intro t h
    have py := yy t h
    have qz := zz t h
    unfold low
    fun_prop
  · have f : Tendsto (fun t : ℂ ↦ t/2) (𝓝 0) (𝓝 0) := by
      simpa only [zero_div] using (g 0).continuousAt.tendsto
    filter_upwards [f.eventually l.agree,f.eventually (double_local s)] with t d e
    rw [show (2:ℂ)*(t/2)=t by ring] at e
    unfold y z
    rw [d,high_id,low_id,top,bot,← e]
    ring
  · intro t h
    have v := amplify (params_unit k) (sq_nonneg _) (l.small _ (m t h))
    rwa [half,show 4*(‖t‖/2)^2=‖t‖^2 by ring] at v
  intro t h e
  exact real_next k (l.real _ (m t h) (by rw [map_div₀,e,map_ofNat]))

end
end A366724.GroveStem
#print axioms A366724.GroveStem.local_patch
#print axioms A366724.GroveStem.Patch.double
end

/- StemGlue -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Filter
open scoped Topology
open scoped ComplexConjugate
variable {a b c r d : ℝ} {x w p q u v : ℂ → ℂ}

theorem Patch.shrink (h : Patch a b c x r p q) (ds : 0 < d) (dr : d ≤ r) :
    Patch a b c x d p q :=
  ⟨ds,fun t l ↦ h.ap t (l.trans_le dr),fun t l ↦ h.aq t (l.trans_le dr),h.agree,
    fun t l ↦ h.small t (l.trans_le dr),fun t l ↦ h.real t (l.trans_le dr)⟩

theorem expanded (k : Params a b c) (s : Seed a b c x w) (dr : 0 < d) :
    ExistsPatch a b c x d := by
  obtain ⟨r,t,m⟩ := local_patch k s
  have grow (n : ℕ) : ExistsPatch a b c x (2^n*r) := by
    induction n with
    | zero => simpa using m
    | succ n ih =>
      obtain ⟨p,q,h⟩ := ih
      rw [pow_succ',mul_assoc]
      exact h.double k s
  obtain ⟨n,u⟩ := pow_unbounded_of_one_lt (d/r) (by norm_num : (1:ℝ) < 2)
  obtain ⟨p,q,l⟩ := grow n
  exact ⟨p,q,l.shrink dr ((div_lt_iff₀ t).mp u).le⟩

theorem compatible (h : Patch a b c x r p q) (k : Patch a b c x d u v)
    {t : ℂ} (hr : ‖t‖ < r) (hd : ‖t‖ < d) : p t*v t=u t*q t := by
  let B := Metric.ball (0:ℂ) (min r d)
  have g (z : ℂ) (e : z ∈ B) : ‖z‖ < r ∧ ‖z‖ < d := by simpa [B] using e
  have f : AnalyticOnNhd ℂ (p*v) B :=
    fun z e ↦ (h.ap z (g z e).1).mul (k.aq z (g z e).2)
  have l : AnalyticOnNhd ℂ (u*q) B :=
    fun z e ↦ (k.ap z (g z e).2).mul (h.aq z (g z e).1)
  have e : p*v =ᶠ[𝓝 0] u*q := by
    filter_upwards [h.agree,k.agree] with z m n
    rw [Pi.mul_apply,Pi.mul_apply,m,n];ring
  exact f.eqOn_of_preconnected_of_eventuallyEq l (convex_ball _ _).isPreconnected
    (Metric.mem_ball_self (lt_min h.pos k.pos)) e (by simpa [B] using And.intro hr hd)

def Matches (a b c : ℝ) (x y : ℂ → ℂ) :=
  ∀ r p q, Patch a b c x r p q → ∀ t, ‖t‖ < r → q t ≠ 0 → y t=p t/q t

theorem glue (a b c : ℝ) (x : ℂ → ℂ) : ∃ y, Matches a b c x y := by
  have one (t : ℂ) : ∃ s : ℂ, ∀ r p q, Patch a b c x r p q → ‖t‖ < r → q t ≠ 0 →
      s=p t/q t := by
    by_cases l : ∃ r p q, Patch a b c x r p q ∧ ‖t‖ < r ∧ q t ≠ 0
    · obtain ⟨r,p,q,h,e,f⟩ := l
      refine ⟨p t/q t,?_⟩
      intro d u v k i j
      exact (div_eq_div_iff f j).mpr (compatible h k e i)
    exact ⟨0,fun r p q h e f ↦ (l ⟨r,p,q,h,e,f⟩).elim⟩
  choose y h using one
  exact ⟨y,fun r p q e t u v ↦ h t r p q e u v⟩

end
end A366724.GroveStem
#print axioms A366724.GroveStem.expanded
#print axioms A366724.GroveStem.compatible
#print axioms A366724.GroveStem.glue
end

/- StemAxis -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Filter
open scoped Topology
open scoped ComplexConjugate

def OnLine (p : ℂ → ℂ) := ∀ s : ℝ, AnalyticAt ℂ p (s:ℂ)

theorem continuation {p q : ℂ → ℂ} (h : OnLine p) (k : OnLine q)
    (e : p =ᶠ[𝓝 0] q) (s : ℝ) : p =ᶠ[𝓝 (s:ℂ)] q := by
  let B := Set.range (Complex.ofReal)
  have f : AnalyticOnNhd ℂ p B := by rintro _ ⟨t,rfl⟩;exact h t
  have g : AnalyticOnNhd ℂ q B := by rintro _ ⟨t,rfl⟩;exact k t
  have a := f.eqOn_of_preconnected_of_eventuallyEq g
    (isPreconnected_range Complex.continuous_ofReal) ⟨0,Complex.ofReal_zero⟩ e
  apply ((h s).frequently_eq_iff_eventually_eq (k s)).mp
  intro n
  have l : Tendsto Complex.ofReal (𝓝[≠] s) (𝓝[≠] (s:ℂ)) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
    · exact (Complex.continuous_ofReal.tendsto s).mono_left nhdsWithin_le_nhds
    exact (eventually_mem_nhdsWithin).mono fun _ r ↦ Complex.ofReal_injective.ne r
  obtain ⟨t,m⟩ := (l.eventually n).exists
  exact m (a ⟨t,rfl⟩)

theorem real_values {p : ℂ → ℂ} (h : OnLine p)
    (e : (fun t ↦ conj (p (conj t))) =ᶠ[𝓝 0] p) (s : ℝ) :
    conj (p (s:ℂ))=p (s:ℂ) := by
  have k : OnLine (fun t ↦ conj (p (conj t))) := by
    intro t
    apply Complex.analyticAt_iff_eventually_differentiableAt.mpr
    have u : Tendsto (fun z : ℂ ↦ conj z) (𝓝 (t:ℂ)) (𝓝 (t:ℂ)) := by
      simpa using Complex.continuous_conj.tendsto (t:ℂ)
    filter_upwards [u.eventually (h t).eventually_analyticAt] with z w
    have g := w.differentiableAt.hasDerivAt.conj_conj
    rw [starRingEnd_self_apply] at g
    exact g.differentiableAt
  simpa using (continuation k h e s).self_of_nhds

end
end A366724.GroveStem
#print axioms A366724.GroveStem.continuation
#print axioms A366724.GroveStem.real_values
end

/- StemLine -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Filter
open scoped Topology
open scoped ComplexConjugate

variable {a b c r : ℝ} {x w p q y : ℂ → ℂ}

theorem Patch.denom {s : ℝ} (l : Patch a b c x r p q) (e : ‖(s:ℂ)‖ < r) :
    q (s:ℂ) ≠ 0 :=
  norm_pos_iff.mp (lt_of_lt_of_le zero_lt_one ((l.real _ e (by simp)).norm))

theorem Patch.around {t : ℂ} (l : Patch a b c x r p q) (z : Matches a b c x y)
    (e : ‖t‖ < r) (n : q t ≠ 0) : y =ᶠ[𝓝 t] p/q := by
  filter_upwards [(l.aq _ e).continuousAt.eventually_ne n,
    continuousAt_id.norm.eventually (gt_mem_nhds e)] with u nu ru
  exact z _ _ _ l u ru nu

theorem Patch.original (l : Patch a b c x r p q) (z : Matches a b c x y) :
    y =ᶠ[𝓝 0] x := by
  have e : ‖(0:ℂ)‖ < r := by rw [norm_zero];exact l.pos
  have n : q 0 ≠ 0 := norm_pos_iff.mp
    (lt_of_lt_of_le zero_lt_one ((l.real _ e (by simp)).norm))
  filter_upwards [l.around z e n,l.agree,(l.aq _ e).continuousAt.eventually_ne n] with t g h v
  rw [g,Pi.div_apply,h,mul_div_cancel_right₀ _ v]

theorem Patch.ordinary (l : Patch a b c x r p q) (z : Matches a b c x y)
    {s : ℝ} (h : ‖(s:ℂ)‖ < r) :
    AnalyticAt ℂ y (s:ℂ) ∧ ∃ t : ℝ, y (s:ℂ)=(t:ℂ) ∧ 0 ≤ t ∧ 0 ≤ rhs a b c t := by
  have n := l.denom h
  obtain ⟨t,d,e,_,_,i,j⟩ := l.real _ h (by simp)
  refine ⟨((l.ap _ h).div (l.aq _ h) n).congr (l.around z h n).symm,t,?_,i,j⟩
  rw [z _ _ _ l _ h n,e,mul_div_cancel_right₀ _ n]

structure Full (a b c : ℝ) (x : ℂ → ℂ) : Prop where
  plane : ∀ r : ℝ, 0 < r → ∃ p q, Patch a b c x r p q ∧
    ∀ t, ‖t‖ < r → q t ≠ 0 → x t=p t/q t
  regular : OnLine x
  axis : ∀ s : ℝ, ∃ t : ℝ, x (s:ℂ)=(t:ℂ) ∧ 0 ≤ t ∧ 0 ≤ rhs a b c t

theorem extend (k : Params a b c) (s : Seed a b c x w) :
    ∃ y, y =ᶠ[𝓝 0] x ∧ Full a b c y := by
  obtain ⟨y,t⟩ := glue a b c x
  obtain ⟨p,q,h⟩ := expanded k s zero_lt_one
  have e := h.original t
  have u (v : ℝ) : AnalyticAt ℂ y (v:ℂ) ∧
      ∃ z : ℝ, y (v:ℂ)=(z:ℂ) ∧ 0 ≤ z ∧ 0 ≤ rhs a b c z := by
    obtain ⟨f,g,l⟩ := expanded k s (show 0 < ‖(v:ℂ)‖+1 by positivity)
    exact l.ordinary t (lt_add_one _)
  refine ⟨y,e,?_,fun v ↦ (u v).1,fun v ↦ (u v).2⟩
  intro d d₀
  obtain ⟨f,g,l⟩ := expanded k s d₀
  refine ⟨f,g,⟨l.pos,l.ap,l.aq,?_,l.small,l.real⟩,t d f g l⟩
  filter_upwards [l.agree,e] with z i j
  rw [j,i]

end
end A366724.GroveStem
#print axioms A366724.GroveStem.Patch.ordinary
#print axioms A366724.GroveStem.extend
end

/- StemCarry -/
section
namespace A366724.GroveStem
open Lilt
noncomputable section

open Filter
open scoped Topology
open scoped ComplexConjugate

structure Wide (a b c : ℝ) (x w : ℂ → ℂ) : Prop where
  full : Full a b c x
  root : Seed a b c x w
  active : ∀ s : ℝ, Flow a b c x w (s:ℂ)

variable {x w y v : ℂ → ℂ} {a b c : ℝ}

theorem replacement (g : Seed a b c x w)
    (e : y =ᶠ[𝓝 0] x) (h : v =ᶠ[𝓝 0] w) : Seed a b c y v := by
  refine ⟨⟨?_⟩,e.self_of_nhds.trans g.x0,h.self_of_nhds.trans g.w0,
    (analyticOrderAt_congr e).trans g.order⟩
  filter_upwards [e.eventuallyEq_nhds,h.eventuallyEq_nhds,g.near] with t l r p
  refine ⟨?_,?_,?_⟩
  · rw [r.self_of_nhds]
    exact p.fst.congr_of_eventuallyEq l
  · rw [l.self_of_nhds]
    exact p.snd.congr_of_eventuallyEq r
  rw [r.self_of_nhds,l.self_of_nhds,p.energy]

theorem active_flow (u : Seed a b c x w) (m : OnLine x) (n : OnLine w) (s : ℝ) :
    Flow a b c x w (s:ℂ) := by
  have d : OnLine (fun z ↦ Lilt.slope (a:ℂ) b c (x z)) := by
    intro z
    unfold Lilt.slope
    exact ((analyticAt_const.add (analyticAt_const.mul (m z))).add
      (analyticAt_const.mul ((m z).pow 2))).add (analyticAt_const.mul ((m z).pow 3))
  have e : OnLine (fun z ↦ rhs (a:ℂ) b c (x z)) :=
    fun t ↦ (m t).mul (analytic_curve _ _ _ (m t))
  have m₁ : OnLine (deriv x) := fun t ↦ (m t).deriv
  have n₁ : OnLine (deriv w) := fun t ↦ (n t).deriv
  have w₂ : OnLine (fun z ↦ 2*w z) := fun t ↦ analyticAt_const.mul (n t)
  have h : OnLine (fun z ↦ w z^2) := fun t ↦ (n t).pow 2
  have l := continuation m₁ w₂ (u.near.mono fun _ t ↦ t.fst.deriv) s
  have r := continuation n₁ d (u.near.mono fun _ t ↦ t.snd.deriv) s
  have q := continuation h e (u.near.mono fun _ t ↦ t.energy) s
  refine ⟨?_⟩
  filter_upwards [l,r,q,(m s).eventually_analyticAt,(n s).eventually_analyticAt]
    with z i j k p b
  exact ⟨p.differentiableAt.hasDerivAt.congr_deriv i,
    b.differentiableAt.hasDerivAt.congr_deriv j,k⟩

theorem wide (k : Params a b c) : ∃ x w, Wide a b c x w := by
  obtain ⟨x,w,s⟩ := origin a b c
  obtain ⟨y,e,f⟩ := extend k s
  let v := fun z ↦ deriv y z/2
  have q : v =ᶠ[𝓝 0] w := by
    filter_upwards [e.deriv,s.near] with t l u
    unfold v
    rw [l,u.fst.deriv,mul_div_cancel_left₀ _ (by norm_num)]
  have p := replacement s e q
  have m : OnLine v := fun t ↦
    (f.regular t).deriv.div analyticAt_const (by norm_num)
  exact ⟨y,v,f,p,active_flow p f.regular m⟩

end
end A366724.GroveStem
#print axioms A366724.GroveStem.replacement
#print axioms A366724.GroveStem.active_flow
#print axioms A366724.GroveStem.wide
end
