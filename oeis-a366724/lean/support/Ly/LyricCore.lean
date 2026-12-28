import SeriesBound
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.NormNum

/- LyricPair -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

variable {N y z f g x w i j h a b c d e u v : ℝ}

def shift (y f x : ℝ) := y^2*f^2+29-x^2

structure Node (N y z i f x : ℝ) : Prop where
  xpos : 0≤x
  near : 1≤f
  identity : f^4=1+8*i*z
  left : 0 ≤ i
  right : i ≤ N
  nonneg : 0≤shift y f x
  small : shift y f x*y ≤ 384*N^2

def cor (f g : ℝ) := 29*(f^2+g^2)/(2*f*g)
def block (f g : ℝ) := (f+g)^2*(f^2+g^2)^2*f*g

theorem within (_h : 1≤f) (k : f^4≤2) : f≤2 := by
  by_contra! w
  have t := pow_le_pow_left₀ (by norm_num : (0:ℝ)≤2) w.le 4
  norm_num at t
  linarith

theorem Node.top (p : Node N y z i f x) (s : 0≤z) (l : 8*N*z≤1) :
    f≤2 := by
  apply within p.near
  rw [p.identity]
  linarith only [l,mul_le_mul_of_nonneg_right p.right s]

theorem Node.box (p : Node N y z i f x) (s : 0≤z) (l : 8*N*z≤1) :
    x^2≤y^2*f^2+29 ∧ y^2*f^2+29 ≤ 4*y^2+29 := by
  have a := p.nonneg
  have b := p.near
  unfold shift at a
  refine ⟨by linarith only [a],?_⟩
  linarith only [mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by linarith : 0≤f) (p.top s l) 2) (sq_nonneg y)]

theorem cor_eq (a : 1≤f) (b : 1≤g) : cor f g*(2*f*g)=29*(f^2+g^2) :=
  div_mul_cancel₀ _ (by positivity)

theorem cor_bounds (a : 1≤f) (b : 1≤g) (e : f≤2) (t : g≤2) :
    29≤cor f g ∧ cor f g≤116 := by
  have s : 1≤f*g := one_le_mul_of_one_le_of_one_le a b
  have k := cor_eq a b
  constructor <;> apply le_of_mul_le_mul_right _ (show 0<2*f*g by positivity)
  · linarith only [k,sq_nonneg (f-g)]
  nlinarith only [k,s,pow_le_pow_left₀ (by linarith : 0≤f) e 2,
    pow_le_pow_left₀ (by linarith : 0≤g) t 2]

theorem pair_id (a : 1≤f) (b : 1≤g) (x w y : ℝ) :
    (y^2*f*g+cor f g)^2-(x*w)^2 =
      cor f g^2-29^2+shift y f x*(y^2*g^2+29)+shift y g w*x^2 := by
  unfold shift
  linear_combination y^2*cor_eq a b

end
end A366724.Lyric
#print axioms A366724.Lyric.within
#print axioms A366724.Lyric.Node.top
#print axioms A366724.Lyric.Node.box
#print axioms A366724.Lyric.cor_eq
#print axioms A366724.Lyric.cor_bounds
#print axioms A366724.Lyric.pair_id
end

/- LyricDelta -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

variable {N y z f g x w i j h a b c d e u v : ℝ}

theorem pair_order (p : Node N y z i f x) (q : Node N y z j g w)
    (n : 1≤N) (s : 0≤z) (l : 8*N*z≤1) (r : 1≤y) :
    x*w ≤ y^2*f*g+cor f g ∧ (y^2*f*g+cor f g-(x*w))*y ≤ 50000*N^2 := by
    have a := p.near
    have b := q.near
    have k := pair_id a b x w y
    obtain ⟨c,t⟩ := cor_bounds a b (p.top s l) (q.top s l)
    have e : 0≤(y^2*f*g+cor f g)^2-(x*w)^2 := by
      rw [k]
      exact add_nonneg (add_nonneg (sub_nonneg.mpr
        (pow_le_pow_left₀ (by norm_num) c 2)) (mul_nonneg p.nonneg (by positivity)))
        (mul_nonneg q.nonneg (sq_nonneg _))
    have r₀ : 0<y^2*f*g+cor f g := by positivity
    have q₀ : 0≤x*w := mul_nonneg p.xpos q.xpos
    have v : x*w ≤ y^2*f*g+cor f g := by
      by_contra! v
      have := pow_lt_pow_left₀ v r₀.le (by decide : 2≠0)
      linarith
    refine ⟨v,?_⟩
    have ry : 1≤y^2 := one_le_pow₀ r
    have rn : 1≤N^2 := one_le_pow₀ n
    have m : y^2 ≤ y^2*f*g+cor f g+x*w := by
      linarith only [q₀,c,mul_le_mul_of_nonneg_left (one_le_mul_of_one_le_of_one_le a b) (sq_nonneg y)]
    have pd : shift y f x*y*(y^2*g^2+29) ≤ 384*N^2*(33*y^2) :=
      mul_le_mul p.small (by linarith only [(q.box s l).2,ry]) (by positivity) (by positivity)
    have qd : shift y g w*y*x^2 ≤ 384*N^2*(33*y^2) :=
      mul_le_mul q.small (by linarith only [(p.box s l).1,(p.box s l).2,ry]) (by positivity) (by positivity)
    have cd : cor f g^2*y ≤ 116^2*(N^2*y^2) :=
      mul_le_mul (pow_le_pow_left₀ (by linarith) t 2)
        (by nlinarith only [mul_le_mul_of_nonneg_right rn (sq_nonneg y),r]) (by positivity) (by positivity)
    apply le_of_mul_le_mul_right _ (show 0<y^2 by positivity)
    linarith only [pd,qd,cd,congrArg (fun z ↦ z*y) k,r,
      mul_le_mul_of_nonneg_left m (mul_nonneg (sub_nonneg.mpr v) (by positivity : 0≤y)),
      show 0<N^2*y^2 by positivity]

