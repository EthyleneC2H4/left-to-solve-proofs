import Mathlib.FieldTheory.Finite.Polynomial
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.GCongr
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin

/- IlexParts -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K : Type} [CommRing K] {f g : K[X]} {a b u v : K} {s i j n m k : ℕ}

def Y (n : K) (f : K[X]) := C n*f-X*derivative f

def Equation (a n : K) (f : K[X]) :=
    (X-1)*derivative (Y n f)=C a*(Y n f-derivative f)

def term (a n i : ℕ) := a.choose i * a.choose (n-i)
def gen (K : Type) [CommRing K] (a n : ℕ) : K[X] :=
  ∑ i ∈ range (n+1), C (term a n i:K)*X^i

theorem gen_coeff (a n i : ℕ) :
    (gen K a n).coeff i=if i≤n then (term a n i:K) else 0 := by
  simp [gen,Finset.sum_ite_eq]

theorem y_coeff (f : K[X]) (a : K) (i : ℕ) : (Y a f).coeff i=(a-i)*f.coeff i := by
  rw [Y,coeff_sub,coeff_C_mul]
  cases i with
  | zero => simp
  | succ i => rw [coeff_X_mul,coeff_derivative,Nat.cast_succ];ring

theorem y_mul (f g : K[X]) (a b : K) : Y (a+b) (f*g)=Y a f*g+f*Y b g := by
  unfold Y;rw [map_add,derivative_mul];ring

theorem y_d (f : K[X]) (a : K) : derivative (Y a f)=Y (a-1) (derivative f) := by
  unfold Y
  rw [map_sub,derivative_mul,derivative_mul,derivative_C,derivative_X,map_sub,map_one]
  ring

theorem choose_step (n i : ℕ) :
    (n.choose (i+1):K)*(i+1)=(n.choose i:K)*((n:K)-i) := by
  by_cases e : i ≤ n
  · have h := congrArg (fun z : ℕ ↦ (z:K)) (Nat.choose_succ_right_eq n i)
    simpa only [Nat.cast_mul,Nat.cast_add,Nat.cast_one,Nat.cast_sub e] using h
  rw [Nat.choose_eq_zero_of_lt (by omega : n < i+1),Nat.choose_eq_zero_of_lt (by omega : n < i)]
  simp

end
end A366724.Ilex
#print axioms A366724.Ilex.gen_coeff
#print axioms A366724.Ilex.y_coeff
#print axioms A366724.Ilex.y_mul
#print axioms A366724.Ilex.y_d
#print axioms A366724.Ilex.choose_step
end

/- IlexEquation -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K : Type} [CommRing K] {f g : K[X]} {a b u v : K} {s i j n m k : ℕ}

theorem coeff_xd (f : K[X]) (i : ℕ) :
    (X*derivative f).coeff i=(i:K)*f.coeff i := by
  cases i with
  | zero => simp
  | succ i => rw [coeff_X_mul,coeff_derivative,Nat.cast_succ,mul_comm]

theorem criterion (h : ∀ i : ℕ, (a-i)*(b-i)*f.coeff i=
    (a+1-b+i)*(i+1)*f.coeff (i+1)) : Equation a b f := by
  unfold Equation
  ext n
  rw [sub_mul,one_mul,coeff_sub,coeff_xd,coeff_derivative,coeff_C_mul,coeff_sub,
    y_coeff,y_coeff,coeff_derivative,Nat.cast_succ]
  linear_combination -h n

theorem step_back (n a i : ℕ) (h : i < n) :
    (a.choose (n-i):K)*((n:K)-i)=
    (a.choose (n-(i+1)):K)*((a:K)+1-n+i) := by
  have r := choose_step (K:=K) a (n-(i+1))
  rw [show n-(i+1)+1=n-i by omega,Nat.cast_sub (by omega : i+1 ≤ n),Nat.cast_add,Nat.cast_one] at r
  linear_combination r

theorem satisfies (a n : ℕ) : Equation (a:K) (n:K) (gen K a n) := by
  apply criterion
  intro i
  rw [gen_coeff,gen_coeff]
  rcases lt_trichotomy i n with t|rfl|t
  · rw [if_pos t.le,if_pos (show i+1 ≤ n from t),term,term,Nat.cast_mul,Nat.cast_mul]
    calc
      _ = ((a.choose i:K)*((a:K)-i))*((a.choose (n-i):K)*((n:K)-i)) := by ring
      _ = _ := by rw [← choose_step,step_back _ _ _ t];ring
  · rw [if_neg (by omega : ¬ i+1 ≤ i)];ring
  rw [if_neg (by omega : ¬ i ≤ n),if_neg (by omega : ¬ i+1 ≤ n)];ring

