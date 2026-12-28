import FennelCore
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

/- YarrowFrame -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d u v l m n k r s t w : ℤ}

theorem coeff (h : 100 ≤ d) :
    -3*d^4 ≤ a d ∧ a d ≤ -d^4 ∧ 0 ≤ b d ∧ 32*b d ≤ d^6 := by
  obtain ⟨i,hi,rfl⟩ := show ∃ i : ℤ, 0 ≤ i ∧ d=100+i from ⟨d-100,by omega,by omega⟩
  unfold a b
  refine ⟨?_,?_,?_,?_⟩ <;> apply sub_nonneg.mp <;> ring_nf <;> positivity

def F (d u v : ℤ) := u^3+a d*u*v^2+b d*v^3
def L (d u v : ℤ) := 3*u^2+a d*v^2
def N (d u v : ℤ) := (u^2-a d*v^2)^2-8*b d*u*v^3

structure Base (d : ℤ) where
  u : ℤ
  v : ℤ
  w : ℤ
  dp : 100 ≤ d
  vp : 0 < v
  cop : IsCoprime u v
  eqn : F d u v=w^2

def Base.X (P : Base d) := (P.u:ℚ)/P.v
def Base.mass (P : Base d) := P.u+3*d^2*P.v

theorem Base.good (P : Base d) : 0 ≤ F d P.u P.v := by
  rw [P.eqn];exact sq_nonneg _

theorem Base.lower (P : Base d) : d^2*P.v < P.mass := by
  by_contra! i
  have hp : 0<d := by have := P.dp;omega
  have v₁ := P.vp
  have j : 2*d^2*P.v ≤ -P.u := by unfold mass at i;linarith only [i]
  have un : P.u ≤ 0 := by linarith only [j,show 0<d^2*P.v by positivity]
  have z := coeff P.dp
  have f := P.good
  unfold F at f
  linarith only [f,mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) j 2)
    (neg_nonneg.mpr un),mul_le_mul_of_nonneg_right z.1 (show 0 ≤ -P.u*P.v^2 from
      mul_nonneg (neg_nonneg.mpr un) (sq_nonneg _)),
    mul_le_mul_of_nonneg_right j (by positivity : 0≤d^4*P.v^2),
    mul_le_mul_of_nonneg_right z.2.2.2 (by positivity : 0≤P.v^3),
    show 0<d^6*P.v^3 by positivity]

theorem Base.least (P : Base d) : d^2 ≤ P.mass := by
  linarith only [P.lower,mul_le_mul_of_nonneg_left (show 1≤P.v from P.vp) (sq_nonneg d)]

theorem Base.mp (P : Base d) : 0<P.mass := by
  exact (show 0≤d^2*P.v from mul_nonneg (sq_nonneg _) P.vp.le).trans_lt P.lower

theorem Base.mcop (P : Base d) : IsCoprime P.mass P.v := P.cop.add_mul_right_left _

end
end A366724.Yarrow
#print axioms A366724.Yarrow.coeff
#print axioms A366724.Yarrow.Base.lower
#print axioms A366724.Yarrow.Base.least
end

/- YarrowBuffer -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d u v l m n k r s t w : ℤ}

theorem buffer (h : 100 ≤ d) (p : 0 < v) :
    (u^2+d^4*v^2)^2 ≤ 2*N d u v := by
  obtain ⟨_,e,j,t⟩ := coeff h
  have z : 0≤u^2+d^4*v^2 := by positivity
  have k : u^2+d^4*v^2 ≤ u^2-a d*v^2 := by
    linarith only [mul_le_mul_of_nonneg_right e (sq_nonneg v)]
  have g : 16*b d*u*v^3 ≤ (u^2+d^4*v^2)^2 := by
    by_cases w : u ≤ 0
    · exact le_trans (mul_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonneg_of_nonpos (by positivity) w) (by positivity)) (sq_nonneg _)
    have up : 0<u := by omega
    linarith only [mul_le_mul_of_nonneg_right t (by positivity : 0 ≤ u*v^3),
      sq_nonneg (u*d^2*v-d^4*v^2),sq_nonneg (u*d^2*v),sq_nonneg (u^2),sq_nonneg (d^4*v^2)]
  unfold N
  linarith only [g,pow_le_pow_left₀ z k 2]

theorem Base.fourth (P : Base d) : P.mass^4 ≤ 200*N d P.u P.v := by
  have e : P.mass^2 ≤ 10*(P.u^2+d^4*P.v^2) := by
    unfold mass; linarith only [sq_nonneg (3*P.u-d^2*P.v)]
  linarith only [pow_le_pow_left₀ (sq_nonneg _) e 2,buffer (u:=P.u) P.dp P.vp]

