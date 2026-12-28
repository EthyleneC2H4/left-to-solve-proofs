import ForkResult
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.GCongr
import Mathlib.RingTheory.Coprime.Lemmas

/- SableCurve -/
section
namespace A366724.Sable
open Finset 
noncomputable section

variable {a u v g d r w z j t s b q x y : ℤ}

def shift (a u d : ℤ) := Fork.Z a u d 1-4*Fork.M u d
def index (d w : ℤ) := d^2-9*w
def base (d r w : ℤ) :=
  (w+6*r)^2*w+(d^4-29*d^2)*(4*r+w)+192*d^3-4*r^2*d^2
def B (d w : ℤ) := d^4-29*d^2+3*w^2
def C (d w : ℤ) := w^3+w*(d^4-29*d^2)+192*d^3
def S (d r w : ℤ) := 2*index d w*r-B d w

theorem equation (p : Fork.AP a u d 1) : base d (Fork.M u d) (shift a u d)=0 := by
  have f := Fork.on p (by decide)
  unfold Fork.plane Fork.head at f
  unfold base shift
  linear_combination f

theorem small (h : 0<a) (u₀ : 0<u) (d₀ : 0<d) :
    -6*Fork.M u d ≤ shift a u d := by
  apply sub_nonneg.mp
  unfold shift Fork.Z Fork.M
  ring_nf
  positivity

theorem rescale (p : Fork.AP a u v g) : Fork.AP a (g*u) (g*v) 1 := by
  unfold Fork.AP at p ⊢
  rw [one_mul,one_mul,← mul_add];exact p

theorem factors (f : base d r w=0) :
    4*r^2*index d w=(d^4-29*d^2)*(4*r+w)+192*d^3+w^2*(12*r+w) := by
  unfold base at f;unfold index;linear_combination -f

theorem quad (f : base d r w=0) : 4*r^2*index d w=4*r*B d w+C d w := by
  unfold B C
  linear_combination factors f

theorem square (f : base d r w=0) : S d r w^2=B d w^2+index d w*C d w := by
  unfold S
  linear_combination index d w*quad f

theorem div_d (f : base d r w=0) : d ∣ S d r w := by
  have h : d^2 ∣ S d r w^2 := by
    rw [square f]
    refine ⟨d^2*(d^2-29)^2+w*(d^2-3*w)*(d^2-29)+w^3+192*d*index d w,?_⟩
    unfold index B C;ring
  exact (UniqueFactorizationMonoid.pow_dvd_pow_iff_dvd (by decide : 2 ≠ 0)).mp h

end
end A366724.Sable
#print axioms A366724.Sable.equation
#print axioms A366724.Sable.small
#print axioms A366724.Sable.rescale
#print axioms A366724.Sable.factors
#print axioms A366724.Sable.quad
#print axioms A366724.Sable.square
#print axioms A366724.Sable.div_d
end

/- SableSize -/
section
namespace A366724.Sable
open Finset 
noncomputable section

variable {a u v g d r w z j t s b q x y : ℤ}

theorem rise (p : 0<d) (h : 100*d^2 ≤ r) (y : -6*r ≤ w) (f : base d r w=0) :
    0<w := by
  have d₀ : 1 ≤ d := by omega
  have e : 1 ≤ d^2 := one_le_pow₀ d₀
  have i : 0<r := by omega
  have a : d ≤ d^2 := by nlinarith only [d₀]
  by_contra! k
  have t : (w+6*r)^2*w ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _) k
  have m : 0<4*r-4*d^2-58-192 := by omega
  have z : 0<(4*r-4*d^2-58-192)*(r*d^2) := by positivity
  unfold base at f
  linarith only [z,f,t,mul_nonpos_of_nonneg_of_nonpos (by positivity : 0≤d^4) k,
    mul_le_mul_of_nonneg_left y (sq_nonneg d),
    mul_le_mul_of_nonneg_right (show d≤r by omega) (sq_nonneg d)]