end
end A366724.Lyric
#print axioms A366724.Lyric.pair_order
end

/- LyricBlock -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

variable {N y z f g x w i j h a b c d e u v : ℝ}

theorem block_cap (a : 1≤f) (b : 1≤g) (r : f≤h) (s : g≤h) :
    block f g ≤ 16*(h^4)^2 := by
  have h₀ := a.trans r
  have i : f+g≤2*h := by linarith
  have j : f^2+g^2≤2*h^2 := by
    linarith only [pow_le_pow_left₀ (by positivity) r 2,pow_le_pow_left₀ (by positivity) s 2]
  unfold block
  calc
    _ ≤ (2*h)^2*(2*h^2)^2*h*h := by gcongr
    _ = _ := by ring

theorem block_bounds (p : Node N y z i f x) (q : Node N y z j g w)
    (s : 0≤z) (l : 8*N*z≤1) :
    16 ≤ block f g ∧ block f g ≤ 16*(1+24*N*z) := by
  have a := p.near
  have b := q.near
  have n := p.left.trans p.right
  constructor
  · have v : (2:ℝ)≤f+g := by linarith
    have t : (2:ℝ)≤f^2+g^2 := by nlinarith [one_le_pow₀ a (n:=2),one_le_pow₀ b (n:=2)]
    unfold block
    calc
      _ = (2:ℝ)^2*2^2*1*1 := by norm_num
      _ ≤ _ := by gcongr
  have k : (max f g)^4 ≤ 1+8*N*z := by
    rcases max_choice f g with i|i
    · rw [i,p.identity];gcongr;exact p.right
    rw [i,q.identity];gcongr;exact q.right
  apply (block_cap a b (le_max_left f g) (le_max_right f g)).trans
  linarith only [pow_le_pow_left₀ (by positivity) k 2,
    mul_le_mul_of_nonneg_left l (show 0 ≤ N*z by positivity)]

theorem displacement (p : Node N y z i f x) (q : Node N y z j g w) :
    (cor f g-29)*block f g=928*(i-j)^2*z^2 := by
  have t : f^4-g^4=8*(i-j)*z := by rw [p.identity,q.identity];ring
  have e := cor_eq p.near q.near
  unfold block
  calc
    _ = 29/2*(f^4-g^4)^2 := by
      linear_combination (f+g)^2*(f^2+g^2)^2/2*e
    _ = _ := by rw [t];ring

theorem rho (p : Node N y z i f x) (q : Node N y z j g w)
    (s : 0≤z) (l : 8*N*z≤1) :
    0≤29+58*(i-j)^2*z^2-cor f g ∧ 29+58*(i-j)^2*z^2-cor f g≤1392*N^3*z^3 := by
  obtain ⟨a,b⟩ := block_bounds p q s l
  have h := displacement p q
  have n := p.left.trans p.right
  have m : (i-j)^2 ≤ N^2 := by
    rw [← sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) (abs_le.mpr (by
      constructor <;> linarith only [p.left,p.right,q.left,q.right])) 2
  have c := mul_le_mul_of_nonneg_right a (show 0≤N^3*z^3 by positivity)
  have g₀ := mul_le_mul_of_nonneg_right b (show 0≤(i-j)^2*z^2 by positivity)
  have o := mul_le_mul_of_nonneg_right m (show 0≤N*z^3 by positivity)
  constructor <;> apply le_of_mul_le_mul_right _ (show 0<block f g by linarith only [a])
  · linarith only [h,mul_le_mul_of_nonneg_right a (show 0≤(i-j)^2*z^2 by positivity)]
  linarith only [h,c,g₀,o]

end
end A366724.Lyric
#print axioms A366724.Lyric.block_cap
#print axioms A366724.Lyric.block_bounds
#print axioms A366724.Lyric.displacement
#print axioms A366724.Lyric.rho
end

