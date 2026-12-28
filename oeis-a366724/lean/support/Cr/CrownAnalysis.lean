import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.NormNum

/- CrownShape -/
section
namespace A366724.Crown
open Finset 
noncomputable section

open MeasureTheory Set
variable {x y s h t c : ℝ} {i j m n k : ℕ}

def arc (x : ℝ) := x*(1-x)
def weight (x : ℝ) := (arc x)^4*(1-2*x)^2
def middle (x : ℝ) := (arc x)^5

theorem arc_nn (l : 0 ≤ x) (u : x ≤ 1) : 0 ≤ arc x :=
  mul_nonneg l (sub_nonneg.mpr u)

theorem nn (x : ℝ) : 0 ≤ weight x := by unfold weight;positivity

theorem maximum (l : 0 ≤ x) (u : x ≤ 1) : 3125*weight x ≤ 1 := by
  have a := arc_nn l u
  have b : 1-3125*weight x=(5*arc x-1)^2*(500*(arc x)^3+75*(arc x)^2+10*arc x+1) := by
    unfold weight arc;ring
  exact sub_nonneg.mp (b.symm ▸ (by positivity : 0 ≤ (5*arc x-1)^2*
    (500*(arc x)^3+75*(arc x)^2+10*arc x+1)))

theorem short (l : 0 ≤ x) (z : x ≤ 5/8) : middle (x^2) ≤ 5*weight (x^2) := by
  have s : x^2 ≤ 25/64 := by nlinarith
  have q : arc (x^2) ≤ 5*(1-2*x^2)^2 := by
    unfold arc
    nlinarith only [mul_nonneg (sub_nonneg.mpr s) (show 0 ≤ 39/64-x^2 by linarith)]
  unfold middle weight
  rw [pow_succ]
  linarith only [mul_le_mul_of_nonneg_left q (show 0 ≤ arc (x^2)^4 by positivity)]

theorem long (l : 5/8 ≤ x) (u : x ≤ 1) : middle (x^2) ≤ 5*weight x := by
  have x0 : 0 ≤ x := by linarith
  have a : x^3 ≤ 2*x-1 := by
    have q : 0 ≤ x^2+x-1 := by nlinarith
    nlinarith only [mul_nonneg (sub_nonneg.mpr u) q]
  have b : (1-x)*(1+x)^5 ≤ 5 := by
    have v : 3125-729*((1-x)*(1+x)^5)=(3*x-2)^2*
        (81*x^4+432*x^3+945*x^2+1068*x+599) := by ring
    have q : 0 ≤ (3*x-2)^2*(81*x^4+432*x^3+945*x^2+1068*x+599) := by positivity
    linarith only [v,q]
  have q := mul_le_mul (pow_le_pow_left₀ (by positivity) a 2) b
    (mul_nonneg (sub_nonneg.mpr u) (by positivity)) (by positivity)
  have v := mul_le_mul_of_nonneg_left q (show 0 ≤ (arc x)^4 by positivity)
  unfold middle weight arc at *
  linarith only [v]

theorem paired (n : ℕ) (l : 0 ≤ x) (u : x ≤ 1) :
    middle (x^2)^n ≤ 5^n*(weight x^n+weight (x^2)^n) := by
  have p := show 0 ≤ middle (x^2) by
    unfold middle
    exact pow_nonneg (arc_nn (by positivity) (by nlinarith)) _
  rcases le_total x (5/8) with a|a
  · have q := pow_le_pow_left₀ p (short l a) n
    rw [mul_pow] at q
    exact q.trans (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (pow_nonneg (nn _) _)) (by positivity))
  have q := pow_le_pow_left₀ p (long a u) n
  rw [mul_pow] at q
  exact q.trans (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (pow_nonneg (nn _) _)) (by positivity))

end
end A366724.Crown
#print axioms A366724.Crown.arc_nn
#print axioms A366724.Crown.nn
#print axioms A366724.Crown.maximum
#print axioms A366724.Crown.short
#print axioms A366724.Crown.long
#print axioms A366724.Crown.paired
end

/- CrownAct -/
section
namespace A366724.Crown
open Finset 
noncomputable section

open MeasureTheory Set
variable {x y s h t c : ℝ} {i j m n k : ℕ}
variable {f g : ℕ → ℝ}

inductive Word
  | start
  | go (w : Word)
  | gap (a : ℕ) (w : Word)