theorem size (a n : ℕ) : (gen K a n).natDegree  ≤  a := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro i h
  simp [gen_coeff,term,Nat.choose_eq_zero_of_lt h]

theorem original (a n : ℕ) : (gen K a n).natDegree  ≤  n := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro i h
  rw [gen_coeff,if_neg (not_le.mpr h)]

theorem initial (a n : ℕ) : X^(n-a) ∣ gen K a n := by
  rw [X_pow_dvd_iff]
  intro i h
  simp [gen_coeff,term,Nat.choose_eq_zero_of_lt (by omega : a < n-i)]

end
end A366724.Ilex
#print axioms A366724.Ilex.coeff_xd
#print axioms A366724.Ilex.criterion
#print axioms A366724.Ilex.step_back
#print axioms A366724.Ilex.satisfies
#print axioms A366724.Ilex.size
#print axioms A366724.Ilex.original
#print axioms A366724.Ilex.initial
end

/- IlexField -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i k q u v b : ℕ} [hp : Fact p.Prime]

theorem cast_ne (t : 0 < i) (h : i < p) : (i : ZMod p) ≠ 0 := by
  rw [Ne,ZMod.natCast_eq_zero_iff]
  exact Nat.not_dvd_of_pos_of_lt t h

theorem fac_ne (h : n < p) : (n.factorial : ZMod p) ≠ 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.factorial_succ,Nat.cast_mul]
    exact mul_ne_zero (cast_ne (by omega) h) (ih (by omega))

theorem choose_ne (h : n < p) (l : i ≤ n) : (n.choose i : ZMod p) ≠ 0 := by
  intro t
  have g := fac_ne h
  rw [← Nat.choose_mul_factorial_mul_factorial l,Nat.cast_mul,Nat.cast_mul,t,zero_mul,zero_mul] at g
  exact g rfl

theorem choose_zero (h : p ≤ n) (k : i < p) (l : n-i < p) :
    (n.choose i : ZMod p)=0 := by
  have e : (n.factorial : ZMod p)=0 := (ZMod.natCast_eq_zero_iff _ _).mpr
    (Nat.dvd_factorial hp.out.pos h)
  rw [← Nat.choose_mul_factorial_mul_factorial (show i ≤ n by omega),
    Nat.cast_mul,Nat.cast_mul] at e
  exact (mul_eq_zero.mp ((mul_eq_zero.mp e).resolve_right (fac_ne l))).resolve_right (fac_ne k)

theorem gen_ne (t : a < p) (s : n ≤ 2*a) : gen (ZMod p) a n ≠ 0 := by
  let j := n-a
  have u : j ≤ n := by unfold j;omega
  have h : (gen (ZMod p) a n).coeff j ≠ 0 := by
    rw [gen_coeff,if_pos u,term,Nat.cast_mul]
    exact mul_ne_zero (choose_ne t (by unfold j;omega)) (choose_ne t (by unfold j;omega))
  intro i
  rw [i,coeff_zero] at h
  exact h rfl

theorem at_one (K : Type) [CommRing K] (a n : ℕ) :
    (gen K a n).eval 1=((2*a).choose n:K) := by
  rw [gen,eval_finsetSum,show 2*a=a+a by omega,Nat.add_choose_eq,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j ↦ a.choose i*a.choose j)]
  simp [term]

theorem cast_small (t : n < p) (s : i < p) (g : (n:ZMod p)=i) : n=i :=
  ((ZMod.natCast_eq_natCast_iff _ _ _).mp g).eq_of_lt_of_lt t s

end
end A366724.Ilex
#print axioms A366724.Ilex.cast_ne
#print axioms A366724.Ilex.fac_ne
#print axioms A366724.Ilex.choose_ne
#print axioms A366724.Ilex.choose_zero
#print axioms A366724.Ilex.gen_ne
#print axioms A366724.Ilex.at_one
#print axioms A366724.Ilex.cast_small
end

/- IlexIndicial -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K : Type} [Field K] {f g : K[X]} {a b u v : K} {r n m i : ℕ}

theorem disc_ne : (X-1:K[X])≠0 := by simpa using (X_sub_C_ne_zero (1:K))