/- LyricError -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

variable {N y z f g x w i j h a b c d e u v : ℝ}

def error (N y z : ℝ) := 50000*N^2/y+1392*N^3*z^3

theorem pair (p : Node N y z i f x) (q : Node N y z j g w)
    (n : 1≤N) (s : 0≤z) (l : 8*N*z≤1) (r : 1≤y) :
    |x*w-29-y^2*(f*g)-58*(i-j)^2*z^2| ≤ error N y z := by
  obtain ⟨t,b⟩ := pair_order p q n s l r
  obtain ⟨a,c⟩ := rho p q s l
  have h := (le_div_iff₀ (show 0<y by linarith)).mpr b
  rw [abs_le,error]
  constructor <;> linarith only [h,a,c,t]

theorem poly_close (b : 1≤f) (h : 0≤g) (u : |g^4-f^4|≤x) : |g-f|≤x := by
  have t : 1 ≤ g^3+g^2*f+g*f^2+f^3 := by
    linarith only [one_le_pow₀ b (n:=3),show 0≤g^3+g^2*f+g*f^2 by positivity]
  calc
    _ ≤ |g-f| * (g^3+g^2*f+g*f^2+f^3) := le_mul_of_one_le_right (abs_nonneg _) t
    _ = |g^4-f^4| := by
      rw [show g^4-f^4=(g-f)*(g^3+g^2*f+g*f^2+f^3) by ring,abs_mul,abs_of_nonneg (by linarith : 0≤g^3+g^2*f+g*f^2+f^3)]
    _ ≤ _ := u

theorem binom (b : 0≤g) (k : g≤2)
    (m : |x-f|≤v) (l : |w-g|≤v) (u : -2≤x) (t : x≤2) :
    |x*w-f*g|≤4*v := by
  rw [show x*w-f*g=x*(w-g)+(x-f)*g by ring]
  have r := (abs_nonneg _).trans m
  apply (abs_add_le _ _).trans
  rw [abs_mul,abs_mul,abs_of_nonneg b]
  linarith only [mul_le_mul (abs_le.mpr ⟨u,t⟩) l (abs_nonneg _) (by norm_num),
    mul_le_mul m k b r]

end
end A366724.Lyric
#print axioms A366724.Lyric.pair
#print axioms A366724.Lyric.poly_close
#print axioms A366724.Lyric.binom
end

/- LyricDigits -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

open Series
variable {p q : Poly} {B : ℤ} {n k H : ℕ} {x : ℝ}

def digit (B : ℤ) : Poly → ℤ
  | [] => 0
  | a::p => a+B*digit B p

def size (i : ℕ) : Poly → ℕ
  | [] => 0
  | a::p => a.natAbs+i*size i p

def dilate (i : ℕ) : Poly → Poly
  | [] => []
  | a::p => a::scale i (dilate i p)

theorem digit_add (B : ℤ) (p q : Poly) : digit B (p +ₚ q)=digit B p+digit B q := by
  induction p generalizing q with
  | nil => cases q <;> simp [digit,add]
  | cons a p ih =>
    cases q with
    | nil => simp [add,digit]
    | cons b q => rw [add,digit,digit,digit,ih];ring

theorem digit_mul (B : ℤ) (a : ℤ) (p : Poly) : digit B (scale a p)=a*digit B p := by
  induction p with
  | nil => simp [digit,scale]
  | cons b p ih =>
    rw [show scale a (b::p)=a*b::scale a p by rfl,digit,digit,ih];ring

theorem digit_prod (B : ℤ) (p q : Poly) : digit B (p *ₚ q)=digit B p*digit B q := by
  induction p with
  | nil => simp [digit,Series.mul]
  | cons a p ih => rw [Series.mul,digit_add,digit_mul,digit,digit,ih];ring

theorem digit_dilate (B : ℤ) (i : ℕ) (p : Poly) :
    digit B (dilate i p)=digit (i*B) p := by
  induction p with
  | nil => rfl
  | cons a p ih => rw [dilate,digit,digit,digit_mul,ih];ring

theorem val_dilate (x : ℝ) (i : ℕ) (p : Poly) : val x (dilate i p)=val (i*x) p := by
  induction p with
  | nil => rfl
  | cons a p ih => rw [dilate,Series.val,Series.val,factor,ih,Int.cast_natCast];ring

theorem cost_add (p q : Poly) : weight (p +ₚ q) ≤ weight p+weight q := by
  induction p generalizing q with
  | nil => cases q <;> simp [weight,add]
  | cons a p ih =>
    cases q with
    | nil => simp [weight,add]
    | cons b q => rw [add,weight,weight,weight];have := ih q;have := Int.natAbs_add_le a b;omega

theorem cost_scale (a : ℤ) (p : Poly) : weight (scale a p)=a.natAbs*weight p := by
  induction p with
  | nil => simp [weight,scale]
  | cons b p ih =>
    rw [show scale a (b::p)=a*b::scale a p by rfl,weight,weight,Int.natAbs_mul,ih];ring