theorem narrow (p : 0<d) (h : 100*d^2 ≤ r) (t : 0<w) (f : base d r w=0) :
    4*w ≤ d^2 := by
  have e : 1 ≤ d^2 := one_le_pow₀ (by omega)
  have i : 100 ≤ r := by omega
  have b := factors f
  unfold index at b
  by_contra! k
  have u : 29*d^2 ≤ r^2 := by nlinarith only [i,h]
  have g : 116*d^2*r ≤ 2*d^2*r^2 := by
    linarith only [mul_le_mul_of_nonneg_right (show 58≤r by omega) (show 0≤ r*d^2 by positivity)]
  linarith only [b,g,mul_le_mul_of_nonneg_right u t.le,
    mul_lt_mul_of_pos_right k (show 0<r^2 by positivity),
    show 0<d^4*(4*r+w)+192*d^3+w^2*(12*r+w) by positivity,
    show 0<d^2*r^2 by positivity]

theorem size (p : 0<d) (h : 100*d^2 ≤ r) (t : 0<w) (f : base d r w=0) :
    r*index d w ≤ 2*d^4 := by
  have e : 1 ≤ d^2 := one_le_pow₀ (by omega)
  have i : 0<r := by omega
  have z := narrow p h t f
  have q : 0<4*r := by positivity
  have a : 16*w^2 ≤ d^4 := by nlinarith only [pow_le_pow_left₀ (by positivity) z 2]
  have b : 192 ≤ r*d := by
    by_cases j : d=1
    · rw [j] at z;omega
    have v : 2 ≤ d := by omega
    nlinarith only [i,h,v,e]
  apply le_of_mul_le_mul_left _ q
  linarith only [factors f,mul_le_mul_of_nonneg_right a
      (show 0≤12*r+w by positivity),mul_le_mul_of_nonneg_right (by omega : w ≤ r)
      (show 0≤d^4 by positivity),mul_le_mul_of_nonneg_right b
      (show 0≤d^3 by positivity),show 0≤r*d^4 by positivity,show 0≤d^2*(4*r+w) by positivity]

end
end A366724.Sable
#print axioms A366724.Sable.rise
#print axioms A366724.Sable.narrow
#print axioms A366724.Sable.size
end

/- SablePositive -/
section
namespace A366724.Sable
open Finset 
noncomputable section

variable {a u v g d r w z j t s b q x y : ℤ}

theorem low (p : 0<d) (h : 100*d^2 ≤ r) (t : 0<w) (f : base d r w=0) :
    0 ≤ index d w := by
  have e : 1 ≤ d^2 := one_le_pow₀ (by omega)
  have i : 0<r := by omega
  have z := narrow p h t f
  by_contra! k
  have j : index d w ≤ -1 := by omega
  have a : 29*d^2*(4*r+w) ≤ 145*d^2*r := by
    linarith only [mul_le_mul_of_nonneg_right (show w ≤ r by omega) (sq_nonneg d)]
  linarith only [factors f,mul_le_mul_of_nonneg_left j (sq_nonneg r),a,
    mul_le_mul_of_nonneg_right h i.le, show 0<d^4*(4*r+w)+192*d^3+w^2*(12*r+w) by positivity,
    show 0<d^2*r by positivity]

theorem pos_index (p : 0<d) (h : 100*d^2 ≤ r) (t : 0<w) (f : base d r w=0) :
    0 < index d w := by
  have y := low p h t f
  by_contra! a
  have z : index d w=0 := by omega
  by_cases l : 6 ≤ d
  · have g : 0 < d^4-29*d^2 := by
      have k : 0 < d^2-29 := by nlinarith only [l]
      rw [show d^4-29*d^2=d^2*(d^2-29) by ring]
      exact mul_pos (by positivity) k
    have i : 0<r := lt_of_lt_of_le (by positivity) h
    have j := factors f
    rw [z,mul_zero] at j
    exact (show 0<(d^4-29*d^2)*(4*r+w)+192*d^3+w^2*(12*r+w) by positivity).ne j
  unfold index at z
  interval_cases d <;> norm_num at z h <;> try omega
  have w₀ : w=1 := by omega
  rw [w₀] at f
  unfold base at f
  nlinarith only [h,f]

theorem small_index (p : 0<d) (h : 100*d^2 ≤ r) (t : 0<w) (f : base d r w=0) :
    index d w ≤ d^2 ∧ r ≤ 2*d^4 := by
  have z := size p h t f
  have q := pos_index p h t f
  have i : 0<r := lt_of_lt_of_le (by positivity) h
  exact ⟨by unfold index;omega, (le_mul_of_one_le_right i.le (by omega : 1 ≤ index d w)).trans z⟩

