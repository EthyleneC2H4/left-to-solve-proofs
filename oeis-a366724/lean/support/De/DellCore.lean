import Mathlib.Data.Int.Basic
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.IntervalCases
import Mathlib.Data.ZMod.Basic

/- DellElim -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {X Y R S a b c d M D W : ℤ}

def lead (R S a c : ℤ) := R^3*a^2-S^3*c^2
def diff (R S b d : ℤ) := S^2*d-R^2*b

theorem cleared (f : R*(X^2-29)=S*(Y^2-29))
    (e : R^2*(a*X+b)=S^2*(c*Y+d)) :
    S*lead R S a c*Y^2=2*S^2*c*Y*diff R S b d+diff R S b d^2-29*R^3*(R-S)*a^2 := by
  unfold lead diff
  linear_combination (R^2*a*X+S^2*c*Y+(S^2*d-R^2*b))*e-R^3*a^2*f

theorem diff_bound (l : 0<S) (g : S<R) (r : R ≤ M^2)
    (x : |b| ≤ M) (y : |d| ≤ M) : |diff R S b d| ≤ 2*M^5 := by
  have h : 0 ≤ M := (abs_nonneg _).trans x
  apply (abs_sub (S^2*d) (R^2*b)).trans
  rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg S),abs_of_nonneg (sq_nonneg R)]
  have i : S ≤ M^2 := g.le.trans r
  linarith only [mul_le_mul (pow_le_pow_left₀ l.le i 2) y (abs_nonneg _) (sq_nonneg _),
    mul_le_mul (pow_le_pow_left₀ (l.trans g).le r 2) x (abs_nonneg _) (sq_nonneg _)]

theorem late_bound (l : 0<S) (g : S<R) (r : R ≤ M^2) (u : 0<a) (h : a ≤ M) :
    0 < 29*R^3*(R-S)*a^2 ∧ 29*R^3*(R-S)*a^2 ≤ 29*M^10 := by
  have p := l.trans g
  have t : 0 < R-S := by omega
  refine ⟨by positivity,?_⟩
  rw [show 29*M^10=29*(M^2)^3*M^2*M^2 by ring]
  have q : R-S ≤ M^2 := by omega
  gcongr

theorem shifted (l : 0<S) (g : S<R) (r : R ≤ M^2) (v : 0<c) (f : c ≤ M)
    (y : 0<Y) (w : |W| ≤ 2*M^5) :
    |2*S^2*c*Y*W| ≤ 4*S*M^8*Y := by
  have m := v.trans_le f
  have q : S ≤ M^2 := g.le.trans r
  rw [abs_mul,abs_of_pos (by positivity : 0<2*S^2*c*Y)]
  calc
    _ = 2*S*S*c*Y*|W| := by ring
    _ ≤ 2*S*M^2*M*Y*(2*M^5) := by gcongr
    _ = _ := by ring

end
end A366724.Dell
#print axioms A366724.Dell.cleared
#print axioms A366724.Dell.diff_bound
#print axioms A366724.Dell.late_bound
#print axioms A366724.Dell.shifted
end

/- DellGrowth -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {X Y R S a b c d M D W : ℤ}

theorem leading (l : 0<S) (g : S<R) (r : R ≤ M^2) (u : 0<a) (h : a ≤ M)
    (v : 0<c) (p : c ≤ M) (y : M^2 ≤ Y) (w : |W| ≤ 2*M^5)
    (i : D≠0) (f : S*D*Y^2=2*S^2*c*Y*W+W^2-29*R^3*(R-S)*a^2) :
    Y ≤ 37*M^8 := by
  have m := v.trans_le p
  have j : 0<Y := lt_of_lt_of_le (by positivity) y
  have e := abs_sub (2*S^2*c*Y*W+W^2) (29*R^3*(R-S)*a^2)
  obtain ⟨b,t⟩ := late_bound l g r u h
  rw [abs_of_pos b,← f,abs_mul,abs_mul,abs_of_pos l,abs_of_nonneg (sq_nonneg Y)] at e
  have d := abs_add_le (2*S^2*c*Y*W) (W^2)
  rw [abs_of_nonneg (sq_nonneg W)] at d
  have q := shifted l g r v p j w
  have z := pow_le_pow_left₀ (abs_nonneg W) w 2
  rw [sq_abs] at z
  have a₁ : S*Y^2 ≤ S* |D| * Y^2 := by
    have k := mul_le_mul_of_nonneg_left (Int.one_le_abs i) l.le
    rw [mul_one] at k
    exact mul_le_mul_of_nonneg_right k (sq_nonneg _)
  have a₂ : M^10 ≤ S*M^8*Y := by
    have c₀ : 1 ≤ S := by omega
    have x := mul_le_mul_of_nonneg_right c₀ (show 0 ≤ M^8 by positivity)
    rw [one_mul] at x
    exact (le_of_eq (by ring : M^10=M^8*M^2)).trans
      (mul_le_mul x y (sq_nonneg _) (by positivity))
  apply le_of_mul_le_mul_right _ (mul_pos l j)
  linarith only [e,d,q,z,t,a₁,a₂]