namespace Word
def atX (x : ℝ) : Word → ℝ
  | start => 1
  | go w => x*atX x w
  | gap a w => (1-a*x)*atX x w

def applyAt (f : ℕ → ℝ) : Word → ℕ → ℝ
  | start,i => f i
  | go w,i => applyAt f w (i+1)
  | gap a w,i => applyAt f w i - a*applyAt f w (i+1)

def width : Word → ℕ
  | start => 0
  | go w => w.width+1
  | gap _ w => w.width+1

def cost : Word → ℕ
  | start => 1
  | go w => w.cost
  | gap a w => (1+a)*w.cost

theorem integer (w : Word) (v : ∀ i, ∃ z : ℤ, f i=z) (i : ℕ) :
    ∃ z : ℤ, w.applyAt f i=z := by
  induction w generalizing i with
  | start => exact v i
  | go w ih => exact ih _
  | gap a w ih =>
    obtain ⟨x,X⟩ := ih i
    obtain ⟨y,Y⟩ := ih (i+1)
    exact ⟨x-(a:ℤ)*y,by rw [applyAt,X,Y];push_cast;rfl⟩

theorem scale (w : Word) (c : ℝ) (i : ℕ) :
    w.applyAt (fun j ↦ c*f j) i=c*w.applyAt f i := by
  induction w generalizing i with
  | start => rfl
  | go w ih => exact ih _
  | gap a w ih => rw [applyAt,applyAt,ih,ih];ring

theorem bound (w : Word) (l : 0 ≤ s) (y : i+w.width ≤ n)
    (a : ∀ i ≤ n, s*|f i-g i| ≤ c) :
    s*|w.applyAt f i-w.applyAt g i| ≤ w.cost*c := by
  induction w generalizing i with
  | start =>
    rw [applyAt,applyAt,cost,Nat.cast_one,one_mul]
    exact a i y
  | go w ih =>
    rw [width] at y
    exact ih (i:=i+1) (by omega)
  | gap b w ih =>
    rw [width] at y
    have t := ih (i:=i) (by omega)
    have u := ih (i:=i+1) (by omega)
    rw [applyAt,applyAt,cost]
    have z := abs_sub (w.applyAt f i-w.applyAt g i) ((b:ℝ)*(w.applyAt f (i+1)-w.applyAt g (i+1)))
    rw [abs_mul,abs_of_nonneg (by positivity : 0 ≤ (b:ℝ))] at z
    rw [show w.applyAt f i-b*w.applyAt f (i+1)-(w.applyAt g i-b*w.applyAt g (i+1))=
      w.applyAt f i-w.applyAt g i-b*(w.applyAt f (i+1)-w.applyAt g (i+1)) by ring]
    push_cast
    linarith only [mul_le_mul_of_nonneg_left z l,t,mul_le_mul_of_nonneg_left u (Nat.cast_nonneg b)]

end Word

end
end A366724.Crown
#print axioms A366724.Crown.Word.integer
#print axioms A366724.Crown.Word.scale
#print axioms A366724.Crown.Word.bound
end

/- CrownTap -/
section
namespace A366724.Crown
open Finset 
noncomputable section

open MeasureTheory Set
variable {x y s h t c : ℝ} {i j m n k : ℕ}
variable {f g : ℕ → ℝ}

def mix : ℕ → Word
  | 0 => .start
  | n+1 => .go (.go (.go (.go (.gap 1 (.gap 1 (.gap 1 (.gap 1 (.gap 2 (.gap 2 (mix n))))))))))

def move : ℕ → Word → Word
  | 0,w => w
  | n+1,w => .go (move n w)

def rep : ℕ → Word
  | 0 => .start
  | n+1 => .gap 1 (rep n)

def refWord (n : ℕ) := move (5*n) (rep (5*n))

theorem mix_cost (n : ℕ) : (mix n).cost=144^n ∧ (mix n).width=10*n := by
  induction n with
  | zero => exact ⟨rfl,rfl⟩
  | succ n ih =>
    simp only [mix,Word.cost,Word.width,ih.1,ih.2,pow_succ]
    constructor <;> ring

theorem mix_at (n : ℕ) (x : ℝ) : (mix n).atX x=weight x^n := by
  induction n with
  | zero => rw [mix,Word.atX,pow_zero]
  | succ n ih =>
    simp only [mix,Word.atX,ih,Nat.cast_one,Nat.cast_ofNat,pow_succ]
    unfold weight arc
    ring