theorem weighted (n : ℕ) (f : K[X]) :
    (X-1)*derivative ((X-1)^n*f)=
    (X-1)^n*(C (n:K)*f+(X-1)*derivative f) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ',mul_assoc,derivative_mul,derivative_sub,derivative_X,derivative_one,
      Nat.cast_succ,map_add,map_one]
    linear_combination (X-1)*ih

theorem weighted_succ (n : ℕ) (f : K[X]) :
    derivative ((X-1)^(n+1)*f)=
      (X-1)^n*(C ((n:K)+1)*f+(X-1)*derivative f) := by
  apply mul_left_cancel₀ disc_ne
  rw [weighted,pow_succ',Nat.cast_succ,mul_assoc]

theorem indicial (v : eval 1 f ≠ 0) (z : (r:K)+1≠0)
    (q : Equation a b ((X-1)^(r+1)*f)) : (r:K)=2*a := by
  let t := C ((r:K)+1)*f+(X-1)*derivative f
  let s := (X-1)*C b*f-X*t
  have y : Y b ((X-1)^(r+1)*f)=(X-1)^r*s := by
    rw [Y,weighted_succ,pow_succ]
    unfold s t
    ring
  unfold Equation at q
  rw [y,weighted,weighted_succ] at q
  have e : C (r:K)*s+(X-1)*derivative s=C a*(s-t) := by
    apply mul_left_cancel₀ (pow_ne_zero r disc_ne)
    unfold t
    linear_combination q
  have i := congrArg (eval (1:K)) e
  simp only [eval_add,eval_mul,eval_sub,eval_one,eval_C,eval_X,sub_self,zero_mul,add_zero] at i
  have tv : eval 1 t=((r:K)+1)*eval 1 f := by simp [t]
  have sv : eval 1 s= -eval 1 t := by simp [s]
  rw [sv] at i
  apply mul_right_cancel₀ (show eval 1 t≠0 by rw [tv];exact mul_ne_zero z v)
  linear_combination -i

theorem multiplicity_bound (u : f≠0) :
    rootMultiplicity 1 f ≤ f.natDegree := by
  have h := natDegree_le_of_dvd (pow_rootMultiplicity_dvd f 1) u
  rwa [natDegree_pow,natDegree_X_sub_C,mul_one] at h

theorem order_eq (q : Equation a b f) (u : f≠0) (v : eval 1 f=0)
    (h : (rootMultiplicity 1 f:K)≠0) :
    (rootMultiplicity 1 f:K)=2*a+1 := by
  obtain ⟨g,l,k⟩ := exists_eq_pow_rootMultiplicity_mul_and_not_dvd f u 1
  have e : eval 1 g≠0 := fun t ↦ k (dvd_iff_isRoot.mpr t)
  have w : 1 ≤ rootMultiplicity 1 f := by
    rw [le_rootMultiplicity_iff u,pow_one]
    exact dvd_iff_isRoot.mpr v
  obtain ⟨r,s⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : rootMultiplicity 1 f≠0)
  rw [s,Nat.cast_succ] at h ⊢
  rw [s,map_one] at l
  rw [l] at q
  rw [indicial e h q]

end
end A366724.Ilex
#print axioms A366724.Ilex.disc_ne
#print axioms A366724.Ilex.weighted
#print axioms A366724.Ilex.weighted_succ
#print axioms A366724.Ilex.indicial
#print axioms A366724.Ilex.multiplicity_bound
#print axioms A366724.Ilex.order_eq
end

/- IlexLoss -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i k q u v b : ℕ} [hp : Fact p.Prime]

theorem big_zero (e : p=4*m+1) (h : 2*m+2 ≤ i) (w : i < p) :
    (X-1)^(2*m+2) ∣ gen (ZMod p) (3*m+1) i := by
  have f := gen_ne (show 3*m+1 < p by omega) (show i ≤ 2*(3*m+1) by omega)
  have y : eval 1 (gen (ZMod p) (3*m+1) i)=0 := by
    rw [at_one]
    exact choose_zero (by omega) w (by omega)
  let g := gen (ZMod p) (3*m+1) i
  let r := rootMultiplicity 1 g
  have j : 1 ≤ r := by
    rw [show r=rootMultiplicity 1 g by rfl,le_rootMultiplicity_iff f,pow_one]
    exact dvd_iff_isRoot.mpr y
  have b : r < p := (multiplicity_bound f).trans_lt ((size _ _).trans_lt (by omega))
  have u : (r:ZMod p)=↑(2*m+2:ℕ) := by
    have t := order_eq (satisfies _ _) f y (cast_ne (by omega : 0 < r) b)
    change (rootMultiplicity 1 g : ZMod p)=_
    rw [t]
    have l : ((4*m+1:ℕ):ZMod p)=0 := by rw [← e];exact CharP.cast_eq_zero _ _
    push_cast at l ⊢
    linear_combination l
  have z := cast_small b (show 2*m+2 < p by omega) u
  rw [← z]
  simpa using pow_rootMultiplicity_dvd g 1