theorem Base.Npos (P : Base d) : 0 < N d P.u P.v := by
  have := P.mp
  linarith only [P.fourth,show 0<P.mass^4 by positivity]

theorem Base.cop_N (P : Base d) : IsCoprime (N d P.u P.v) P.v := by
  apply IsCoprime.of_add_mul_right_left
    (z:=2*P.u^2*a d*P.v-a d^2*P.v^3+8*b d*P.u*P.v^2)
  convert P.cop.pow_left (m:=4) using 1
  unfold N;ring

theorem derivative (d u v : ℤ) : L d u v^2=N d u v+4*F d u v*(2*u) := by
  unfold N L F;ring

theorem disc_id (d u v : ℤ) :
    16*d^2*Q d*G d*v^6 =
    -4*(4*L d u v-9*u^2)*L d u v^2-
    (27*F d u v-54*u*L d u v+108*u^3)*(4*F d u v) := by
  unfold L F
  linear_combination 4*v^6*disc d

end
end A366724.Yarrow
#print axioms A366724.Yarrow.buffer
#print axioms A366724.Yarrow.Base.fourth
#print axioms A366724.Yarrow.Base.cop_N
#print axioms A366724.Yarrow.disc_id
end

/- YarrowOverlap -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d u v l m n k r s t w : ℤ}

def Clean (d : ℤ) := ∀ k : ℤ, k^2 ∣ 16*d^2*Q d*G d → 1200*k^2 ≤ d^5

theorem gcd_cover {l a b : ℤ} (e : l ∣ a^2) (s : l ∣ b^2) :
    l ∣ (Int.gcd a b:ℤ)^2 := by
  have u : l ∣ a*b := (Int.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp
    (by rw [mul_pow,pow_two l];exact mul_dvd_mul e s)
  let r := Int.gcdA a b
  let t := Int.gcdB a b
  rw [Int.gcd_eq_gcd_ab,show (a*r+b*t)^2=a^2*r^2+a*b*(2*r*t)+b^2*t^2 by ring]
  exact dvd_add (dvd_add (dvd_mul_of_dvd_left e _) (dvd_mul_of_dvd_left u _)) (dvd_mul_of_dvd_left s _)


def overlap (P : Base d) : ℤ := Int.gcd (2*P.w) (L d P.u P.v)

theorem Base.disjoint (P : Base d) :
    overlap P^2 ∣ 16*d^2*Q d*G d ∧ overlap P^2 ∣ N d P.u P.v := by
  have v : overlap P^2 ∣ 4*F d P.u P.v := by
    rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring]
    exact pow_dvd_pow_of_dvd (Int.gcd_dvd_left _ _) 2
  have u : overlap P^2 ∣ L d P.u P.v^2 := pow_dvd_pow_of_dvd (Int.gcd_dvd_right _ _) 2
  have a : overlap P^2 ∣ N d P.u P.v := by
    rw [derivative] at u
    exact (dvd_add_left (dvd_mul_of_dvd_left v _)).mp u
  have k : overlap P^2 ∣ 16*d^2*Q d*G d*P.v^6 := by
    rw [disc_id]
    exact dvd_sub (dvd_mul_of_dvd_right u _) (dvd_mul_of_dvd_right v _)
  exact ⟨(P.cop_N.of_isCoprime_of_dvd_left a).pow_right.dvd_of_dvd_mul_right k,a⟩

theorem Base.common (P : Base d) (c : Clean d) (h : l ∣ 4*F d P.u P.v*P.v)
    (j : l ∣ N d P.u P.v) : 1200*l ≤ d^5 := by
  have e := (P.cop_N.of_isCoprime_of_dvd_left j).dvd_of_dvd_mul_right h
  have y : l ∣ L d P.u P.v^2 := by rw [derivative];exact dvd_add j (dvd_mul_of_dvd_left e _)
  rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring] at e
  have v : l ∣ overlap P^2 := gcd_cover e y
  have o : 0 < overlap P^2 := (sq_nonneg _).lt_of_ne (by
    intro z
    have k := P.disjoint.2
    rw [← z,zero_dvd_iff] at k
    exact P.Npos.ne' k)
  linarith only [Int.le_of_dvd o v,c _ P.disjoint.1]

theorem Base.strict (P : Base d) (c : Clean d) : 0<F d P.u P.v := by
  by_contra! t
  have z : F d P.u P.v=0 := le_antisymm t P.good
  have v := P.common (l:=N d P.u P.v) c (by rw [z];simp) (dvd_refl _)
  have k : 0<d := by have := P.dp;omega
  have i : d^5 ≤ d^8 := pow_le_pow_right₀ (show 1≤d by omega) (by decide)
  linarith only [P.Npos,P.fourth,v,i,pow_le_pow_left₀ (sq_nonneg _) P.least 4]

end
end A366724.Yarrow
#print axioms A366724.Yarrow.Base.disjoint
#print axioms A366724.Yarrow.Base.common
#print axioms A366724.Yarrow.Base.strict
end

/- YarrowModel -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d u v l m n k r s t w : ℤ}