end
end A366724.Sable
#print axioms A366724.Sable.low
#print axioms A366724.Sable.pos_index
#print axioms A366724.Sable.small_index
end

/- SablePolys -/
section
namespace A366724.Sable
open Finset 
noncomputable section

variable {a u v g d r w z j t s b q x y : ℤ}

def A (d j : ℤ) := 784*d^2-15*j-21924
def G (d j : ℤ) := d^2*(19041*j+43848)-109734912*d+784*j^2-613872*j

def P (d j : ℤ) := 1229312*d^4-23520*d^2*j-34376832*d^2-19041*j^2-43848*j
def V (j : ℤ) := j*(19041*j+43848)^2
def U (d j : ℤ) := 269796888281088*d-2823249856*j^2+198079305984*j-3014710659072
def H (d j : ℤ) := d^2*U d j-V j

set_option maxHeartbeats 600000 in
theorem first (h : 0<d) (f : base d r w=0) (l : j=index d w) (a : S d r w=d*z) :
    (A d j*d)^2-(756*z)^2=j*G d j := by
  apply mul_left_cancel₀ (show d^2≠0 by positivity)
  have q := square f
  rw [a] at q
  rw [l]
  unfold index B C at q
  unfold A G index
  linear_combination -(756^2)*q

set_option maxHeartbeats 600000 in
theorem second (f : base d r w=0) (l : j=index d w) :
    (1185408*S d r w)^2-P d j^2=j*H d j := by
  have q := square f
  rw [l]
  unfold index B C at q
  unfold P H U V index
  linear_combination (1185408^2)*q

end
end A366724.Sable
#print axioms A366724.Sable.first
#print axioms A366724.Sable.second
end

/- SableCoarse -/
section
namespace A366724.Sable
open Finset 
noncomputable section

variable {a u v g d r w z j t s b q x y : ℤ}

theorem square_sep (a : 1≤x) (h : 0<x^2-y^2) : 2*x-1 ≤ x^2-y^2 := by
  have i : |y|<x := by
    by_contra! t
    have b := pow_le_pow_left₀ (by omega : 0≤x) t 2
    rw [sq_abs] at b
    omega
  have t := pow_le_pow_left₀ (abs_nonneg y) (show |y|≤x-1 by omega) 2
  rw [sq_abs] at t
  linarith only [t]

theorem square_sep' (a : 1≤x) (h : x^2≠y^2) : x ≤ |y^2-x^2| := by
  rcases lt_or_gt_of_ne h with i|i
  · have b := sub_pos.mpr i
    rw [abs_of_pos b]
    have c : 1 ≤ |y| := by
      by_contra! u
      have : y=0 := abs_eq_zero.mp (by have := abs_nonneg y;omega)
      rw [this] at i
      nlinarith [sq_nonneg x]
    have q : x < |y| := by
      by_contra! t
      have l := pow_le_pow_left₀ (abs_nonneg y) t 2
      rw [sq_abs] at l
      omega
    have j := square_sep (y:=x) c (by rw [sq_abs];omega)
    rw [sq_abs] at j
    omega
  rw [abs_of_neg (sub_neg.mpr i)]
  have := square_sep a (sub_pos.mpr i)
  omega

theorem g_pos (p : 2000 ≤ d) (b : 0<j) : 0<G d j := by
  have q : 4000000 ≤ d^2 := by nlinarith only [p]
  have u : 109734912*d ≤ 55000*d^2 := by
    nlinarith only [p,mul_le_mul_of_nonneg_right p (show 0≤d by omega)]
  have k : 613872*j ≤ d^2*j := by gcongr;omega
  unfold G
  linarith only [q,u,k,sq_nonneg j,
    mul_le_mul_of_nonneg_left (show 1≤j by omega) (sq_nonneg d)]

theorem g_top (p : 2000 ≤ d) (b : 0<j) (a : j ≤ d^2) :
    G d j ≤ 64000*j*d^2 ∧ 768*d^2 ≤ A d j := by
  have q : 4000000 ≤ d^2 := by nlinarith only [p]
  unfold G A
  constructor
  · linarith only [mul_le_mul_of_nonneg_right a b.le,p,b,
      mul_le_mul_of_nonneg_left (show 1≤j by omega) (sq_nonneg d),q]
  omega