theorem cost_prod (p q : Poly) : weight (p *ₚ q) ≤ weight p*weight q := by
  induction p with
  | nil => simp [weight,Series.mul]
  | cons a p ih =>
    rw [Series.mul]
    apply (cost_add _ _).trans
    rw [cost_scale,weight,Int.natAbs_zero,zero_add,weight,add_mul]
    exact Nat.add_le_add_left ih _

theorem cost_dilate (i : ℕ) (p : Poly) : weight (dilate i p)=size i p := by
  induction p with
  | nil => rfl
  | cons a p ih => rw [dilate,weight,size,cost_scale,Int.natAbs_natCast,ih]

theorem digit_zeros (a : (weight p:ℤ)<B) (h : B^n ∣ digit B p) : zeroTo n p=true := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih =>
    cases p with
    | nil => rfl
    | cons t p =>
      rw [digit,pow_succ'] at h
      rw [weight,Nat.cast_add,Int.natCast_natAbs] at a
      have b : 0 < B := by have := abs_nonneg t;omega
      have u : B ∣ t := by
        have r := dvd_trans (dvd_mul_right B _) h
        exact (dvd_add_left (dvd_mul_right _ _)).mp r
      have w : t=0 := by
        by_contra y
        have := Int.le_of_dvd (abs_pos.mpr y) (show B ∣ |t| by rw [dvd_abs];exact u)
        omega
      rw [w,zero_add] at h
      rw [w,zeroTo,Bool.and_eq_true]
      obtain ⟨m,l⟩ := h
      rw [mul_assoc] at l
      exact ⟨by decide,ih (by rw [w,abs_zero] at a;omega) ⟨m,mul_left_cancel₀ b.ne' l⟩⟩

end
end A366724.Lyric
#print axioms A366724.Lyric.digit_prod
#print axioms A366724.Lyric.val_dilate
#print axioms A366724.Lyric.cost_prod
#print axioms A366724.Lyric.digit_zeros
end

/- LyricStencil -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

open Series
abbrev Entry := ℕ × ℕ × ℤ
abbrev Stencil := List Entry
variable {p : Poly} {s : Stencil} {B : ℤ} {n k H : ℕ} {x : ℝ}

def combine (p : Poly) : Stencil → Poly
  | [] => []
  | (i,j,c)::s => scale c (dilate i p *ₚ dilate j p) +ₚ combine p s

def cost (p : Poly) : Stencil → ℕ
  | [] => 0
  | (i,j,c)::s => c.natAbs*(size i p*size j p)+cost p s

def read (B : ℤ) (p : Poly) : Stencil → ℤ
  | [] => 0
  | (i,j,c)::s => c*(digit (i*B) p*digit (j*B) p)+read B p s

def act {R : Type} [CommRing R] (f : ℕ → ℕ → R) : Stencil → R
  | [] => 0
  | (i,j,c)::s => (c:R)*f i j+act f s

def dist (s : Stencil) := act (fun i j ↦ ((i:ℤ)-j)^2) s

def total : Stencil → ℕ
  | [] => 0
  | (_,_,c)::s => c.natAbs+total s

def scope (n : ℕ) : Stencil → Bool
  | [] => true
  | (i,j,_)::s => decide (i≤n) && decide (j≤n) && scope n s

theorem mask (B : ℤ) (p : Poly) (s : Stencil) : digit B (combine p s)=read B p s := by
  induction s with
  | nil => rfl
  | cons t s ih =>
    obtain ⟨i,j,c⟩ := t
    rw [combine,digit_add,digit_mul,digit_prod,digit_dilate,digit_dilate,read,ih]

theorem mass (p : Poly) (s : Stencil) : weight (combine p s) ≤ cost p s := by
  induction s with
  | nil => exact le_rfl
  | cons t s ih =>
    obtain ⟨i,j,c⟩ := t
    rw [combine,cost]
    apply (cost_add _ _).trans
    rw [cost_scale,← cost_dilate,← cost_dilate]
    exact Nat.add_le_add (Nat.mul_le_mul_left _ (cost_prod _ _)) ih

theorem apply_eval (x : ℝ) (p : Poly) (s : Stencil) :
    Series.val x (combine p s)=act
      (fun i j ↦ Series.val (i*x) p * Series.val (j*x) p) s := by
  induction s with
  | nil => rfl
  | cons t s ih =>
    obtain ⟨i,j,c⟩ := t
    rw [combine,Series.sum,Series.factor,Series.prod,val_dilate,val_dilate,act,ih]

def quart (p : Poly) := (p *ₚ p) *ₚ (p *ₚ p) +ₚ [-1,-8]
theorem quart_cost (p : Poly) : weight (quart p) ≤ weight p^4+9 := by
  apply (cost_add _ _).trans
  rw [show weight p^4=(weight p*weight p)*(weight p*weight p) by ring]
  exact Nat.add_le_add ((cost_prod _ _).trans
    (Nat.mul_le_mul (cost_prod _ _) (cost_prod _ _))) le_rfl

theorem quart_read (B : ℤ) (p : Poly) : digit B (quart p) = digit B p^4-1-8*B := by
  rw [quart,digit_add,digit_prod,digit_prod]
  simp only [digit]
  ring

theorem quart_eval (x : ℝ) (p : Poly) :
    Series.val x (quart p)=Series.val x p^4-(1+8*x) := by
  rw [quart,Series.sum,Series.prod,Series.prod]
  simp only [Series.val];push_cast;ring

end
end A366724.Lyric
#print axioms A366724.Lyric.mask
#print axioms A366724.Lyric.mass
#print axioms A366724.Lyric.apply_eval
#print axioms A366724.Lyric.quart_cost
#print axioms A366724.Lyric.quart_read
#print axioms A366724.Lyric.quart_eval
end

/- LyricRead -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

open Series
variable {p : Poly} {s : Stencil} {B : ℤ} {n k H : ℕ} {x z y N T : ℝ}
variable {F : ℕ → ℝ} {i j : ℕ}

def tested (k n H : ℕ) (B : ℤ) (p : Poly) (s : Stencil) : Prop :=
  scope n s=true ∧ 1≤dist s ∧ dist s ≤ H ∧ total s ≤ H ∧
  zeroTo 1 (p +ₚ [-1])=true ∧ weight (p +ₚ [-1])≤ H ∧ 10^24 ≤ H ∧ 1 ≤ k ∧
  (cost p s:ℤ)<B ∧ ((weight p:ℤ)^4+9)<B ∧
  (1+4*total s)*(B.toNat) ≤ H^(2*k) ∧
  B^(2*k+2) ∣ digit B p^4-1-8*B ∧ B^(2*k+2) ∣ read B p s

instance : Decidable (tested k n H B p s) := by unfold tested;infer_instance

def Fits (k n H : ℕ) (s : Stencil) :=
  ∃ B : ℤ, ∃ p : Poly, tested k n H B p s

theorem solution (h : tested k n H B p s) :
    bound (2*k+2) B.toNat (quart p)=true ∧
    bound (2*k+2) B.toNat (combine p s)=true ∧
    bound 1 H (p +ₚ [-1])=true := by
  obtain ⟨_,_,_,_,l,m,_,_,u,y,_,z,r⟩ := h
  have i : (weight (quart p):ℤ)<B := by
    apply lt_of_le_of_lt _ y
    exact_mod_cast quart_cost p
  have j : (weight (combine p s):ℤ)<B := by
    exact lt_of_le_of_lt (by exact_mod_cast mass p s) u
  have e := digit_zeros i (show B^(2*k+2)∣digit B (quart p) by rw [quart_read];exact z)
  have f := digit_zeros j (show B^(2*k+2)∣digit B (combine p s) by rw [mask];exact r)
  simp only [bound,e,f,l,Bool.and_eq_true,decide_eq_true_eq,true_and]
  omega

end
end A366724.Lyric
#print axioms A366724.Lyric.solution
end

/- LyricRoots -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

open Series
variable {p : Poly} {s : Stencil} {B : ℤ} {n k H : ℕ} {x z y N T : ℝ}
variable {F : ℕ → ℝ} {i j : ℕ}

theorem unary {r y : ℝ} (f : 1≤r) (v : r^4=1+8*x)
    (e : tested k n H B p s) (a : 0≤x) (h : x≤y) (b : y≤1) (t : H*y≤1) :
    |Series.val x p-r| ≤ (B.toNat:ℝ)*y^(2*k+2) ∧ |Series.val x p|≤2 := by
  obtain ⟨i,_,l⟩ := solution e
  have m := useBound a (h.trans b) l
  rw [Series.sum,pow_one] at m
  simp only [Series.val] at m
  push_cast at m
  have t₀ := mul_le_mul_of_nonneg_left h (Nat.cast_nonneg (α:=ℝ) H)
  rw [abs_le] at m
  refine ⟨?_,abs_le.mpr (by constructor <;> linarith only [m,t₀,t])⟩
  apply poly_close f (by linarith only [m,t₀,t])
  have u := useBound a (h.trans b) i
  rw [quart_eval,← v] at u
  exact u.trans (by gcongr)

theorem twice {r t : ℝ} (p₀ : Node N y z i r x) (q₀ : Node N y z j t T)
    (h : tested k n H B p s) (a : 0≤z) (b : N*z≤1) (u : H*(N*z)≤1) (l : 8*N*z≤1) :
    |Series.val (i*z) p*Series.val (j*z) p-r*t| ≤ 4*((B.toNat:ℝ)*(N*z)^(2*k+2)) := by
  have r₀ := unary p₀.near (show r^4=1+8*((i:ℝ)*z) by rw [p₀.identity];ring)
    h (by positivity) (mul_le_mul_of_nonneg_right p₀.right a) b u
  have t₀ := unary q₀.near (show t^4=1+8*((j:ℝ)*z) by rw [q₀.identity];ring)
    h (by positivity) (mul_le_mul_of_nonneg_right q₀.right a) b u
  have v := abs_le.mp r₀.2
  exact binom (by linarith only [q₀.near]) (q₀.top a l) r₀.1 t₀.1 v.1 v.2

theorem add_error {t a b c d : ℝ} {c₀ : ℤ} (p : |a-b|≤t) (q : |c-d|≤y) :
    |(c₀:ℝ)*a+c-((c₀:ℝ)*b+d)| ≤ (c₀.natAbs:ℝ)*t+y := by
  rw [show (c₀:ℝ)*a+c-((c₀:ℝ)*b+d)=c₀*(a-b)+(c-d) by ring]
  apply (abs_add_le _ _).trans
  rw [abs_mul,show (c₀.natAbs:ℝ)=|(c₀:ℝ)| by rw [← Int.cast_natCast,Int.natCast_natAbs,Int.cast_abs]]
  exact add_le_add (mul_le_mul_of_nonneg_left p (abs_nonneg _)) q

end
end A366724.Lyric
#print axioms A366724.Lyric.unary
#print axioms A366724.Lyric.twice
#print axioms A366724.Lyric.add_error
end

/- LyricRows -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

open Series
variable {p : Poly} {s : Stencil} {B : ℤ} {n k H : ℕ} {x z y N T : ℝ}
variable {F : ℕ → ℝ} {i j : ℕ}
variable {X : ℕ → ℤ} {f g : ℕ → ℕ → ℝ}

theorem act_bound (h : scope n s=true) (p : ∀ i j, i≤n → j≤n → |f i j-g i j|≤x) :
    |act f s-act g s| ≤ (total s:ℝ)*x := by
  induction s with
  | nil => simp [act,total]
  | cons t s ih =>
    obtain ⟨i,j,c⟩ := t
    simp only [scope,Bool.and_eq_true,decide_eq_true_eq] at h
    rw [act,act,total,Nat.cast_add,add_mul]
    exact add_error (p i j h.1.1 h.1.2) (ih h.2)

def track (F : ℕ → ℝ) : ℕ → ℕ → ℝ := fun i j ↦ F i*F j
def integer (X : ℕ → ℤ) (s : Stencil) := act (fun i j ↦ X i*X j-29) s
def matchAt (N y z : ℝ) (n : ℕ) (F : ℕ → ℝ) (X : ℕ → ℤ) :=
  ∀ i ≤ n, Node N y z i (F i) (X i)

theorem centered (s : Stencil) :
    act (fun i j ↦ y^2*(F i*F j)+58*((i:ℝ)-j)^2*z^2) s=
    y^2*act (track F) s+58*(dist s:ℝ)*z^2 := by
  induction s with
  | nil => simp [act,dist]
  | cons t s ih =>
    obtain ⟨i,j,c⟩ := t
    rw [act,ih,act]
    simp only [dist,act]
    push_cast
    unfold track;ring

theorem applied (s : Stencil) :
    act (fun i j ↦ (X i:ℝ)*X j-29) s=(integer X s:ℝ) := by
  induction s with
  | nil => simp [integer,act]
  | cons t s ih =>
    obtain ⟨i,j,c⟩ := t
    unfold integer at *
    rw [act,act,ih]
    push_cast;rfl

theorem transfer (w : scope n s=true) (v : matchAt N y z n F X)
    (b : 1≤N) (a : 0≤z) (l : 8*N*z≤1) (r : 1≤y) :
    |(integer X s:ℝ) - (y^2*act (track F) s+58*(dist s:ℝ)*z^2)| ≤ (total s:ℝ)*error N y z := by
  rw [← centered,← applied]
  apply act_bound w
  intro i j u t
  rw [← sub_sub]
  exact pair (v _ u) (v _ t) b a l r

end
end A366724.Lyric
#print axioms A366724.Lyric.act_bound
#print axioms A366724.Lyric.centered
#print axioms A366724.Lyric.applied
#print axioms A366724.Lyric.transfer
end

/- LyricWeighted -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

open Series
variable {p : Poly} {s : Stencil} {B : ℤ} {n k H : ℕ} {x z y N T : ℝ}
variable {F : ℕ → ℝ} {i j : ℕ}
variable {X : ℕ → ℤ} {f g : ℕ → ℕ → ℝ}

theorem leading (e : tested k n H B p s) (t : matchAt N y z n F X)
    (c : 1≤N) (a : 0≤z) (u : H*(N*z)≤1) (l : 8*N*z≤1) :
    |act (track F) s| ≤ (H:ℝ)^(2*k)*(N*z)^(2*k+2) := by
  have b : N*z≤1 := by nlinarith [mul_nonneg (by linarith : 0≤N) a]
  have d : z≤N*z := le_mul_of_one_le_left a c
  have m := useBound a (d.trans b) (solution e).2.1
  rw [apply_eval] at m
  let g := fun i j : ℕ ↦ Series.val (i*z) p*Series.val (j*z) p
  have j : |act g s-act (track F) s| ≤ (total s:ℝ)*
      (4*((B.toNat:ℝ)*(N*z)^(2*k+2))) := by
    apply act_bound e.1
    intro i j r x
    exact twice (t _ r) (t _ x) e a b u l
  have r : |act (track F) s| ≤ |act g s-act (track F) s|+|act g s| := by
    simpa only [sub_sub_cancel] using abs_sub (act g s) (act g s-act (track F) s) |>.trans_eq (add_comm _ _)
  obtain ⟨_,_,_,_,_,_,_,_,_,_,v,_⟩ := e
  have i : (1+4*(total s:ℝ))*(B.toNat:ℝ)≤(H:ℝ)^(2*k) := by exact_mod_cast v
  apply r.trans
  have w : |act g s| ≤ (B.toNat:ℝ)*(N*z)^(2*k+2) := m.trans (by gcongr)
  linarith only [j,w,mul_le_mul_of_nonneg_right i (show 0 ≤ (N*z)^(2*k+2) by positivity)]

theorem approximation (e : tested k n H B p s) (t : matchAt N y z n F X)
    (c : 1≤N) (a : 0≤z) (u : H*(N*z)≤1) (l : 8*N*z≤1) (r : 1≤y) :
    |(integer X s:ℝ)-58*(dist s:ℝ)*z^2| ≤
      (total s:ℝ)*error N y z+y^2*((H:ℝ)^(2*k)*(N*z)^(2*k+2)) := by
  have v := transfer e.1 t c a l r
  have w := mul_le_mul_of_nonneg_left (leading e t c a u l) (sq_nonneg y)
  rw [← abs_of_nonneg (sq_nonneg y),← abs_mul] at w
  rw [abs_of_nonneg (sq_nonneg y)] at w
  rw [abs_le] at v w ⊢
  constructor <;> linarith only [v,w]

end
end A366724.Lyric
#print axioms A366724.Lyric.leading
#print axioms A366724.Lyric.approximation
end

/- LyricSmall -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

variable {z y N T a : ℝ} {k : ℕ}

def scaleAt (T N z : ℝ) := 10000*T*N^3*z

theorem step₁ (b : 1≤N) (c : 0<z) (p : 10^24≤T) (t : scaleAt T N z≤1) :
    50000*(10^10)^5*T*N^7*z^3 ≤ 1 := by
  have u : 50000*((10:ℝ)^10)^5 ≤ 10000^3*T^2 := by
    linarith only [pow_le_pow_left₀ (by norm_num) p 2]
  have v : 1≤N^2 := one_le_pow₀ b
  have T₀ : 0<T := by linarith only [p]
  unfold scaleAt at t
  have w := pow_le_pow_left₀ (by positivity) t 3
  linarith only [w,mul_le_mul_of_nonneg_right u (show 0 ≤ T*N^7*z^3 by positivity),
    mul_le_mul_of_nonneg_right v (show 0 ≤ T^3*N^7*z^3 by positivity)]

theorem step₂ (b : 1≤N) (c : 0<z) (p : 10^24≤T) (r : 1≤y) (t : scaleAt T N z≤1)
    (e : 1 ≤ y*(10^10*N*z)^5) :
    T*error N y z ≤ 2*z^2 := by
  have h := step₁ b c p t
  have T₀ : 0<T := by linarith only [p]
  have l : 50000*T*N^2/y≤z^2 := by
    have h₁ : 1/y ≤ (10^10*N*z)^5 := (div_le_iff₀' (by linarith : 0<y)).mpr e
    rw [show 50000*T*N^2/y=(1/y)*(50000*T*N^2) by ring]
    linarith only [mul_le_mul_of_nonneg_right h₁ (show 0≤50000*T*N^2 by positivity),
      mul_le_mul_of_nonneg_right h (sq_nonneg z)]
  unfold scaleAt at t
  have q : 1392*T*N^3*z^3 ≤ z^2 := by
    linarith only [mul_le_mul_of_nonneg_right t (sq_nonneg z),sq_nonneg z]
  unfold error
  rw [div_eq_mul_inv] at l ⊢
  linarith only [q,l]

theorem step₃ (b : 1≤N) (c : 0<z) (p : 10^24≤T) (r : 1≤y) (s : 1≤k)
    (t : y*(scaleAt T N z)^k ≤ 1) :
    y^2*(T^(2*k)*(N*z)^(2*k+2)) ≤ z^2 := by
  have T₀ : 0<T := by linarith only [p]
  have i : N≤(10000*N^2)^k := calc
    _ ≤ 10000*N^2 := by nlinarith only [b]
    _ ≤ _ := le_self_pow₀ (by nlinarith only [b]) (by omega)
  have h : y*(T*(N*z))^k*N ≤ 1 := by
    apply le_trans _ t
    rw [show scaleAt T N z=T*(N*z)*(10000*N^2) by unfold scaleAt;ring,mul_pow _ (10000*N^2),← mul_assoc y]
    exact mul_le_mul_of_nonneg_left i (by positivity)
  have j := pow_le_pow_left₀ (by positivity) h 2
  calc
    _ = (y*(T*(N*z))^k*N)^2*z^2 := by
      rw [pow_add,Nat.mul_comm 2 k,pow_mul,pow_mul]
      ring
    _ ≤ _ := by linarith only [mul_le_mul_of_nonneg_right j (sq_nonneg z)]

end
end A366724.Lyric
#print axioms A366724.Lyric.step₁
#print axioms A366724.Lyric.step₂
#print axioms A366724.Lyric.step₃
end

/- LyricSeparate -/
section
namespace A366724.Lyric
open Finset 
noncomputable section

variable {z y N T a : ℝ} {k : ℕ}

theorem coarse (b : 1≤N) (c : 0<z) (p : 10^24≤T) (t : scaleAt T N z≤1) :
    T*(N*z) ≤ 1 ∧ 8*N*z ≤ 1 ∧ (58*T+3)*z^2 < 1 := by
  have y : 1≤T := by linarith only [p]
  have u : 1≤N^2 := one_le_pow₀ b
  have g : 1≤N^3 := one_le_pow₀ b
  unfold scaleAt at t
  have l : 10000*T*z ≤ 1 := by
    linarith only [t,mul_le_mul_of_nonneg_right g (show 0≤T*z by positivity)]
  have a : 10000*T*N*z ≤ 1 := by
    linarith only [t,mul_le_mul_of_nonneg_right u (show 0≤T*N*z by positivity)]
  have m : z≤1 := by linarith only [l,c,mul_le_mul_of_nonneg_right y c.le]
  refine ⟨by linarith only [a],?_,?_⟩
  · linarith only [a,mul_le_mul_of_nonneg_right y (show 0≤N*z by positivity)]
  linarith only [mul_le_mul_of_nonneg_right l c.le,mul_le_mul_of_nonneg_right y (sq_nonneg z),m]

theorem between {m : ℤ} (c : 0<z) (k : 1≤a) (j : a≤T) (f : (58*T+3)*z^2 < 1)
    (h : |(m:ℝ)-58*a*z^2|≤3*z^2) : False := by
  rw [abs_le] at h
  have l : 0<(m:ℝ) := by
    linarith only [h.1,mul_le_mul_of_nonneg_right k (sq_nonneg z),show 0<z^2 by positivity]
  have u : (m:ℝ)<1 := by linarith only [h.2,mul_le_mul_of_nonneg_right j (sq_nonneg z),f]
  have : 0<m := by exact_mod_cast l
  have : m<1 := by exact_mod_cast u
  omega

theorem separate {H n : ℕ} {s : Stencil} {F : ℕ → ℝ} {X : ℕ → ℤ}
    (h : Fits k n H s) (t : matchAt N y z n F X) (b : 1≤N) (c : 0<z) (r : 1≤y)
    (e : 1 ≤ y*(10^10*N*z)^5) :
    1 < y*(scaleAt H N z)^k := by
  obtain ⟨B,p,a⟩ := h
  have g := a
  obtain ⟨_,w,m,o,_,_,i,k₀,_⟩ := a
  have v : (10:ℝ)^24≤H := by exact_mod_cast i
  have l : 1≤(dist s:ℝ) := by exact_mod_cast w
  have u : (dist s:ℝ)≤H := by exact_mod_cast m
  have T₀ : (0:ℝ)<H := by linarith only [v]
  by_contra! j
  have d : scaleAt H N z≤1 := by
    by_contra! y₀
    have := one_lt_pow₀ y₀ (show k≠0 by omega)
    linarith only [this, j, le_mul_of_one_le_left (by linarith : 0≤(scaleAt H N z)^k) r]
  obtain ⟨q,q',f⟩ := coarse b c v d
  have A := approximation g t b c.le q q' r
  have k := step₃ b c v r k₀ j
  have a₀ : 0 ≤ error N y z := by unfold error;positivity
  have a₁ := mul_le_mul_of_nonneg_right (show (total s:ℝ)≤H by exact_mod_cast o) a₀
  apply between (m:=integer X s) c l u f
  exact A.trans (by linarith only [k,a₁,step₂ b c v r d e])

end
end A366724.Lyric
#print axioms A366724.Lyric.coarse
#print axioms A366724.Lyric.between
#print axioms A366724.Lyric.separate
end