theorem move_eval (n : ℕ) (w : Word) (x : ℝ) (i : ℕ) :
    (move n w).atX x=x^n*w.atX x ∧ (move n w).applyAt f i=w.applyAt f (i+n) := by
  induction n generalizing i with
  | zero => simp [move]
  | succ n ih =>
    rw [move,Word.atX,Word.applyAt,(ih i).1,(ih (i+1)).2,pow_succ]
    constructor
    · ring
    congr 1;omega

theorem rep_at (n : ℕ) (x : ℝ) : (rep n).atX x=(1-x)^n := by
  induction n with
  | zero => simp [rep,Word.atX]
  | succ n ih => rw [rep,Word.atX,ih,Nat.cast_one,one_mul,pow_succ']

theorem ref_at (n : ℕ) (x : ℝ) : (refWord n).atX x=middle x^n := by
  rw [refWord,(move_eval (f:=fun _ ↦ 0) _ _ _ 0).1,rep_at,← mul_pow,middle,arc,pow_mul]

end
end A366724.Crown
#print axioms A366724.Crown.mix_cost
#print axioms A366724.Crown.mix_at
#print axioms A366724.Crown.move_eval
#print axioms A366724.Crown.rep_at
#print axioms A366724.Crown.ref_at
end

/- CrownMass -/
section
namespace A366724.Crown
open Finset 
noncomputable section

open MeasureTheory Set
variable {x y s h t c : ℝ} {i j m n k : ℕ}
open Filter
variable {w : Word}

def rho (s : ℝ) := (1/s)^(3/4:ℝ)
def sc : ℝ := Real.Gamma (3/4)
def layer (s h : ℝ) (i : ℕ) := s+i*h

def kernel (w : Word) (s h t : ℝ) :=
  (t^(3/4-1:ℝ)*Real.exp (-(s*t)))*w.atX (Real.exp (-(h*t)))

def mass (w : Word) (s h : ℝ) :=
  w.applyAt (fun i ↦ rho (layer s h i)) 0

theorem sc_pos : 0 < sc := Real.Gamma_pos_of_pos (by norm_num)

theorem base_integrable (a : 0 < s) :
    IntegrableOn (kernel .start s h) (Ioi 0) := by
  have k := integrableOn_rpow_mul_exp_neg_mul_rpow (s:=(3/4-1:ℝ)) (p:=(1:ℝ))
    (by norm_num) (by norm_num) a
  change IntegrableOn (fun t ↦ kernel .start s h t) (Ioi 0)
  simpa only [kernel,Word.atX,mul_one,Real.rpow_one,neg_mul] using k

theorem base_value (a : 0 < s) :
    (∫ t : ℝ in Ioi 0, kernel .start s h t)=rho s*sc := by
  simp only [kernel,Word.atX,mul_one,rho,sc]
  exact Real.integral_rpow_mul_exp_neg_mul_Ioi (by norm_num) a

theorem shift (w : Word) (s h t : ℝ) :
    kernel w.go s h t=kernel w (s+h) h t := by
  unfold kernel
  rw [Word.atX,add_mul,neg_add,Real.exp_add]
  ring

theorem subtract (w : Word) (b : ℕ) (s h t : ℝ) :
    kernel (.gap b w) s h t=kernel w s h t-b*kernel w (s+h) h t := by
  unfold kernel
  rw [Word.atX,add_mul,neg_add,Real.exp_add]
  ring

theorem layer_next (s h : ℝ) (i : ℕ) : layer s h i+h=layer s h (i+1) := by
  unfold layer
  push_cast
  ring

end
end A366724.Crown
#print axioms A366724.Crown.sc_pos
#print axioms A366724.Crown.base_integrable
#print axioms A366724.Crown.base_value
#print axioms A366724.Crown.shift
#print axioms A366724.Crown.subtract
#print axioms A366724.Crown.layer_next
end

/- CrownValue -/
section
namespace A366724.Crown
open Finset 
noncomputable section

open MeasureTheory Set
variable {x y s h t c : ℝ} {i j m n k : ℕ}
open Filter
variable {w : Word}

theorem integrate (w : Word) (a : 0 < s) (p : 0 ≤ h) (i : ℕ) :
    IntegrableOn (kernel w (layer s h i) h) (Ioi 0) ∧
    (∫ t : ℝ in Ioi 0, kernel w (layer s h i) h t) =
      w.applyAt (fun j ↦ rho (layer s h j)) i * sc := by
  induction w generalizing i with
  | start =>
    have b : 0 < layer s h i := by unfold layer;positivity
    exact ⟨base_integrable b,base_value b⟩
  | go w ih =>
    have g : kernel w.go (layer s h i) h=kernel w (layer s h (i+1)) h := by
      funext t;rw [shift,layer_next]
    rw [g,Word.applyAt]
    exact ih _
  | gap b w ih =>
    have g : kernel (.gap b w) (layer s h i) h=
        (fun t ↦ kernel w (layer s h i) h t-b*kernel w (layer s h (i+1)) h t) := by
      funext t;rw [subtract,layer_next]
    obtain ⟨m,x⟩ := ih i
    obtain ⟨n,y⟩ := ih (i+1)
    rw [g,Word.applyAt]
    refine ⟨m.sub (n.const_mul b),?_⟩
    rw [integral_sub m (n.const_mul b),integral_const_mul,x,y]
    ring

theorem value (w : Word) (a : 0 < s) (p : 0 ≤ h) :
    IntegrableOn (kernel w s h) (Ioi 0) ∧
    (∫ t : ℝ in Ioi 0, kernel w s h t)=mass w s h*sc := by
  have g := integrate w a p 0
  rw [show layer s h 0=s by simp [layer]] at g
  exact g

theorem two (w : Word) (a₁ : 0 < s) (a₂ : 0 ≤ h) :
    mass w (2*s) (2*h)=rho 2*mass w s h := by
  have a (i : ℕ) : rho (layer (2*s) (2*h) i)=rho 2*rho (layer s h i) := by
    rw [show layer (2*s) (2*h) i=2*layer s h i by unfold layer;ring]
    unfold rho
    rw [show 1/(2*layer s h i)=1/2*(1/layer s h i) by rw [one_div,one_div,one_div,mul_inv]]
    have f : 0 < layer s h i := by unfold layer;positivity
    rw [Real.mul_rpow (by norm_num) (by positivity)]
  unfold mass
  simp_rw [a]
  exact Word.scale _ _ _

end
end A366724.Crown
#print axioms A366724.Crown.integrate
#print axioms A366724.Crown.value
#print axioms A366724.Crown.two
end

/- CrownGuard -/
section
namespace A366724.Crown
open Finset 
noncomputable section

open MeasureTheory Set
variable {x y s h t c : ℝ} {i j m n k : ℕ}
open Filter
variable {w : Word}

theorem pair_at (n : ℕ) (p : 0 ≤ h) (a : 0 ≤ t) (s : ℝ) :
    kernel (refWord n) (2*s) (2*h) t ≤
      5^n*(kernel (mix n) (2*s) h t + kernel (mix n) (2*s) (2*h) t) := by
  have y : Real.exp (-(2*h*t))=Real.exp (-(h*t))^2 := by
    rw [sq,← Real.exp_add];congr 1;ring
  have l := (Real.exp_pos (-(h*t))).le
  have u := Real.exp_le_one_iff.mpr (show -(h*t) ≤ 0 by nlinarith)
  unfold kernel
  rw [y,ref_at,mix_at,mix_at,← mul_add,mul_left_comm]
  exact mul_le_mul_of_nonneg_left (paired n l u) (by positivity)

theorem compare_at (n : ℕ) (a : 0 < s) (_p : 0 ≤ h) (b : 0 ≤ t) :
    kernel (mix n) (2*s) h t ≤ kernel (mix n) s h t := by
  unfold kernel
  rw [mix_at]
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
    (Real.exp_le_exp.mpr (by nlinarith)) (by positivity)) (pow_nonneg (nn _) _)