theorem coarse (p : 2000≤d) (b : 0<j) (a : j ≤ d^2) (f : base d r w=0)
    (i : j=index d w) : d ≤ 42*j^2 := by
  obtain ⟨z,u⟩ := div_d f
  have t := first (by omega) f i u
  obtain ⟨lo,hi⟩ := g_top p b a
  have l : 1≤d^3 := one_le_pow₀ (by omega)
  have m : 768*d^3≤A d j*d := by
    linarith only [mul_le_mul_of_nonneg_right hi (show 0≤d by omega)]
  have y := square_sep (x:=A d j*d) (y:=756*z) (by omega) (by rw [t];exact mul_pos b (g_pos p b))
  rw [t] at y
  apply le_of_mul_le_mul_right _ (show 0<d^2 by positivity)
  linarith only [l,m,y,mul_le_mul_of_nonneg_left lo b.le,show 0≤j^2*d^2 by positivity]

end
end A366724.Sable
#print axioms A366724.Sable.square_sep
#print axioms A366724.Sable.square_sep'
#print axioms A366724.Sable.g_pos
#print axioms A366724.Sable.g_top
#print axioms A366724.Sable.coarse
end

/- SableTail -/
section
namespace A366724.Sable
open Finset 
noncomputable section

variable {a u v g d r w z j t s b q x y : ℤ}

theorem P_low (p : 2000 ≤ d) (b : 0<j) (a : j ≤ d^2) :
    1000000*d^4 ≤ P d j := by
  have q : 4000000 ≤ d^2 := by nlinarith only [p]
  unfold P
  linarith only [a,mul_le_mul_of_nonneg_left q (sq_nonneg d),
    mul_le_mul_of_nonneg_right a (sq_nonneg d),pow_le_pow_left₀ b.le a 2,sq_nonneg d]

theorem V_bound (b : 0<j) : 0 < V j ∧ V j ≤ 4000000000*j^3 := by
  have u : 19041*j+43848 ≤ 63000*j := by omega
  unfold V
  constructor
  · positivity
  linarith only [mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) u 2) b.le,
    show 0≤j^3 by positivity]

theorem fine (p : 2000 ≤ d) (b : 0<j) (a : j ≤ d^2) (k : d ≤ 42*j^2) :
    |H d j| ≤ 13000000000000000*d^2*j^2 := by
  obtain ⟨v,u⟩ := V_bound b
  have hi : V j ≤ 4000000000*d^2*j^2 := by
    linarith only [u,mul_le_mul_of_nonneg_right a (sq_nonneg j)]
  have z : 1 ≤ j^2 := one_le_pow₀ (by omega)
  have v₀ : -13000000000000000*j^2+4000000000*j^2 ≤ U d j ∧
      U d j ≤ 13000000000000000*j^2 := by
    have f : j ≤ j^2 := by nlinarith only [b]
    unfold U
    constructor <;> omega
  rw [abs_le,H]
  exact ⟨by linarith only [hi,mul_le_mul_of_nonneg_left v₀.1 (sq_nonneg d)],
    by linarith only [v,mul_le_mul_of_nonneg_left v₀.2 (sq_nonneg d)]⟩

theorem equal (_p : 2000 ≤ d) (b : 0<j) (h : H d j=0) :
    d^2 ≤ 4000000000*j^3 := by
  have a : d^2 ∣ V j := ⟨U d j,by unfold H at h;linarith only [h]⟩
  have y := V_bound b
  exact (Int.le_of_dvd y.1 a).trans y.2