theorem vanished (l : 0<S) (g : S<R) (r : R ≤ M^2) (u : 0<a)
    (v : 0<c) (p : c ≤ M) (y : 0<Y) (w : |W| ≤ 2*M^5)
    (i : lead R S a c=0) (f : 0=2*S^2*c*Y*W+W^2-29*R^3*(R-S)*a^2) :
    Y ≤ 37*M^8 := by
  have z : 0<R := l.trans g
  have t : 0<R-S := by omega
  have m : 1 ≤ M := by omega
  have k : W≠0 := by
    intro h
    rw [h] at f
    linarith only [f,show 0 < R^3*(R-S)*a^2 by positivity]
  have e : |2*S^2*c*Y*W| ≤ 29*R^3*(R-S)*a^2+W^2 := by
    rw [abs_le]
    constructor <;> linarith only [f,sq_nonneg W,show 0 < R^3*(R-S)*a^2 by positivity]
  rw [abs_mul,abs_of_pos (by positivity : 0 < 2*S^2*c*Y)] at e
  have a₀ : 29*R^3*(R-S)*a^2 ≤ S^2*(29*M^6) := by
    rw [show 29*R^3*(R-S)*a^2=S^2*(29*S*(R-S)*c^2) by
      unfold lead at i;linear_combination 29*(R-S)*i]
    have b : S ≤ M^2 := by omega
    have j : R-S ≤ M^2 := by omega
    rw [show 29*M^6=29*M^2*M^2*M^2 by ring]
    gcongr
  have w₁ := Int.one_le_abs k
  have h₁ : W^2 ≤ 2*M^8*(S^2* |W|) := by
    have b : |W| ≤ 2*M^8 := w.trans (mul_le_mul_of_nonneg_left
      (pow_le_pow_right₀ m (by decide)) (by decide))
    have j : 1 ≤ S^2 := one_le_pow₀ (by omega)
    rw [← sq_abs,sq]
    exact mul_le_mul b (le_mul_of_one_le_left (abs_nonneg _) j) (abs_nonneg _) (by positivity)
  have h₂ : 29*R^3*(R-S)*a^2 ≤ 29*M^8*(S^2* |W|) := by
    apply a₀.trans
    have b := pow_le_pow_right₀ m (by decide : 6 ≤ 8)
    rw [mul_comm]
    exact mul_le_mul (by gcongr) (le_mul_of_one_le_right (sq_nonneg _) w₁)
      (sq_nonneg _) (by positivity)
  have t₁ : 1 ≤ c := by omega
  apply le_of_mul_le_mul_right _ (show 0<S^2* |W| by positivity)
  linarith only [e,h₁,h₂,mul_le_mul_of_nonneg_right t₁
    (show 0 ≤ Y*(S^2* |W|) by positivity),show 0 ≤ M^8*(S^2* |W|) by positivity]

end
end A366724.Dell
#print axioms A366724.Dell.leading
#print axioms A366724.Dell.vanished
end

/- DellLimit -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {X Y R S a b c d M D W : ℤ}

theorem combined (l : 0<S) (g : S<R) (r : R ≤ M^2)
    (u : 0<a) (h : a ≤ M) (v : 0<c) (p : c ≤ M) (b' : |b| ≤ M) (d' : |d| ≤ M)
    (y : 0<Y) (f : R*(X^2-29)=S*(Y^2-29)) (e : R^2*(a*X+b)=S^2*(c*Y+d)) :
    Y ≤ 37*M^8 := by
  have m : 1 ≤ M := by omega
  have w := diff_bound l g r b' d'
  have k := cleared f e
  rcases le_total Y (M^2) with t|t
  · have z : M^2 ≤ M^8 := pow_le_pow_right₀ m (by decide)
    linarith only [t,z,y]
  by_cases i : lead R S a c=0
  · rw [i,mul_zero,zero_mul] at k
    exact vanished l g r u v p y w i k
  exact leading l g r u h v p t w i k

def cap (v : ℕ) := 16*((v:ℤ)+1)^3

def ceiling (v : ℕ) := ((v:ℤ)+1)*(37*cap v^8)

def factor : ℤ := 158913789952

variable {v : ℕ}
theorem split (v : ℕ) : ceiling v=factor*((v:ℤ)+1)^25 := by
  unfold ceiling factor cap
  rw [mul_pow,← pow_mul]
  ring

theorem lift (t : 197 ≤ v) :
    ((v:ℤ)+1+1)^50 ≤ 5*((v:ℤ)+1)^50 := by
  have h : 198*((v:ℤ)+1+1) ≤ 199*((v:ℤ)+1) := by omega
  have m := pow_le_pow_left₀ (by positivity) h 50
  rw [mul_pow,mul_pow] at m
  apply le_of_mul_le_mul_left _ (show 0 < (198:ℤ)^50 by decide)
  refine m.trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (by decide +kernel) (by positivity)