theorem cap_at (n : ℕ) (s : ℝ) (p : 0 ≤ h) (a : 0 ≤ t) :
    3125^n*kernel (mix n) s h t ≤ kernel .start s h t := by
  have l := (Real.exp_pos (-(h*t))).le
  have u := Real.exp_le_one_iff.mpr (show -(h*t) ≤ 0 by nlinarith)
  have w := pow_le_pow_left₀ (by have := nn (Real.exp (-(h*t)));positivity) (maximum l u) n
  unfold kernel
  rw [mix_at,Word.atX,mul_left_comm,← mul_pow,← one_pow n]
  exact mul_le_mul_of_nonneg_left w (by positivity)

theorem mass_nn (n : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    0 ≤ mass (mix n) s h := by
  apply nonneg_of_mul_nonneg_left _ sc_pos
  rw [← (value (mix n) a p).2]
  refine integral_nonneg_of_ae (Filter.Eventually.mono (ae_restrict_mem measurableSet_Ioi) ?_)
  intro t ht
  have t0 : 0 < t := ht
  unfold kernel
  rw [mix_at]
  exact mul_nonneg (by positivity) (pow_nonneg (nn _) _)

end
end A366724.Crown
#print axioms A366724.Crown.pair_at
#print axioms A366724.Crown.compare_at
#print axioms A366724.Crown.cap_at
#print axioms A366724.Crown.mass_nn
end

/- CrownOrder -/
section
namespace A366724.Crown
open Finset 
noncomputable section

open MeasureTheory Set
variable {x y s h t c : ℝ} {i j m n k : ℕ}
open Filter
variable {w : Word}

theorem mass_cap (n : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    3125^n*mass (mix n) s h ≤ mass .start s h := by
  obtain ⟨m,r⟩ := value (mix n) a p
  obtain ⟨b,u⟩ := value .start a p
  have z := integral_mono_ae (m.const_mul ((3125:ℝ)^n)) b
    ((ae_restrict_mem measurableSet_Ioi).mono fun t v ↦ cap_at n s p (le_of_lt v))
  rw [integral_const_mul,r,u,← mul_assoc] at z
  exact le_of_mul_le_mul_right z sc_pos

theorem mass_step (n : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    mass (mix n) (2*s) h ≤ mass (mix n) s h := by
  obtain ⟨m,r⟩ := value (mix n) a p
  obtain ⟨b,u⟩ := value (mix n) (show 0 < 2*s by positivity) p
  have z := integral_mono_ae b m
    ((ae_restrict_mem measurableSet_Ioi).mono fun t v ↦ compare_at n a p (le_of_lt v))
  rw [r,u] at z
  exact le_of_mul_le_mul_right z sc_pos

theorem mass_pair (n : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    mass (refWord n) (2*s) (2*h) ≤
      5^n*(mass (mix n) (2*s) h + mass (mix n) (2*s) (2*h)) := by
  have a' : 0 < 2*s := by positivity
  have p' : 0 ≤ 2*h := by positivity
  obtain ⟨m,r⟩ := value (refWord n) a' p'
  obtain ⟨b,u⟩ := value (mix n) a' p
  obtain ⟨c,v⟩ := value (mix n) a' p'
  have z := integral_mono_ae m ((b.add c).const_mul ((5:ℝ)^n))
    ((ae_restrict_mem measurableSet_Ioi).mono fun t v ↦ pair_at n p (le_of_lt v) s)
  rw [integral_const_mul] at z
  simp only [Pi.add_apply] at z
  rw [integral_add b c,r,u,v,← add_mul,← mul_assoc] at z
  exact le_of_mul_le_mul_right z sc_pos

theorem mass_lower (n : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    mass (refWord n) s h ≤ 3*5^n*mass (mix n) s h := by
  have j : 1/2 ≤ rho 2 := by
    unfold rho
    simpa using Real.rpow_le_rpow_of_exponent_ge (by norm_num : (0:ℝ) < 1/2)
      (by norm_num : (1:ℝ)/2 ≤ 1) (by norm_num : (3:ℝ)/4 ≤ 1)
  have k := mass_pair n a p
  rw [two _ a p,two (mix n) a p] at k
  apply le_of_mul_le_mul_left _ (by linarith : 0 < rho 2)
  have l := mass_step n a p
  have i := mul_le_mul_of_nonneg_right j (mass_nn n a p)
  linarith only [k,mul_le_mul_of_nonneg_left l (show 0 ≤ (5:ℝ)^n by positivity),
    mul_le_mul_of_nonneg_left i (show 0 ≤ (5:ℝ)^n by positivity)]

end
end A366724.Crown
#print axioms A366724.Crown.mass_cap
#print axioms A366724.Crown.mass_step
#print axioms A366724.Crown.mass_pair
#print axioms A366724.Crown.mass_lower
end

/- CrownDeriv -/
section
namespace A366724.Crown
open Finset 
noncomputable section

open MeasureTheory Set
variable {x y s h t c : ℝ} {i j m n k : ℕ}
open Filter
variable {w : Word}

def quarter (s : ℝ) := s^(1/4:ℝ)
def probe (w : Word) (h s : ℝ) := w.applyAt (fun i ↦ quarter (layer s h i)) 0

theorem derivative (w : Word) (i : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    HasDerivAt (fun y ↦ w.applyAt (fun j ↦ quarter (layer y h j)) i)
      (w.applyAt (fun j ↦ rho (layer s h j)) i / 4) s := by
  induction w generalizing i with
  | start =>
    have u : 0 < layer s h i := by unfold layer;positivity
    have f : HasDerivAt (fun y ↦ layer y h i) 1 s :=
      (hasDerivAt_id' _).add_const _
    have v := (Real.hasDerivAt_rpow_const (p:=(1/4:ℝ)) (Or.inl u.ne')).comp s f
    rw [mul_one,show (1:ℝ)/4-1= -(3/4) by norm_num,Real.rpow_neg u.le] at v
    have t : rho (layer s h i)/4=(1/4)*(layer s h i^(3/4:ℝ))⁻¹ := by
      rw [rho,one_div,Real.inv_rpow u.le];ring
    rw [Word.applyAt,t]
    exact v
  | go w ih => exact ih (i+1)
  | gap b w ih =>
    have v := (ih i).sub ((ih (i+1)).const_mul (b:ℝ))
    simp only [Word.applyAt,sub_div,mul_div_assoc]
    exact v

theorem cmp {u v : ℝ → ℝ} {a b : ℝ → ℝ}
    (du : ∀ y > 0, HasDerivAt u (a y) y) (dv : ∀ y > 0, HasDerivAt v (b y) y)
    (c : ∀ y > 0, a y ≤ b y) (m : 0 < s) (p : 0 ≤ h) :
    u (s+h)-u s ≤ v (s+h)-v s := by
  have z (y : ℝ) (l : 0 < y) := (dv y l).sub (du y l)
  have a' : MonotoneOn (v-u) (Ioi (0:ℝ)) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ioi (0:ℝ))
    · exact fun y hy ↦ (z y hy).continuousAt.continuousWithinAt
    · exact fun y hy ↦ (z y (interior_subset hy)).differentiableAt.differentiableWithinAt
    intro y hy
    have l : 0 < y := interior_subset hy
    rw [(z y l).deriv]
    exact sub_nonneg.mpr (c _ l)
  have t := a' (show s ∈ Ioi (0:ℝ) from m)
    (show s+h ∈ Ioi (0:ℝ) from add_pos_of_pos_of_nonneg m p) (le_add_of_nonneg_right p)
  simp only [Pi.sub_apply] at t
  linarith

end
end A366724.Crown
#print axioms A366724.Crown.derivative
#print axioms A366724.Crown.cmp
end

/- CrownBridge -/
section
namespace A366724.Crown
open Finset 
noncomputable section

open MeasureTheory Set
variable {x y s h t c : ℝ} {i j m n k : ℕ}
open Filter
variable {w : Word}

def jump (s h : ℝ) (i : ℕ) := quarter (layer s h (i+1))-quarter (layer s h i)

theorem jump_apply (w : Word) (s h : ℝ) (i : ℕ) :
    w.applyAt (jump s h) i=w.applyAt (fun j ↦ quarter (layer (s+h) h j)) i-
      w.applyAt (fun j ↦ quarter (layer s h j)) i := by
  induction w generalizing i with
  | start =>
    rw [Word.applyAt,Word.applyAt,Word.applyAt,jump,← layer_next]
    unfold layer
    congr 2
    ring
  | go w ih => exact ih _
  | gap b w ih =>
    rw [Word.applyAt,Word.applyAt,Word.applyAt,ih,ih]
    ring

theorem jump_eq (w : Word) (s h : ℝ) :
    w.applyAt (jump s h) 0=probe w h (s+h)-probe w h s := jump_apply w s h 0

theorem probe_deriv (w : Word) (a : 0 < s) (p : 0 ≤ h) :
    HasDerivAt (probe w h) (mass w s h/4) s :=
  derivative w 0 a p

theorem up (n : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    3125^n*(mix n).applyAt (jump s h) 0 ≤ jump s h 0 := by
  have q := cmp
    (u:=fun y ↦ 3125^n*probe (mix n) h y) (v:=probe .start h)
    (a:=fun y ↦ 3125^n*(mass (mix n) y h/4)) (b:=fun y ↦ mass .start y h/4)
    (fun y t ↦ (probe_deriv (mix n) t p).const_mul _)
    (fun y t ↦ probe_deriv _ t p)
    (fun y t ↦ by rw [← mul_div_assoc];exact div_le_div_of_nonneg_right (mass_cap n t p) (by norm_num))
    a p
  change _ ≤ Word.applyAt (jump s h) .start 0
  rw [jump_eq,jump_eq,mul_sub]
  exact q

theorem down (n : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    (refWord n).applyAt (jump s h) 0 ≤ 3*5^n*(mix n).applyAt (jump s h) 0 := by
  have q := cmp
    (u:=probe (refWord n) h) (v:=fun y ↦ 3*5^n*probe (mix n) h y)
    (a:=fun y ↦ mass (refWord n) y h/4) (b:=fun y ↦ 3*5^n*(mass (mix n) y h/4))
    (fun y t ↦ probe_deriv _ t p)
    (fun y t ↦ (probe_deriv (mix n) t p).const_mul _)
    (fun y t ↦ by rw [← mul_div_assoc];exact div_le_div_of_nonneg_right (mass_lower n t p) (by norm_num))
    a p
  rw [jump_eq,jump_eq,mul_sub]
  exact q

end
end A366724.Crown
#print axioms A366724.Crown.jump_apply
#print axioms A366724.Crown.jump_eq
#print axioms A366724.Crown.probe_deriv
#print axioms A366724.Crown.up
#print axioms A366724.Crown.down
end

/- CrownRound -/
section
namespace A366724.Crown
open Finset 
noncomputable section

open MeasureTheory Set
variable {x y s h t c : ℝ} {i j m n k : ℕ}
open Filter
variable {w : Word}

variable {f : ℕ → ℝ} {K B : ℝ}

theorem reference_cost (n : ℕ) : (refWord n).cost=32^n ∧ (refWord n).width=10*n := by
  have u (m : ℕ) : (rep m).cost=2^m ∧ (rep m).width=m := by
    induction m with
    | zero => exact ⟨rfl,rfl⟩
    | succ m ih => simp [rep,Word.cost,Word.width,ih.1,ih.2,pow_succ']
  have v (m : ℕ) (w : Word) : (move m w).cost=w.cost ∧ (move m w).width=w.width+m := by
    induction m with
    | zero => exact ⟨rfl,rfl⟩
    | succ m ih => simp [move,Word.cost,Word.width,ih.1,ih.2,add_assoc]
  rw [refWord,(v _ _).1,(v _ _).2,(u _).1,(u _).2,pow_mul]
  exact ⟨rfl,by omega⟩

theorem close_aux (a : 0 < K) (b : 0 ≤ B) (c : 48*B*720^n ≤ K)
    (y : w.cost ≤ 144^n) (v : w.width=10*n)
    (q : ∀ i ≤ 10*n, K*|f i-jump s h i| ≤ 4*B) :
    12*5^n*|w.applyAt f 0-w.applyAt (jump s h) 0| ≤ 1 := by
  have l := Word.bound w a.le (i:=0) (n:=10*n) (by omega) q
  have p := l.trans (mul_le_mul_of_nonneg_right (show (w.cost:ℝ) ≤ 144^n by exact_mod_cast y)
    (by positivity))
  apply le_of_mul_le_mul_left _ a
  rw [mul_one]
  calc
    _ = 12*5^n*(K*|w.applyAt f 0-w.applyAt (jump s h) 0|) := by ring
    _ ≤ 12*5^n*(144^n*(4*B)) := mul_le_mul_of_nonneg_left p (by positivity)
    _ = 48*B*720^n := by rw [show (720:ℝ)=5*144 by norm_num,mul_pow];ring
    _ ≤ K := c

theorem estimate (n : ℕ) (a : 0 < s) (p : 0 ≤ h) (l : 0 < K) (b : 0 ≤ B)
    (c : 48*B*720^n ≤ K) (room : 2*jump s h 0 ≤ K)
    (q : ∀ i ≤ 10*n, K*|f i-jump s h i| ≤ 4*B)
    (ints : ∀ i, ∃ z : ℤ, f i=z) (lb : 1 ≤ (refWord n).applyAt f 0) :
    (3125:ℝ)^n ≤ K := by
  have e := close_aux l b c (le_of_eq (mix_cost n).1) (mix_cost n).2 q
  have v := close_aux l b c ((le_of_eq (reference_cost n).1).trans
    (Nat.pow_le_pow_left (by decide : 32 ≤ 144) n)) (reference_cost n).2 q
  have y : 1 ≤ (5:ℝ)^n := one_le_pow₀ (by norm_num)
  have d : 1/2 ≤ (refWord n).applyAt (jump s h) 0 := by
    have t := abs_nonneg ((refWord n).applyAt f 0-(refWord n).applyAt (jump s h) 0)
    linarith only [v,mul_le_mul_of_nonneg_right y t,lb,
      le_abs_self ((refWord n).applyAt f 0-(refWord n).applyAt (jump s h) 0)]
  have r : 0 < (mix n).applyAt f 0 := by
    have z := neg_le_abs ((mix n).applyAt f 0-(mix n).applyAt (jump s h) 0)
    apply pos_of_mul_pos_right _ (le_trans (by norm_num : (0:ℝ) ≤ 1) y)
    linarith only [d,down n a p,e,mul_le_mul_of_nonneg_left z (show 0 ≤ (5:ℝ)^n by positivity)]
  obtain ⟨j,g⟩ := Word.integer (mix n) ints 0
  have m : 1 ≤ (mix n).applyAt f 0 := by rw [g] at r ⊢;exact_mod_cast (show 1 ≤ j by exact_mod_cast r)
  have t : 1/2 ≤ (mix n).applyAt (jump s h) 0 := by
    have i := abs_nonneg ((mix n).applyAt f 0-(mix n).applyAt (jump s h) 0)
    linarith only [e,mul_le_mul_of_nonneg_right y i,m,
      le_abs_self ((mix n).applyAt f 0-(mix n).applyAt (jump s h) 0)]
  linarith only [up n a p,room,mul_le_mul_of_nonneg_left t (show 0 ≤ (3125:ℝ)^n by positivity)]

end
end A366724.Crown
#print axioms A366724.Crown.reference_cost
#print axioms A366724.Crown.close_aux
#print axioms A366724.Crown.estimate
end

/- CrownBudget -/
section
namespace A366724.Crown
open Finset 
noncomputable section

variable {n v x m K : ℕ} {u : ℕ → ℕ}

theorem threshold (l : 18 ≤ n) : 48*n*720^n ≤ 2*1024^n := by
  induction n,l using Nat.le_induction with
  | base => decide +kernel
  | succ n h ih =>
    rw [pow_succ,pow_succ]
    have a : 48*(n+1)*720 ≤ 1024*(48*n) := by omega
    linarith only [Nat.mul_le_mul_right (720^n) a,ih]

theorem width_cost (l : 18 ≤ n) : (64*n)^3 ≤ 4*32^n := by
  induction n,l using Nat.le_induction with
  | base => decide +kernel
  | succ n h ih =>
    have a := Nat.pow_le_pow_left (show 64*(n+1) ≤ 2*(64*n) by omega) 3
    rw [pow_succ (32:ℕ) n]
    linarith only [a,ih,Nat.zero_le (32^n)]

theorem allowance (l : 18 ≤ n) (p : 10*n+1 ≤ v) (q : 2^v ≤ K) :
    48*n*720^n ≤ K ∧ (64*n*2^(5*n))^3 ≤ K^2 := by
  have a : 2*1024^n ≤ K := calc
    _ = 2^(10*n+1) := by rw [pow_succ',pow_mul];rfl
    _ ≤ 2^v := Nat.pow_le_pow_right (by decide) p
    _ ≤ K := q
  refine ⟨(threshold l).trans a,?_⟩
  calc
    (64*n*2^(5*n))^3 = (64*n)^3*(32^3)^n := by
      rw [mul_pow,pow_mul,← pow_mul,mul_comm n 3,pow_mul];rfl
    _ ≤ 4*32^n*(32^3)^n := Nat.mul_le_mul_right _ (width_cost l)
    _ = (2*1024^n)^2 := by
      rw [mul_assoc (4:ℕ),← mul_pow (32:ℕ) (32^3),mul_pow (2:ℕ) (1024^n),
        ← pow_mul (1024:ℕ) n 2,mul_comm n 2,pow_mul (1024:ℕ) 2 n];rfl
    _ ≤ K^2 := Nat.pow_le_pow_left a 2

theorem size_floor (l : 18 ≤ n) (h : 10*n+1 ≤ v) (p : v ≤ 10*n+10) :
    95 ≤ v ∧ v+1 ≤ n^4 := by
  have a : 10*n+11 ≤ n^2 := by nlinarith
  have b : n^2 ≤ n^4 := Nat.pow_le_pow_right (by omega) (by decide)
  omega

end
end A366724.Crown
#print axioms A366724.Crown.threshold
#print axioms A366724.Crown.width_cost
#print axioms A366724.Crown.allowance
#print axioms A366724.Crown.size_floor
end