theorem homogeneous (d : ℤ) (h : 0 < v) :
    rhs (d:ℚ) ((u:ℚ)/v)*(v:ℚ)^3=(F d u v:ℤ) := by
  have vn : (v:ℚ) ≠ 0 := by exact_mod_cast h.ne'
  unfold rhs F a b
  push_cast
  field_simp

theorem prim (x : ℚ) : IsCoprime x.num (x.den:ℤ) := by
  rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast]
  exact x.reduced

theorem den_square {u v r s : ℤ} (vp : 0 < v) (c : IsCoprime u v)
    (t : IsCoprime r s) (eq : s^2*F d u v = v^3*r^2) :
    F d u v=r^2 ∧ ∃ z : ℤ, v=z^2 := by
  have aa : IsCoprime v (F d u v) := by
    apply IsCoprime.of_add_mul_right_right (z:=-a d*u*v-b d*v^2)
    rw [show F d u v + (-a d*u*v-b d*v^2)*v=u^3 by unfold F;ring]
    exact c.symm.pow_right
  have u1 : v^3 ∣ s^2 := aa.pow_left.dvd_of_dvd_mul_right ⟨_,eq⟩
  have u2 : s^2 ∣ v^3 := t.symm.pow_left.pow_right.dvd_of_dvd_mul_right ⟨_,eq.symm⟩
  have r1 := Int.dvd_antisymm (by positivity) (sq_nonneg _) u1 u2
  rw [← r1] at eq
  have z : v ∣ s := (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
    ((pow_dvd_pow _ (by decide : 2 ≤ 3)).trans u1)
  obtain ⟨k,rfl⟩ := z
  refine ⟨mul_left_cancel₀ (pow_ne_zero _ vp.ne') eq,k,?_⟩
  apply mul_left_cancel₀ (pow_ne_zero 2 vp.ne')
  linear_combination r1

theorem model {x y : ℚ} (hp : 100 ≤ d) (t : y^2=rhs (d:ℚ) x) : ∃ P : Base d, P.X=x ∧ P.u=x.num ∧ P.v=x.den := by
  let u := x.num
  let v : ℤ := x.den
  have h : 0 < v := by unfold v;exact_mod_cast x.den_pos
  have e : (u:ℚ)/v=x := x.num_div_den
  let r := y.num
  let s : ℤ := y.den
  have b : (r:ℚ)/(s:ℚ)=y := y.num_div_den
  have q : s^2*F d u v=v^3*r^2 := by
    have i := homogeneous d (u:=u) h
    rw [e,← t,← b] at i
    have sn : (s:ℚ) ≠ 0 := by unfold s;exact_mod_cast y.den_nz
    have j : (s:ℚ)^2*(F d u v:ℤ)=(v:ℚ)^3*(r:ℚ)^2 := by rw [← i];field_simp
    exact_mod_cast j
  obtain ⟨f,_⟩ := den_square h (prim x) (prim y) q
  change F d u v=r^2 at f
  exact ⟨⟨u,v,r,hp,h,prim x,f⟩,e,rfl,rfl⟩

theorem nonzero {x y : ℚ} (hp : 100 ≤ d) (c : Clean d) (t : y^2=rhs (d:ℚ) x) : y≠0 := by
  obtain ⟨P,rfl,_,_⟩ := model hp t
  have g := homogeneous d (u:=P.u) P.vp
  unfold Base.X at t
  intro r
  rw [← t,r,zero_pow (by decide),zero_mul] at g
  exact (P.strict c).ne (by exact_mod_cast g)

end
end A366724.Yarrow
#print axioms A366724.Yarrow.model
#print axioms A366724.Yarrow.nonzero
end

/- YarrowProduct -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d u v l m n k r s t w : ℤ}

theorem integral {a b c d E H S : ℤ} (f : IsCoprime a b) (g : IsCoprime c d)
    (bp : 0 < b) (dp : 0 < d)
    (x : E*a*c=b*d*H) (y : E*(a*d+b*c)=S*b*d) : a*c ∣ H := by
  have t : E*a^2=b*(S*a-H*b) := by
    apply mul_left_cancel₀ dp.ne'
    linear_combination a*y-b*x
  have p : b ∣ E := f.symm.pow_right.dvd_of_dvd_mul_right ⟨_,t⟩
  obtain ⟨k,rfl⟩ := p
  have u : k*a*c=d*H := by
    apply mul_left_cancel₀ bp.ne'
    linear_combination x
  have v : k*(a*d+b*c)=S*d := by
    apply mul_left_cancel₀ bp.ne'
    linear_combination y
  have r : d ∣ k*a := g.symm.dvd_of_dvd_mul_right ⟨_,u⟩
  have s : d ∣ k*b := g.symm.dvd_of_dvd_mul_right ⟨S-k*a,by linear_combination v⟩
  have e : d ∣ k := by
    obtain ⟨l,m,w⟩ := f
    rw [← mul_one k,← w,mul_add,mul_left_comm k l,mul_left_comm k m]
    exact dvd_add (dvd_mul_of_dvd_right r _) (dvd_mul_of_dvd_right s _)
  obtain ⟨l,rfl⟩ := e
  refine ⟨l,?_⟩
  apply mul_left_cancel₀ dp.ne'
  linear_combination -u


def top (P R : Base d) :=
  (P.u*R.u-a d*P.v*R.v)^2-4*b d*P.v*R.v*(P.u*R.v+R.u*P.v)

def mid (P R : Base d) :=
  2*((P.u*R.v+R.u*P.v)*(P.u*R.u+a d*P.v*R.v)+2*b d*P.v^2*R.v^2)

def bot (P R : Base d) := (P.u*R.v-R.u*P.v)^2
def amount (P R : Base d) := top P R+3*d^2*mid P R+(3*d^2)^2*bot P R

def shell (d m w v : ℤ) :=
  (m-(a d+27*d^4)*v)^2+4*(27*d^6+3*d^2*a d-b d)*v*(w-9*d^2*v)

theorem translate (P R : Base d) :
    amount P R=shell d (P.mass*R.mass) (P.mass*R.v+R.mass*P.v) (P.v*R.v) := by
  unfold amount top mid bot shell Base.mass
  ring

theorem cost (h : 100≤d) (p : 0<v) (u : d^4*v ≤ m) (s : d^2*w ≤ 2*m) :
    shell d m w v ≤ (30*m)^2 := by
  obtain ⟨l,e,j,t⟩ := coeff h
  have q : (m-(a d+27*d^4)*v)^2 ≤ (26*m)^2 := by
    have i := mul_le_mul_of_nonneg_right l p.le
    have k := mul_le_mul_of_nonneg_right e p.le
    apply sq_le_sq' <;> linarith only [u,i,k,show 0≤d^4*v by positivity]
  have w₀ : 0≤27*d^6+3*d^2*a d-b d := by
    linarith only [t,mul_le_mul_of_nonneg_left l (sq_nonneg d),show 0≤d^6 by positivity]
  have w₁ : 27*d^6+3*d^2*a d-b d ≤ 24*d^6 := by
    linarith only [j,mul_le_mul_of_nonneg_left e (sq_nonneg d)]
  have z : 0≤m := le_trans (by positivity) u
  have k : (27*d^6+3*d^2*a d-b d)*v*(w-9*d^2*v) ≤ 48*m^2 := by
    by_cases i : 0 ≤ w-9*d^2*v
    · have r := mul_le_mul_of_nonneg_right w₁ (mul_nonneg p.le i)
      linarith only [r,mul_le_mul_of_nonneg_left s (by positivity : 0≤d^4*v),
        mul_le_mul_of_nonneg_right u z,show 0≤d^8*v^2 by positivity]
    exact le_trans (mul_nonpos_of_nonneg_of_nonpos (mul_nonneg w₀ p.le) (not_le.mp i).le)
      (by positivity)
  unfold shell
  linarith only [q,k,sq_nonneg m]

theorem small (P Q : Base d) : amount P Q ≤ (30*P.mass*Q.mass)^2 := by
  rw [translate,mul_assoc]
  apply cost P.dp (mul_pos P.vp Q.vp)
  · have v := P.vp
    linarith only [mul_le_mul P.lower.le Q.lower.le (by have := Q.vp;positivity) P.mp.le]
  linarith only [mul_le_mul_of_nonneg_left P.lower.le Q.mp.le,
    mul_le_mul_of_nonneg_left Q.lower.le P.mp.le]

theorem choose {P Q U V : Base d} (h : 0 < bot P Q)
    (f : bot P Q*U.u*V.u=U.v*V.v*top P Q)
    (g : bot P Q*(U.u*V.v+U.v*V.u)=mid P Q*U.v*V.v) :
    U.mass*V.mass ≤ (30*P.mass*Q.mass)^2 := by
  have a : bot P Q*U.mass*V.mass=U.v*V.v*amount P Q := by
    unfold Base.mass amount
    unfold Base.u at f g
    linear_combination f+3*d^2*g
  have b : bot P Q*(U.mass*V.v+U.v*V.mass)=(mid P Q+6*d^2*bot P Q)*U.v*V.v := by
    unfold Base.mass
    unfold Base.u at g
    linear_combination g
  have m : 0<amount P Q := pos_of_mul_pos_right
    (a ▸ mul_pos (mul_pos h U.mp) V.mp) (mul_pos U.vp V.vp).le
  exact (Int.le_of_dvd m (integral U.mcop V.mcop U.vp V.vp a b)).trans (small P Q)

end
end A366724.Yarrow
#print axioms A366724.Yarrow.cost
#print axioms A366724.Yarrow.small
#print axioms A366724.Yarrow.choose
end

/- YarrowPair -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d u v l m n k r s t w : ℤ}

def step (x y z t : ℚ) := ((y-t)/(x-z))^2-x-z
def pair (d : ℤ) (x z : ℚ) := (x*z-a (d:ℚ))^2-4*b (d:ℚ)*(x+z)
def trace (d : ℤ) (x z : ℚ) := (x+z)*(x*z+a (d:ℚ))+2*b (d:ℚ)
variable {x y z t : ℚ}

theorem expand (p : y^2=rhs (d:ℚ) x) (q : t^2=rhs (d:ℚ) z) (h : x ≠ z) :
    (x-z)^2*step x y z t=trace d x z-2*y*t := by
  have n := sub_ne_zero.mpr h
  unfold step trace
  unfold rhs at p q
  field_simp
  linear_combination p+q

theorem double_sign (p : y^2=rhs (d:ℚ) x) (q : t^2=rhs (d:ℚ) z) (h : x ≠ z) :
    (x-z)^2*step x y z t*step x y z (-t)=pair d x z ∧
    (x-z)^2*(step x y z t+step x y z (-t))=2*trace d x z := by
  have v := expand p q h
  have w := expand p (show (-t)^2=rhs (d:ℚ) z by rwa [neg_sq]) h
  constructor
  · apply mul_left_cancel₀ (pow_ne_zero 2 (sub_ne_zero.mpr h))
    rw [v,mul_left_comm,w]
    rw [show (trace d x z-2*y*t)*(trace d x z-2*y*(-t))=trace d x z^2-4*y^2*t^2 by ring,p,q]
    unfold trace pair rhs
    ring
  rw [mul_add,v,w]
  ring

theorem clear (P Q : Base d) :
    (P.X-Q.X)^2*(P.v:ℚ)^2*Q.v^2=(bot P Q:ℤ) ∧
    pair d P.X Q.X*(P.v:ℚ)^2*Q.v^2=(top P Q:ℤ) ∧
    2*trace d P.X Q.X*(P.v:ℚ)^2*Q.v^2=(mid P Q:ℤ) := by
  have p : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have q : (Q.v:ℚ) ≠ 0 := by exact_mod_cast Q.vp.ne'
  unfold bot top mid pair trace Base.X a b
  push_cast
  refine ⟨?_,?_,?_⟩ <;> field_simp

theorem bound {P Q U V : Base d} (p : y^2=rhs (d:ℚ) P.X) (q : t^2=rhs (d:ℚ) Q.X) (h : P.X ≠ Q.X)
    (a : U.X=step P.X y Q.X t) (b : V.X=step P.X y Q.X (-t)) :
    U.mass*V.mass ≤ (30*P.mass*Q.mass)^2 := by
  obtain ⟨r,s⟩ := double_sign p q h
  rw [← a,← b] at r s
  obtain ⟨u,v,w⟩ := clear P Q
  have e : (bot P Q:ℚ)*U.X*V.X=top P Q := by
    rw [← u,← v]
    linear_combination (P.v:ℚ)^2*Q.v^2*r
  have f : (bot P Q:ℚ)*(U.X+V.X)=mid P Q := by
    rw [← u,← w]
    linear_combination (P.v:ℚ)^2*Q.v^2*s
  have l : U.X*U.v=U.u := div_mul_cancel₀ _ (by exact_mod_cast U.vp.ne')
  have m : V.X*V.v=V.u := div_mul_cancel₀ _ (by exact_mod_cast V.vp.ne')
  refine choose (P:=P) (Q:=Q) ?_ ?_ ?_
  · have a : (0:ℚ)<P.v := by exact_mod_cast P.vp
    have b : (0:ℚ)<Q.v := by exact_mod_cast Q.vp
    have d : 0<(bot P Q:ℚ) := by rw [← u];exact mul_pos (mul_pos (sq_pos_of_ne_zero (sub_ne_zero.mpr h)) (by positivity)) (by positivity)
    exact_mod_cast d
  · apply (Int.cast_injective (α:=ℚ))
    push_cast
    rw [← l,← m,← e]
    ring
  apply (Int.cast_injective (α:=ℚ))
  push_cast
  rw [← l,← m,← f]
  ring

end
end A366724.Yarrow
#print axioms A366724.Yarrow.double_sign
#print axioms A366724.Yarrow.bound
end

/- YarrowTwice -/
section
namespace A366724.Yarrow
open Finset Hinge
noncomputable section

variable {d u v l m n k r s t w : ℤ}

def dup (d : ℤ) (x z : ℚ) :=
  4*rhs (d:ℚ) z*x=(z^2-a (d:ℚ))^2-8*b (d:ℚ)*z

def Double (P R : Base d) :=
  4*F d R.u R.v*R.v*P.u=N d R.u R.v*P.v

theorem clear_dup {P R : Base d} (h : dup d P.X R.X) : Double P R := by
  have p : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have q : (R.v:ℚ) ≠ 0 := by exact_mod_cast R.vp.ne'
  unfold Double F N
  apply Int.cast_injective (α:=ℚ)
  unfold dup Base.X rhs at h
  unfold a b at *
  push_cast
  field_simp at h
  linear_combination h

theorem split_dup {P R : Base d} (c : Clean d) (h : Double P R) :
    ∃ k : ℤ, 0 < k ∧ 1200*k ≤ d^5 ∧ amount R R=k*P.mass := by
  unfold Double at h
  let t := 4*F d R.u R.v*R.v
  have hp := P.vp
  have wp := R.strict c
  have vp := R.vp
  have g : P.v ∣ t := P.cop.symm.dvd_of_dvd_mul_right ⟨_,h.trans (mul_comm _ _)⟩
  obtain ⟨k,x⟩ := g
  have y : N d R.u R.v=k*P.u := by
    apply mul_left_cancel₀ hp.ne'
    rw [← mul_assoc,← x,mul_comm P.v (N _ _ _)]
    exact h.symm
  have p : 0 < t := by unfold t;positivity
  have kp : 0 < k := pos_of_mul_pos_right (x ▸ p : 0 < P.v*k) hp.le
  refine ⟨k,kp,R.common c (show k ∣ t by rw [x];exact dvd_mul_left _ _)
    (by rw [y];exact dvd_mul_right _ _),?_⟩
  unfold amount mid top bot Base.mass
  unfold t F at x
  unfold N at y
  linear_combination y+3*d^2*x

theorem doubles {P R : Base d} (c : Clean d) (h : Double P R) :
    6*R.mass^4 ≤ d^5*P.mass ∧ P.mass ≤ (30*R.mass*R.mass)^2 := by
  obtain ⟨k,p,q,y⟩ := split_dup c h
  have v := small R R
  have e : N d R.u R.v ≤ amount R R := by
    have g := mul_nonneg (show 0≤12*d^2*R.v by have := R.vp;positivity) R.good
    unfold F at g
    unfold N amount mid top bot
    linarith only [g]
  rw [y] at v e
  exact ⟨by linarith only [R.fourth,e,mul_le_mul_of_nonneg_right q P.mp.le],
    (le_mul_of_one_le_left P.mp.le (show 1≤k by omega)).trans v⟩

end
end A366724.Yarrow
#print axioms A366724.Yarrow.clear_dup
#print axioms A366724.Yarrow.split_dup
#print axioms A366724.Yarrow.doubles
end
