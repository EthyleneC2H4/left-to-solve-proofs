import YarrowFree
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum.Prime

/- NettleIntegral -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

def B (d : ℤ) := 1536*d-841
def C (d : ℤ) := -2*d^3+145*d-1728
def Z (d y : ℤ) := y^2+87*y+d*C d
def E {R : Type} [CommRing R] (d k : R) :=
  d*(2*d^2*k^2-(1536*d-841)^2)-145*d*k^2-87*(1536*d-841)*k+(1728+k)*k^2

theorem translate (d y : ℤ) : rhs d (y+29) = y*Z d y-d^2*B d := by
  unfold rhs a b Z C B; ring

theorem monic (p : 0<d) (f : z^2=d*z*u+d^2*v) : d ∣ z := by
  obtain ⟨i,j,h,a,b⟩ := Int.exists_gcd_one (Int.gcd_pos_of_ne_zero_left z p.ne')
  let g : ℤ := Int.gcd d z
  have gp : 0<g := by unfold g; exact_mod_cast Int.gcd_pos_of_ne_zero_left z p.ne'
  change d=i*g at a
  change z=j*g at b
  rw [a,b] at f
  have w : j^2=i*(j*u+i*v) := by
    apply mul_left_cancel₀ (pow_ne_zero 2 gp.ne')
    linear_combination f
  have c : IsCoprime i j := Int.isCoprime_iff_gcd_eq_one.mpr h
  have q : i ∣ 1 := c.pow_right.dvd_of_dvd_mul_left (show i ∣ j^2*1 by rw [mul_one];exact ⟨_,w⟩)
  rw [a,b]
  exact mul_dvd_mul (q.trans (one_dvd j)) (dvd_refl _)

theorem factor (p : 0<d) (h : y*Z d y=d^2*B d) : d ∣ Z d y := by
  apply monic (u:=C d) (v:=B d*(y+87)) p
  unfold Z at *
  linear_combination (y+87)*h

theorem reduce (p : 0<d) (h : y*Z d y=d^2*B d) (f : Z d y=d*k) :
    y*k=d*B d ∧ E d k=0 := by
  have w : y*k=d*B d := by
    apply mul_left_cancel₀ p.ne'
    linear_combination h-y*f
  refine ⟨w,?_⟩
  apply mul_left_cancel₀ p.ne'
  unfold E
  unfold Z C at f
  unfold B at w
  linear_combination -k^2*f+(y*k+d*(1536*d-841)+87*k)*w

end
end A366724.Nettle
#print axioms A366724.Nettle.translate
#print axioms A366724.Nettle.monic
#print axioms A366724.Nettle.factor
#print axioms A366724.Nettle.reduce
end

/- NettleDistance -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem distant (p : 480<d) (h : y*Z d y=d^2*B d) : d^2 < |y| := by
  have dp : 0<d := by omega
  have l : 480^2 ≤ d^2 := pow_le_pow_left₀ (by norm_num) p.le 2
  have g := mul_le_mul_of_nonneg_right l (sq_nonneg d)
  have u : 480*d^3 ≤ d^4 := by
    linarith only [mul_le_mul_of_nonneg_right p.le (by positivity : 0≤d^3)]
  have a : 0<B d := by unfold B;omega
  by_contra! m
  obtain ⟨i,j⟩ := abs_le.mp m
  have b : Z d y ≤ 232*d^2-d^4 := by
    unfold Z C
    linarith only [sq_le_sq' i j,j,dp]
  have n : Z d y<0 := by linarith only [b,l,g]
  have k : y<0 := by
    by_contra! w
    linarith only [mul_nonpos_of_nonneg_of_nonpos w n.le,h,show 0<d^2*B d by positivity]
  have c : -3 ≤ y := by
    by_contra! z
    have t := mul_le_mul_of_nonpos_right (show y≤ -4 by omega) n.le
    unfold B at h
    linarith only [b,h,u,l,g,t]
  have e : Z d y ≤ 9-2*d^4+145*d^2 := by
    unfold Z C
    linarith only [sq_le_sq' c (by omega : y≤3),k,dp]
  have z : y= -1 := by
    by_contra r
    have t := mul_le_mul_of_nonpos_right (show y≤ -2 by omega) n.le
    unfold B at h
    linarith only [e,h,u,l,g,t]
  subst y
  have w : d ∣ 86 := by
    refine ⟨C d+d*B d,?_⟩
    unfold Z at h
    linear_combination h
  have := Int.le_of_dvd (by decide) w
  omega

theorem rough (p : 480<d) (h : y*Z d y=d^2*B d) (f : Z d y=d*k) :
    -1536 ≤ k ∧ k ≤ 1536 := by
  have dp : 0<d := by omega
  have m := (reduce dp h f).1
  have b := congrArg abs m
  have t : 0<B d := by unfold B;omega
  rw [abs_mul,abs_of_pos (mul_pos dp t)] at b
  have v := mul_le_mul_of_nonneg_right (distant p h).le (abs_nonneg k)
  apply abs_le.mp
  apply le_of_mul_le_mul_left _ (show 0<d^2 by positivity)
  unfold B at b
  linarith only [v,b,dp]

end
end A366724.Nettle
#print axioms A366724.Nettle.distant
#print axioms A366724.Nettle.rough
end

/- NettlePinch -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem squeeze (p : 480<d) (i : -1536≤k) (j : k≤1536) (h : E d k=0) :
    -94*1536^2 ≤ 2*d^2*k^2-B d^2 ∧ 2*d^2*k^2-B d^2 ≤ 232*1536^2 := by
  have q : 0<d := by omega
  have a : 0<B d := by unfold B;omega
  have b : B d ≤ 1536*d := by unfold B;omega
  have z := sq_le_sq' i j
  change d*(2*d^2*k^2-B d^2)-145*d*k^2-87*B d*k+(1728+k)*k^2=0 at h
  constructor
  · apply le_of_mul_le_mul_left _ q
    have t : 1728+k≤7*d := by omega
    linarith only [h,mul_le_mul_of_nonneg_right t (sq_nonneg k),
      mul_le_mul_of_nonneg_left i a.le,b,mul_le_mul_of_nonneg_left z q.le,
      show 0≤d*k^2 by positivity]
  apply le_of_mul_le_mul_left _ q
  linarith only [h,mul_le_mul_of_nonneg_left z q.le,mul_le_mul_of_nonneg_left j a.le,
    b,mul_nonneg (show 0≤1728+k by omega) (sq_nonneg k)]

theorem pinch (p : 480<d) (i : -1536≤k) (j : k≤1536) (h : E d k=0) :
    k=1085 ∨ k= -1085 ∨ k=1086 ∨ k= -1086 := by
  have q : 0<d := by omega
  have a := pow_le_pow_left₀ (by decide) p.le 2
  obtain ⟨m,n⟩ := squeeze p i j h
  unfold B at m n
  have l : 1084 < |k| := by
    by_contra! x
    have w := mul_le_mul_of_nonneg_left ((sq_le_sq' (abs_le.mp x).1 (abs_le.mp x).2))
      (sq_nonneg d)
    linarith only [m,w,p,mul_le_mul_of_nonneg_left p.le q.le]
  have b : |k| < 1087 := by
    by_contra! x
    have w := pow_le_pow_left₀ (by norm_num) x 2
    rw [sq_abs] at w
    linarith only [n,mul_le_mul_of_nonneg_left w (sq_nonneg d),a,p]
  rcases le_or_gt 0 k with v|v
  · rw [abs_of_nonneg v] at l b;omega
  rw [abs_of_neg v] at l b;omega

end
end A366724.Nettle
#print axioms A366724.Nettle.squeeze
#print axioms A366724.Nettle.pinch
end

/- NettleRoot -/
section
namespace A366724.Nettle
open Finset Hinge
noncomputable section

variable {d k y z u v r s t : ℤ}

theorem last : ∀ x : ZMod 21, E x 1085≠0 ∧ E x (-1085)≠0 ∧ E x 1086≠0 ∧ E x (-1086)≠0 :=
  by decide +kernel

theorem impossible (p : 480<d) (h : y*Z d y=d^2*B d) : False := by
  have dp : 0<d := by omega
  obtain ⟨k,f⟩ := factor dp h
  obtain ⟨i,j⟩ := rough p h f
  have e := (reduce dp h f).2
  have t := congrArg (fun u : ℤ ↦ (u:ZMod 21)) e
  have l : E (d:ZMod 21) (k:ZMod 21)=0 := by
    unfold E
    change ((E d k:ℤ):ZMod 21)=((0:ℤ):ZMod 21) at t
    unfold E at t
    push_cast at t
    exact t
  obtain ⟨a,b,c,w⟩ := last (d:ZMod 21)
  rcases pinch p i j e with rfl|rfl|rfl|rfl
  · apply a;simpa only [Int.cast_ofNat] using l
  · apply b;simpa only [Int.cast_neg,Int.cast_ofNat] using l
  · apply c;simpa only [Int.cast_ofNat] using l
  apply w;simpa only [Int.cast_neg,Int.cast_ofNat] using l

theorem integral (p : 480<d) (x : ℤ) : rhs d x ≠ 0 := by
  intro e
  apply impossible (y:=x-29) p
  rw [← sub_eq_zero,← translate,sub_add_cancel]
  exact e

theorem rational (p : 480<d) (x : ℚ) : rhs (d:ℚ) x ≠ 0 := by
  intro e
  let u := x.num
  let v : ℤ := x.den
  have vp : 0<v := by unfold v;exact_mod_cast x.den_pos
  have h := Yarrow.homogeneous d (u:=u) vp
  rw [show (u:ℚ)/v=x from x.num_div_den,e,zero_mul] at h
  have t : Yarrow.F d u v=0 := by exact_mod_cast h.symm
  have c : IsCoprime u v := Yarrow.prim x
  have w : v ∣ u^3 := by
    refine ⟨-a d*u*v-b d*v^2,?_⟩
    unfold Yarrow.F at t;linear_combination t
  have i : v∣1 := c.symm.pow_right.dvd_of_dvd_mul_left (show v ∣ u^3*1 by simpa using w)
  have j : v=1 := by have := Int.le_of_dvd (by decide) i;omega
  apply integral p u
  unfold Yarrow.F at t; rw [j] at t
  simpa only [one_pow,mul_one,rhs] using t

end
end A366724.Nettle
#print axioms A366724.Nettle.last
#print axioms A366724.Nettle.impossible
#print axioms A366724.Nettle.integral
#print axioms A366724.Nettle.rational
end