set_option maxRecDepth 5000 in
theorem beats (t : 197 ≤ v) : ceiling v^2 < (5:ℤ)^v := by
  induction v,t using Nat.le_induction with
  | base => decide +kernel
  | succ v t ih =>
    rw [pow_succ 5 v]
    rw [split,mul_pow,← pow_mul] at ih ⊢
    rw [Nat.cast_succ]
    have q := mul_le_mul_of_nonneg_left (lift t) (sq_nonneg factor)
    change factor^2*((v:ℤ)+1)^50 < (5:ℤ)^v at ih
    change factor^2*((v:ℤ)+1+1)^50 < (5:ℤ)^v*5
    exact q.trans_lt (by linarith only [ih])

end
end A366724.Dell
#print axioms A366724.Dell.combined
#print axioms A366724.Dell.split
#print axioms A366724.Dell.lift
#print axioms A366724.Dell.beats
end

/- DellSlot -/
section
namespace A366724.Dell
open Finset 
noncomputable section

variable {v : ℕ} {j r w X Y R S a b c d M : ℤ}

def fee (v : ℕ) := 8*((v:ℤ)+1)^2
def gain (j r : ℤ) := 48+6*j*(j-1)+12*r
def offset (j r w : ℤ) := 24+4*j*(j-1)*(4-2*j)+24*r*(1-j)+24*w-121-gain j r

structure Slot (v : ℕ) (a b : ℤ) : Prop where
  positive : 0<a
  tight : a ≤ fee v
  usual : a ≤ cap v
  limited : |b| ≤ cap v

theorem fee_le (v : ℕ) : fee v ≤ cap v := by
  unfold fee cap
  apply sub_nonneg.mp
  ring_nf
  positivity

theorem slot (h : 2 ≤ v) (hj : 1 ≤ j) (jv : j ≤ v)
    (hr : 0 ≤ r) (rj : r < j) (hw : 0 ≤ w) (wv : w ≤ v) :
    Slot v (gain j r) (offset j r w) := by
  have p : 0 ≤ j := by omega
  have g : (2:ℤ) ≤ v := by omega
  have u := Int.natCast_nonneg v
  have m := pow_le_pow_left₀ p jv 2
  have n := pow_le_pow_left₀ p jv 3
  have a : 0<gain j r := by
    unfold gain
    linarith only [mul_nonneg p (show 0 ≤ j-1 by omega),hr]
  have t : gain j r ≤ fee v := by
    unfold gain fee
    linarith only [m,jv,show r+1 ≤ j by omega,g,pow_le_pow_left₀ (by decide) g 2]
  refine ⟨a,t,t.trans (fee_le v),?_⟩
  have b : r*j ≤ (v:ℤ)^2 := by rw [pow_two];gcongr;omega
  have z₁ := mul_nonneg hr (show 0 ≤ j-1 by omega)
  have z₂ : 0 ≤ j*(j-1)*(j-2) := by
    rcases eq_or_lt_of_le hj with q|q
    · subst j;norm_num
    have : 0 ≤ j-2 := by omega
    have : 0 ≤ j-1 := by omega
    positivity
  rw [abs_le]
  unfold offset cap
  unfold fee at t
  constructor
  · linarith only [n,b,p,hr,t,hw,mul_nonneg p p,g,
      pow_le_pow_left₀ (by decide) g 2,pow_le_pow_left₀ (by decide) g 3,jv]
  linarith only [z₁,z₂,a,wv,u,sq_nonneg (v:ℤ),pow_nonneg u 3]

theorem special (h : 2 ≤ v) (l : 0 ≤ b) (r : b ≤ (96+12*(v:ℤ)*(v+1))*v) :
    Slot v 48 (b-48*(2*v+1:ℤ)) := by
  have g : (2:ℤ) ≤ v := by omega
  have c : 48 ≤ fee v := by unfold fee;nlinarith only [g]
  refine ⟨by decide,c,c.trans (fee_le v),?_⟩
  rw [abs_le]
  unfold cap
  have u := Int.natCast_nonneg v
  constructor <;> linarith only [l,r,g,sq_nonneg ((v:ℤ)-2),pow_le_pow_left₀ (by decide) g 2,pow_nonneg u 3]

theorem norm (h : 2 ≤ v) (p : Slot v a b) :
    |b^2-29*a^2| ≤ cap v^2 := by
  have u : (3:ℤ) ≤ v+1 := by omega
  have r : 29*a^2 ≤ cap v^2 := by
    have t := pow_le_pow_left₀ p.positive.le p.tight 2
    unfold fee at t
    unfold cap
    have q := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by decide) u 2)
      (by positivity : 0 ≤ ((v:ℤ)+1)^4)
    linarith only [t,q,show 0 ≤ ((v:ℤ)+1)^4 by positivity]
  have t := pow_le_pow_left₀ (abs_nonneg b) p.limited 2
  rw [sq_abs] at t
  rw [abs_le]
  constructor <;> linarith only [r,t,sq_nonneg a,sq_nonneg b]

end
end A366724.Dell
#print axioms A366724.Dell.fee_le
#print axioms A366724.Dell.slot
#print axioms A366724.Dell.special
#print axioms A366724.Dell.norm
end