variable {K : Type} [Field K] {f : K[X]} {d c : K}

def transport (d c : K) (f : K[X]) := (X-1)*Y d f= -C c*f

theorem extreme (h : transport d c f) (u : f≠0) :
    d=(f.natDegree:K) := by
  have b := congrArg (fun q : K[X] ↦ q.coeff (f.natDegree+1)) h
  simp only [sub_mul,one_mul,neg_mul,coeff_sub,coeff_X_mul,coeff_neg,coeff_C_mul,
    y_coeff,coeff_eq_zero_of_natDegree_lt (Nat.lt_succ_self _),mul_zero,sub_zero,neg_zero,
    coeff_natDegree] at b
  rw [← sub_mul] at b
  exact sub_eq_zero.mp ((mul_eq_zero.mp b).resolve_right (leadingCoeff_ne_zero.mpr u))

theorem at_root (h : transport d c f) (u : f≠0) : (rootMultiplicity 1 f : K)=c := by
  obtain ⟨w,l,k⟩ := exists_eq_pow_rootMultiplicity_mul_and_not_dvd f u 1
  have v : eval 1 w≠0 := fun t ↦ k (dvd_iff_isRoot.mpr t)
  let r := rootMultiplicity 1 f
  rw [map_one] at l
  change f=(X-1)^r*w at l
  unfold transport Y at h
  rw [l] at h
  have i : (X-1)*C d*w-X*(C (r:K)*w+(X-1)*derivative w)= -C c*w := by
    apply mul_left_cancel₀ (pow_ne_zero r disc_ne)
    linear_combination h+X*weighted r w
  have z := congrArg (eval (1:K)) i
  simp at z
  exact z.resolve_right v

end
end A366724.Ilex
#print axioms A366724.Ilex.big_zero
#print axioms A366724.Ilex.extreme
#print axioms A366724.Ilex.at_root
end

/- IlexGate -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i k q u v b : ℕ} [hp : Fact p.Prime]
variable {f : (ZMod p)[X]}

theorem high_nil (h : p ≤ q) (s : f.natDegree + i < p)
    (t : X^(q+1-p) ∣ f) {c : ZMod p} (v : transport ((q:ZMod p)-i) c f) :
    f=0 := by
  by_contra u
  have a := extreme v u
  have d := natDegree_le_of_dvd t u
  rw [natDegree_X_pow] at d
  apply cast_ne (show 0 < q-(f.natDegree+i) by omega)
    (show q-(f.natDegree+i) < p by omega)
  rw [Nat.cast_sub (by omega : f.natDegree+i ≤ q),Nat.cast_add]
  linear_combination a

theorem low_nil (e : p=4*m+1) (s : f.natDegree < p)
    (t : (X-1)^(2*m+2) ∣ f) {c : ZMod p}
    (v : transport c (((3*m+1:ℕ):ZMod p)+((3*m:ℕ):ZMod p)) f) :
    f=0 := by
  by_contra u
  have a := at_root v u
  have j : 2*m+2 ≤ rootMultiplicity 1 f := by
    rw [le_rootMultiplicity_iff u,map_one]
    exact t
  have k : (rootMultiplicity 1 f:ZMod p)=((2*m:ℕ):ZMod p) := by
    rw [a]
    have l : ((4*m+1:ℕ):ZMod p)=0 := by rw [← e];exact CharP.cast_eq_zero _ _
    push_cast at l ⊢
    linear_combination l
  have := cast_small ((multiplicity_bound u).trans_lt s) (by omega : 2*m < p) k
  omega

theorem gate (e : p=4*m+1) (s : f.natDegree + i < p)
    (t : X^(q+1-p) ∣ f) (l : q < p → (X-1)^(2*m+2) ∣ f)
    (v : transport ((q:ZMod p)-i) (((3*m+1:ℕ):ZMod p)+((3*m:ℕ):ZMod p)) f) :
    f=0 := by
  rcases lt_or_ge q p with y|y
  · exact low_nil e (by omega) (l y) v
  exact high_nil y s t v

end
end A366724.Ilex
#print axioms A366724.Ilex.high_nil
#print axioms A366724.Ilex.low_nil
#print axioms A366724.Ilex.gate
end