theorem strong (p : 2000 ≤ d) (b : 0<j) (a : j ≤ d^2) (f : base d r w=0)
    (i : j=index d w) : d^2 ≤ 13000000000*j^3 := by
  have k := coarse p b a f i
  have m := P_low p b a
  have u := second f i
  have t : 1 ≤ d^4 := one_le_pow₀ (by omega)
  by_cases y : P d j^2=(1185408*S d r w)^2
  · rw [y,sub_self] at u
    have l := equal p b ((mul_eq_zero.mp u.symm).resolve_left b.ne')
    linarith only [l,show 0≤j^3 by positivity]
  have h := square_sep' (x:=P d j) (by omega) y
  rw [u,abs_mul,abs_of_pos b] at h
  apply le_of_mul_le_mul_left _ (show 0<d^2 by positivity)
  linarith only [h,m,mul_le_mul_of_nonneg_left (fine p b a k) b.le]

end
end A366724.Sable
#print axioms A366724.Sable.P_low
#print axioms A366724.Sable.V_bound
#print axioms A366724.Sable.fine
#print axioms A366724.Sable.equal
#print axioms A366724.Sable.strong
end

/- SableBounds -/
section
namespace A366724.Sable
open Finset 
noncomputable section

variable {a u v g d r w z j t s b q x y : ℤ}

def spread (t d : ℤ) :=
  t^4 ≤ 162000*d^7 ∧ (2000≤d → t^4 ≤ 3402*d^7) ∧ t^6 ≤ 9477000000000*d^10

theorem near (p : 0<d) (a : t^2 ≤ 401*d^2) : spread t d := by
  have h : 1 ≤ d^3 := one_le_pow₀ (by omega)
  have k : 1 ≤ d^4 := one_le_pow₀ (by omega)
  have i := pow_le_pow_left₀ (sq_nonneg _) a 2
  have u := pow_le_pow_left₀ (sq_nonneg _) a 3
  refine ⟨?_,?_,?_⟩
  · linarith only [i,mul_le_mul_of_nonneg_right h (show 0≤d^4 by positivity),k]
  · intro w
    have z : 2000 ≤ d^3 := w.trans (le_self_pow₀ (by omega) (by decide))
    linarith only [i,mul_le_mul_of_nonneg_right z (show 0≤d^4 by positivity),k,
      show 0<d^7 by positivity]
  linarith only [u,mul_le_mul_of_nonneg_right k (show 0≤d^6 by positivity),show 0<d^10 by positivity]

theorem wide (p : 0<d) (b : 0<j) (h : t^2*j ≤ 9*d^4)
    (y : 2000≤d → d ≤ 42*j^2 ∧ d^2 ≤ 13000000000*j^3) : spread t d := by
  have q : d ≤ 2000*j^2 := by
    have : 1≤j^2 := one_le_pow₀ (by omega)
    by_cases l : 2000≤d
    · have := (y l).1;omega
    omega
  have u : d^2 ≤ 13000000000*j^3 := by
    by_cases l : 2000≤d
    · exact (y l).2
    have : d^2 ≤ 2000^2 := pow_le_pow_left₀ p.le (by omega) 2
    have : 1≤j^3 := one_le_pow₀ (by omega)
    omega
  have i := pow_le_pow_left₀ (show 0≤t^2*j by positivity) h 2
  have k := pow_le_pow_left₀ (show 0≤t^2*j by positivity) h 3
  refine ⟨?_,?_,?_⟩
  · apply le_of_mul_le_mul_left _ p
    linarith only [i,mul_le_mul_of_nonneg_left q (show 0≤t^4 by positivity)]
  · intro w
    apply le_of_mul_le_mul_left _ p
    linarith only [i,mul_le_mul_of_nonneg_left (y w).1 (show 0≤t^4 by positivity)]
  apply le_of_mul_le_mul_left _ (show 0<d^2 by positivity)
  linarith only [k,mul_le_mul_of_nonneg_left u (show 0≤t^6 by positivity)]

theorem passage (p : 0<d) (e : t^2=4*r+d^2) (l : -6*r≤w) (f : base d r w=0) :
    spread t d := by
  by_cases h : 100*d^2 ≤ r
  · have b := rise p h l f
    have y := pos_index p h b f
    have a := (small_index p h b f).1
    apply wide p y
    · rw [e]
      linarith only [size p h b f,mul_le_mul_of_nonneg_left a (sq_nonneg d)]
    exact fun z ↦ ⟨coarse z y a f rfl,strong z y a f rfl⟩
  exact near p (by omega)

theorem bound (a₀ : 0<a) (p : 0<u) (h : 0<d) (f : Fork.AP a u d 1) :
    spread (2*u+d) d := by
  exact passage h (by unfold Fork.M;ring) (small a₀ p h) (equation f)

theorem any (a₀ : 0<a) (u₀ : 0<u) (v₀ : 0<v) (g₀ : 0<g) (f : Fork.AP a u v g) :
    spread (g*(2*u+v)) (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring]
  exact bound a₀ (by positivity) (by positivity) (rescale f)

end
end A366724.Sable
#print axioms A366724.Sable.near
#print axioms A366724.Sable.wide
#print axioms A366724.Sable.passage
#print axioms A366724.Sable.bound
#print axioms A366724.Sable.any
end
