import PlumbFinal
import Mathlib.Data.Int.GCD
import Mathlib.Data.Rat.Lemmas

/- RafterSetup -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}

def disc (a b : ℤ) := 4*a^3+27*b^2
def joint (a b c d : ℤ) := 4*a^3*d^2+b^2*disc c d
def cap (a b c d : ℤ) := 6*c^2*disc c d*joint a b c d

def lift (a b x y p q : ℤ) :=
  3*x*q^2-2*a*y*p*q+(a*x+3*b*y)*p^2
def tail (a b p q : ℤ) := b*p^3-a*q*p^2-q^3
def pole (x y p q : ℤ) := x*p+y*q

theorem intercept (f : poly a b c d x y=0) :
    pole x y (dx a c x y) (dy a b x y)= -2*c*x-3*d := by
  unfold poly at f
  unfold pole dx dy
  linear_combination 3*f

theorem pencil (f : poly a b c d x y=0) (l : q*dx a c x y=p*dy a b x y) :
    (pole x y p q)^3 + c*p^2*pole x y p q + d*p^3 =
      y^2*p*lift a b x y p q-y^3*tail a b p q := by
  unfold poly at f
  unfold dx dy at l
  unfold pole lift tail
  linear_combination p^3*f+y*p^2*l

theorem euler (a b x y p q : ℤ) :
    (3*q^2+a*p^2)*pole x y p q=p*lift a b x y p q-3*y*tail a b p q := by
  unfold pole lift tail
  ring

theorem cubic (a b p q : ℤ) :
    disc a b*p^4=(4*a^2*p^2+6*a*q^2+9*b*q*p)*(3*q^2+a*p^2)+
      9*(2*a*q+3*b*p)*tail a b p q := by
  unfold disc tail
  ring

end
end A366724.Rafter
#print axioms A366724.Rafter.intercept
#print axioms A366724.Rafter.pencil
#print axioms A366724.Rafter.euler
#print axioms A366724.Rafter.cubic
end

/- RafterCommon -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}

theorem derivative_bound (f : poly a b c d x y=0)
    (w : g ∣ dx a c x y) (v : g ∣ dy a b x y) : g ∣ cap a b c d := by
  have t : g ∣ 2*c*x+3*d := by
    have e : g ∣ pole x y (dx a c x y) (dy a b x y) :=
      dvd_add (dvd_mul_of_dvd_right w _) (dvd_mul_of_dvd_right v _)
    rw [intercept f,show -2*c*x-3*d= -(2*c*x+3*d) by ring] at e
    exact dvd_neg.mp e
  have k : g ∣ disc c d+4*a*c^2*y^2 := by
    rw [show disc c d+4*a*c^2*y^2=
        4*c^2*dx a c x y-3*(2*c*x-3*d)*(2*c*x+3*d) by unfold disc dx;ring]
    exact dvd_sub (dvd_mul_of_dvd_right w _) (dvd_mul_of_dvd_right t _)
  have r : g ∣ 6*y*(b*c*y-a*d) := by
    rw [show 6*y*(b*c*y-a*d)=2*c*dy a b x y-2*a*y*(2*c*x+3*d) by unfold dy;ring]
    exact dvd_sub (dvd_mul_of_dvd_right v _) (dvd_mul_of_dvd_right t _)
  have s : g ∣ 6*y*c^2*joint a b c d := by
    rw [show 6*y*c^2*joint a b c d=
      6*y*c^2*b^2*(disc c d+4*a*c^2*y^2) - 4*a*c^2*(b*c*y+a*d)*(6*y*(b*c*y-a*d))
      by unfold joint;ring]
    exact dvd_sub (dvd_mul_of_dvd_right k _) (dvd_mul_of_dvd_right r _)
  rw [show cap a b c d=6*c^2*joint a b c d*(disc c d+4*a*c^2*y^2)-
    4*a*c^2*y*(6*y*c^2*joint a b c d) by unfold cap;ring]
  exact dvd_sub (dvd_mul_of_dvd_right k _) (dvd_mul_of_dvd_right s _)

theorem component (f : poly a b c d x y=0) (l : q*dx a c x y=p*dy a b x y)
    (w : g ∣ lift a b x y p q) (v : g ∣ tail a b p q) :
    g ∣ disc a b*d*p^7 := by
  have t : g ∣ (3*q^2+a*p^2)*pole x y p q := by
    rw [euler]
    exact dvd_sub (dvd_mul_of_dvd_right w _) (dvd_mul_of_dvd_right v _)
  have z : g ∣ disc a b*p^4*pole x y p q := by
    rw [cubic,add_mul,mul_assoc]
    exact dvd_add (dvd_mul_of_dvd_right t _)
      (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right v _) _)
  have b₀ : g ∣ (pole x y p q)^3 + c*p^2*pole x y p q + d*p^3 := by
    rw [pencil f l]
    exact dvd_sub (dvd_mul_of_dvd_right w _) (dvd_mul_of_dvd_right v _)
  rw [show disc a b*d*p^7=disc a b*p^4*((pole x y p q)^3 + c*p^2*pole x y p q + d*p^3)-
    ((pole x y p q)^2+c*p^2)*(disc a b*p^4*pole x y p q) by ring]
  exact dvd_sub (dvd_mul_of_dvd_right b₀ _) (dvd_mul_of_dvd_right z _)

end
end A366724.Rafter
#print axioms A366724.Rafter.derivative_bound
#print axioms A366724.Rafter.component
end

/- RafterPrimitive -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}

theorem primitive (h : a ≠ 0) :
    ∃ g p q : ℤ, g ≠ 0 ∧ a=g*p ∧ b=g*q ∧ IsCoprime p q := by
  let g := a.gcd b
  obtain ⟨p,hp⟩ := Int.gcd_dvd_left a b
  obtain ⟨q,hq⟩ := Int.gcd_dvd_right a b
  have gn : (g:ℤ) ≠ 0 :=
    Int.natCast_ne_zero.mpr (Int.gcd_pos_of_ne_zero_left b h).ne'
  refine ⟨g,p,q,gn,hp,hq,a.gcdA b,a.gcdB b,?_⟩
  apply mul_left_cancel₀ gn
  rw [mul_one]
  have z := Int.gcd_eq_gcd_ab a b
  change a=g*(p:ℤ) at hp
  change b=g*(q:ℤ) at hq
  linear_combination -z + a.gcdA b * (-hp) + a.gcdB b * (-hq)

theorem bound_primitive (f : poly a b c d x y=0) (l : q*dx a c x y=p*dy a b x y)
    (u : IsCoprime p q) (w : g ∣ lift a b x y p q) (v : g ∣ tail a b p q) :
    g ∣ disc a b*d := by
  have k : IsCoprime p (tail a b p q) := by
    rw [show tail a b p q= -(q^3)+p*(b*p^2-a*q*p) by unfold tail;ring]
    exact u.pow_right.neg_right.add_mul_left_right _
  have h := k.of_isCoprime_of_dvd_right v
  exact h.symm.pow_right.dvd_of_dvd_mul_right (component f l w v)

theorem lift_sq (w : a ∣ k*b^2) (l : ∀ y : ℤ, y ∣ a → y ∣ b → y ∣ d) :
    a ∣ k*d^2 := by
  have t := l _ (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)
  have v : a ∣ k*((a.gcd b:ℤ)^2) := by
    rw [Int.gcd_eq_gcd_ab]
    rw [show k*(a*a.gcdA b+b*a.gcdB b)^2=
      a*(k*(a*(a.gcdA b)^2+2*a.gcdA b*b*a.gcdB b))+(k*b^2)*(a.gcdB b)^2 by ring]
    exact dvd_add (dvd_mul_right _ _) (dvd_mul_of_dvd_left w _)
  exact v.trans (mul_dvd_mul_left _ (pow_dvd_pow_of_dvd t 2))

end
end A366724.Rafter
#print axioms A366724.Rafter.primitive
#print axioms A366724.Rafter.bound_primitive
#print axioms A366724.Rafter.lift_sq
end

/- RafterFactor -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}

def ratioCost (a b c d : ℤ) := cap a b c d ^ 6 * (disc a b*d)^2

theorem common (f : poly a b c d x y=0) (pos : dx a c x y ≠ 0)
    (l : hess a b c x y ∣ k*(tail a b (dx a c x y) (dy a b x y))^2) :
    hess a b c x y ∣ k*ratioCost a b c d := by
  obtain ⟨g,p,q,e,u,v,t⟩ := primitive (b:=dy a b x y) pos
  have a₀ : g ∣ cap a b c d := derivative_bound f ⟨p,u⟩ ⟨q,v⟩
  have v₀ : q*dx a c x y=p*dy a b x y := by rw [u,v];ring
  have z : hess a b c x y=g^2*lift a b x y p q := by
    change lift a b x y (dx a c x y) (dy a b x y)=_
    rw [u,v];unfold lift;ring
  have w : tail a b (dx a c x y) (dy a b x y)=g^3*tail a b p q := by
    rw [u,v];unfold tail;ring
  rw [z,w,show k*(g^3*tail a b p q)^2=g^2*(k*g^4*tail a b p q^2) by ring] at l
  have g₀ := Int.dvd_of_mul_dvd_mul_left (pow_ne_zero _ e) l
  have a₁ := lift_sq g₀ (d:=disc a b*d) (fun _ i j ↦ bound_primitive f v₀ t i j)
  have a₂ := mul_dvd_mul_left (g^2) a₁
  rw [show g^2*(k*g^4*(disc a b*d)^2)=k*(g^6*(disc a b*d)^2) by ring] at a₂
  rw [z]
  exact a₂.trans (mul_dvd_mul_left _ (mul_dvd_mul_right (pow_dvd_pow_of_dvd a₀ 6) _))

end
end A366724.Rafter
#print axioms A366724.Rafter.common
end

/- RafterProject -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}

section
variable {R : Type} [CommRing R] (a b i j k p q : R)

def spec : Bin R := ⟨i^2-4*p,2*i*j-4*q,j^2+2*i*k-4*a*p,
    2*j*k-4*(a*q+b*p),k^2-4*b*q⟩
def L := i*q^2-j*p*q+k*p^2
def N := b*p^3-a*q*p^2-q^3
def U := -4*a*i*p*q^2+a*j*p^2*q+2*a*k*p^3+6*b*i*p^2*q-3*b*j*p^3-3*j*q^3+6*k*p*q^2
def F := 3*(j^2-4*i*k)*L i j k p q+12*U a b i j k p q

end

set_option maxHeartbeats 1400000 in
theorem relation (a b i j k p q : ℚ) (h : p≠0) :
    3*(((spec a b i j k p q).shift (-q/p)).N)*p^4=
      4*(36*(N a b p q)^2+L i j k p q*F a b i j k p q) := by
  simp only [Bin.N,Bin.shift,spec,N,L,F,U]
  field_simp
  ring

theorem identity (a b c x y : ℚ) (l : dx a c x y ≠ 0) (r : hess a b c x y ≠ 0) :
    let p := dx a c x y
    let q := dy a b x y
    let H := hess a b c x y
    smallX a b c x y*H^2 =
      36*(N a b p q)^2+H*F a b (3*x) (2*a*y) (a*x+3*b*y) p q := by
  intro p q H
  let R := term a b x y (-q/p)
  have pl : p≠0 := l
  have a₀ : p^2*R=H := by
    unfold R term
    change p^2*(3*x*(-q/p)^2+2*a*y*(-q/p)+(a*x+3*b*y))=L (3*x) (2*a*y) (a*x+3*b*y) p q
    unfold L
    field_simp
    ring
  have nr := right_ne_zero_of_mul (show p^2*R≠0 from a₀.symm ▸ r)
  change 3*((spec a b (3*x) (2*a*y) (a*x+3*b*y) p q).shift (-q/p)).N/(4*R^2)*H^2=_
  have y₁ := relation a b (3*x) (2*a*y) (a*x+3*b*y) p q pl
  have w : L (3*x) (2*a*y) (a*x+3*b*y) p q=H := by unfold L H hess p q;ring
  rw [w] at y₁
  rw [← a₀] at y₁ ⊢
  have k (t s : ℚ) (b : 3*t*p^4=4*s) : 3*t/(4*R^2)*(p^2*R)^2=s := by
    field_simp
    linear_combination b
  exact k _ _ y₁

end
end A366724.Rafter
#print axioms A366724.Rafter.relation
#print axioms A366724.Rafter.identity
end

/- RafterDen -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}

theorem den_factor {X : ℚ} {H N U : ℤ}
    (s : X*(H:ℚ)^2=36*(N:ℚ)^2+(H:ℚ)*U) :
    H ∣ (36*(X.den:ℤ))*N^2 := by
  have z : X.num*H^2=(X.den:ℤ)*(36*N^2+H*U) := by
    apply Int.cast_injective (α:=ℚ)
    push_cast
    rw [← Rat.den_mul_eq_num,mul_assoc,s]
  exact ⟨X.num*H-(X.den:ℤ)*U,by linear_combination -z⟩

theorem divisor (f : poly a b c d x y=0)
    (k : dx a c x y ≠ 0) (u : hess a b c x y ≠ 0) :
    hess a b c x y ∣ (36*(↑(smallX a b c x y).den:ℤ))*ratioCost a b c d := by
  have p : dx (a:ℚ) c x y ≠ 0 := by unfold dx at *;exact_mod_cast k
  have r : hess (a:ℚ) b c x y ≠ 0 := by
    simp only [hess,dx,dy] at u ⊢;exact_mod_cast u
  apply common f k
  apply den_factor (U:=F a b (3*x) (2*a*y) (a*x+3*b*y) (dx a c x y) (dy a b x y))
  have w := identity _ _ _ _ _ p r
  simp only [hess,dx,dy,tail,N,F,L,U] at w ⊢
  push_cast
  exact w

end
end A366724.Rafter
#print axioms A366724.Rafter.den_factor
#print axioms A366724.Rafter.divisor
end

/- RafterValid -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}

open Fork

def valid (a b c d : ℤ) :=
  delta (invI (a:ℚ) c) (invJ a b c d) ≠ 0

theorem check (h : Ray u v g) : valid (A u v) (B u v) (C v) (D v) := by
  obtain ⟨pp,wp,e,t⟩ := change_data h.up h.vp
  have y := nonsingular pp
  unfold valid
  rw [e,t,show delta (weight u v^4*K (slope u v)) (weight u v^6*Plumb.L (slope u v)) =
    weight u v^12*delta (K (slope u v)) (Plumb.L (slope u v)) by unfold delta;ring]
  exact mul_ne_zero (pow_ne_zero 12 wp.ne') y

theorem disc_ok (v : valid a b c d) :
    disc a b ≠ 0 ∧ disc c d ≠ 0 ∧ joint a b c d ≠ 0 := by
  unfold valid at v
  rw [decomp] at v
  have z : ((-6912:ℤ)*disc a b*disc c d*joint a b c d) ≠ 0 := by
    have e : (-6912:ℚ)*disc a b*disc c d*joint a b c d ≠ 0 := by
      unfold joint disc
      push_cast
      convert v using 2
      ring
    exact_mod_cast e
  exact ⟨right_ne_zero_of_mul (left_ne_zero_of_mul (left_ne_zero_of_mul z)),
    right_ne_zero_of_mul (left_ne_zero_of_mul z),right_ne_zero_of_mul z⟩

theorem ratio_ne (v : valid a b c d) (p : c ≠ 0) (q : d ≠ 0) :
    ratioCost a b c d ≠ 0 := by
  obtain ⟨a',c',m⟩ := disc_ok v
  unfold ratioCost cap
  exact mul_ne_zero (pow_ne_zero 6 (mul_ne_zero (mul_ne_zero
    (mul_ne_zero (by norm_num) (pow_ne_zero 2 p)) c') m))
    (pow_ne_zero 2 (mul_ne_zero a' q))

end
end A366724.Rafter
#print axioms A366724.Rafter.check
#print axioms A366724.Rafter.disc_ok
#print axioms A366724.Rafter.ratio_ne
end

/- RafterTall -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}

open Fork

theorem big (p : 0 < v) (l : 100*v < x) (h : 2*x^2 < k) :
    3*x*(Plumb.scale (C v) (D v) x)^2+2*C v*Plumb.scale (C v) (D v) x*k+
      (C v*x+3*D v)*k^2 ≤ -(x^5) := by
  let s := Plumb.scale (C v) (D v) x
  have xp : 0 < x := by omega
  have kp : 0 < k := lt_trans (by positivity : 0 < 2*x^2) h
  have m := mul_lt_mul_of_pos_left l (show 0 < v^2 by positivity)
  have y : 0 ≤ s := by unfold s Plumb.scale C D;linarith only [m,show 0 < v^3 by positivity]
  have z : s ≤ 58*v^2*x := by unfold s Plumb.scale C D;linarith only [show 0 < v^3 by positivity]
  have u : C v*x+3*D v ≤ -(v^2*x) := by
    unfold C D;linarith only [m,show 0 < v^3 by positivity]
  have t : 2*C v*s*k ≤ 0 := by
    have cn : C v ≤ 0 := by unfold C;linarith only [sq_nonneg v]
    exact mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonneg_of_nonpos (by decide) cn) y) kp.le
  have a₁ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ y z 2) xp.le
  have b₁ := mul_le_mul_of_nonneg_right u (sq_nonneg k)
  have c₁ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) h.le 2)
    (show 0 ≤ v^2*x by positivity)
  have d₁ := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) l.le 2)
    (show 0 ≤ v^2*x^3 by positivity)
  have e₁ := mul_le_mul_of_nonneg_right (show 1 ≤ v^2 by nlinarith) (show 0 ≤ x^5 by positivity)
  change 3*x*s^2+2*C v*s*k+(C v*x+3*D v)*k^2 ≤ _
  linarith only [a₁,b₁,c₁,d₁,e₁,t,show 0 ≤ v^2*x^5 by positivity]

theorem size (h : Ray u v g) (w : 20*v < x) (f : plane u v x g=0) :
    g^3 ≤ |hess (A u v) (B u v) (C v) x g| := by
  obtain ⟨r,t,s⟩ := h.bounds
  have l : 0 ≤ v^2*g := (sq_nonneg _).trans s
  have y := leading h.vp r l t w (by unfold plane at f;linarith only [f])
  have z : 2*x^2 < dx (A u v) (C v) x g := by
    unfold dx A C;linarith only [y.2]
  have q : 1 ≤ M u v := by
    have hu := h.up
    have hv := h.vp
    exact Int.add_one_le_of_lt (show 0 < M u v by unfold M;positivity)
  have gp := h.gp
  have gl : g ≤ x := le_trans (le_mul_of_one_le_left gp.le q) y.1.le
  have e : poly (A u v) (B u v) (C v) (D v) x g=0 := linked.trans f
  have a : g^2*hess (A u v) (B u v) (C v) x g ≤ -(x^5) := by
    rw [formula _ _ _ _ _ _ e]
    exact big h.vp (r.trans_lt y.1) z
  refine le_trans ?_ (neg_le_abs _)
  apply le_of_mul_le_mul_left _ (show 0 < g^2 by positivity)
  linarith only [a,pow_le_pow_left₀ gp.le gl 5]

end
end A366724.Rafter
#print axioms A366724.Rafter.big
#print axioms A366724.Rafter.size
end

/- RafterBox -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}
variable {T : ℤ}

structure Box (T a b c d : ℤ) : Prop where
  lo : 128 ≤ T
  one : |a| ≤ T^4
  two : |b| ≤ T^6
  three : |c| ≤ T^2
  four : |d| ≤ T^3

theorem pos (s : Box T a b c d) : 0 < T := by have := s.lo;omega

open Fork
theorem shape (h : Ray u v g) : Box (128*u) (A u v) (B u v) (C v) (D v) := by
  have up := h.up
  have vp := h.vp
  have vl : v ≤ 5*u := by have := h.side;omega
  have mp : 0 < M u v := by unfold M;positivity
  have mu : M u v ≤ 6*u^2 := by unfold M;nlinarith
  have b : v^2+4*M u v ≤ 49*u^2 := by
    linarith only [pow_le_pow_left₀ vp.le vl 2,mu]
  constructor
  · omega
  · rw [A,abs_le]
    constructor <;> linarith only [pow_le_pow_left₀ mp.le mu 2,pow_le_pow_left₀ vp.le vl 4,
      show 0 ≤ v^4 by positivity,sq_nonneg (M u v),show 0 ≤ u^4 by positivity]
  · rw [B,show -4*M u v^2*(v^2+4*M u v)= -(4*M u v^2*(v^2+4*M u v)) by ring,
      abs_neg,abs_of_nonneg (by positivity)]
    linarith only [mul_le_mul (pow_le_pow_left₀ mp.le mu 2) b (by positivity) (by positivity),
      show 0 ≤ u^6 by positivity]
  · rw [C,abs_le]
    constructor <;> linarith only [pow_le_pow_left₀ vp.le vl 2,sq_nonneg u,sq_nonneg v]
  rw [D,abs_of_nonneg (by positivity)]
  linarith only [pow_le_pow_left₀ vp.le vl 3,show 0 ≤ u^3 by positivity]

theorem disc_bound (_l : 0 ≤ T) (s : |a| ≤ T^2) (t : |b| ≤ T^3) :
    |disc a b| ≤ 31*T^6 := by
  apply le_trans (abs_add_le _ _)
  rw [abs_mul,abs_mul,abs_pow,abs_pow,abs_of_pos (show (0:ℤ)<4 by decide),
    abs_of_pos (show (0:ℤ)<27 by decide)]
  linarith only [pow_le_pow_left₀ (abs_nonneg _) s 3,pow_le_pow_left₀ (abs_nonneg _) t 2]

end
end A366724.Rafter
#print axioms A366724.Rafter.pos
#print axioms A366724.Rafter.shape
#print axioms A366724.Rafter.disc_bound
end

/- RafterLimit -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}
variable {T : ℤ}

theorem upper (m : Box T a b c d) :
    36*|ratioCost a b c d| ≤ T^213 := by
  have t := pos m
  have g := m.lo
  have y := disc_bound t.le m.three m.four
  have z : |disc a b| ≤ 31*T^12 := by
    have e := disc_bound (sq_nonneg T) (a:=a) (b:=b)
      (by rw [← pow_mul];exact m.one) (by rw [← pow_mul];exact m.two)
    rwa [← pow_mul] at e
  have b₁ : |joint a b c d| ≤ 35*T^18 := by
    unfold joint
    apply le_trans (abs_add_le _ _)
    simp only [abs_mul,abs_pow,abs_of_pos (show (0:ℤ)<4 by decide)]
    calc
      _ ≤ 4*(T^4)^3*(T^3)^2+(T^6)^2*(31*T^6) := by gcongr <;> first | exact m.one | exact m.two | exact m.four
      _ = _ := by ring
  have r : |cap a b c d| ≤ T^30 := by
    unfold cap
    simp only [abs_mul,abs_pow,abs_of_pos (show (0:ℤ)<6 by decide)]
    calc
      _ ≤ 6*(T^2)^2*(31*T^6)*(35*T^18) := by gcongr;exact m.three
      _ = 6510*T^28 := by ring
      _ ≤ T^2*T^28 := mul_le_mul_of_nonneg_right (by nlinarith only [g]) (by positivity)
      _ = _ := by ring
  have v : |disc a b*d| ≤ T^16 := by
    rw [abs_mul]
    calc
      _ ≤ 31*T^12*T^3 := by gcongr;exact m.four
      _ ≤ T*T^12*T^3 := by gcongr;omega
      _ = _ := by ring
  unfold ratioCost
  rw [abs_mul,abs_pow,abs_pow]
  calc
    _ ≤ T*((T^30)^6*(T^16)^2) := by gcongr;omega
    _ = _ := by ring

theorem norm_le {a b : ℤ} (v : a ∣ b) (h : b ≠ 0) : |a| ≤ |b| := by
  rw [← Int.natCast_natAbs,← Int.natCast_natAbs]
  exact_mod_cast Nat.le_of_dvd (Int.natAbs_pos.mpr h) (Int.natAbs_dvd_natAbs.mpr v)

def height (x : ℚ) := max |x.num| (x.den:ℤ)

theorem ht_bound (f : poly a b c d x y=0) (v : valid a b c d) (k : dx a c x y ≠ 0)
    (u : hess a b c x y ≠ 0) (m : Box T a b c d) (p : c ≠ 0) (q : d ≠ 0) :
    |hess a b c x y| ≤ T^213*(↑(smallX a b c x y).den:ℤ) := by
  let D := ((smallX a b c x y).den:ℤ)
  have dp : 0 < D := by unfold D;exact_mod_cast (smallX a b c x y).den_pos
  have h := norm_le (divisor f k u) (mul_ne_zero
    (show 36*D≠0 by positivity) (ratio_ne v p q))
  change _ ≤ T^213*D
  refine h.trans ?_
  rw [abs_mul,abs_of_pos (show 0 < 36*D by positivity),mul_right_comm (36:ℤ)]
  exact mul_le_mul_of_nonneg_right (upper m) dp.le

end
end A366724.Rafter
#print axioms A366724.Rafter.upper
#print axioms A366724.Rafter.norm_le
#print axioms A366724.Rafter.ht_bound
end

/- RafterStart -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}
variable {T : ℤ}

open Fork

theorem lower (p : 0 < a) (h : Ray u v g) (k : AP a u v g) :
    g^3 ≤ (128*u)^213*(↑(location a u v g).den:ℤ) := by
  have y := Fork.on k h.gp
  have w := Fork.start p h y
  obtain ⟨j,l⟩ := regular h w y
  have vp := h.vp
  exact (size h w y).trans (ht_bound (linked.trans y) (check h) j.ne' l (shape h)
    (by unfold C;exact mul_ne_zero (by norm_num) (pow_ne_zero _ vp.ne')) (by unfold D;positivity))

theorem wide (p : 0 < a) (h : Ray u v g) (k : AP a u v g)
    (b : (128*u)^128 ≤ g) :
    ((128*u)^8)^16 ≤ height (location a u v g) := by
  have up := h.up
  have l := (pow_le_pow_left₀ (show 0 ≤ (128*u)^128 by positivity) b 3).trans (lower p h k)
  refine le_trans ?_ (le_max_right _ _)
  apply le_of_mul_le_mul_left _ (show 0 < (128*u)^213 by positivity)
  refine le_trans ?_ l
  rw [← pow_mul,← pow_add,← pow_mul]
  exact pow_le_pow_right₀ (by omega : 1 ≤ 128*u) (by decide)

def left (a c : ℤ) := -27*invI a c
def right (a b c d : ℤ) := -27*invJ a b c d

structure Small (T a b : ℤ) : Prop where
  lo : 128 ≤ T
  first : |a| ≤ T^2
  last : |b| ≤ T^3
  valid : disc a b ≠ 0

theorem okay (v : valid a b c d) : disc (left a c) (right a b c d) ≠ 0 := by
  have g : (↑(disc (left a c) (right a b c d)):ℚ)=
    -19683*delta (invI (a:ℚ) c) (invJ a b c d) := by
    unfold disc left right delta invI invJ
    push_cast
    ring
  exact fun e ↦ (mul_ne_zero (by norm_num) v) (g.symm.trans (by rw [e,Int.cast_zero]))

end
end A366724.Rafter
#print axioms A366724.Rafter.lower
#print axioms A366724.Rafter.wide
#print axioms A366724.Rafter.okay
end

/- RafterCoeffs -/
section
namespace A366724.Rafter
open Finset 
noncomputable section

open Plumb
variable {a b c d x y p q u v z g i j k r m n : ℤ}
variable {T : ℤ}

theorem first_bound (s : Box T a b c d) : |left a c| ≤ (T^8)^2 := by
  have p := pos s
  have l := s.lo
  simp only [left,invI,abs_mul,abs_pow,abs_neg]
  rw [abs_of_pos (show (0:ℤ)<27 by decide),abs_of_pos (show (0:ℤ)<16 by decide)]
  calc
    _ ≤ 27*(16*(T^4)^2*(T^2)^2) := by gcongr <;> first | exact s.one | exact s.three
    _ = 432*T^12 := by ring
    _ ≤ T^4*T^12 := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      exact le_trans (by decide : (432:ℤ) ≤ 128^4) (pow_le_pow_left₀ (by decide) l 4)
    _ = _ := by ring

theorem last_bound (s : Box T a b c d) : |right a b c d| ≤ (T^8)^3 := by
  have p := pos s
  have l := s.lo
  let V : ℤ := 8*a^3*c^3+108*a^3*d^2+108*b^2*c^3+729*b^2*d^2
  have e : |V| ≤ 953*T^18 := by
    apply le_trans (abs_add_le _ _)
    apply le_trans (add_le_add_left (abs_add_le _ _) _)
    apply le_trans (add_le_add_left (add_le_add_left (abs_add_le _ _) _) _)
    simp only [abs_mul,abs_pow,
      abs_of_pos (show (0:ℤ) < 8 by decide),abs_of_pos (show (0:ℤ) < 108 by decide),
      abs_of_pos (show (0:ℤ) < 729 by decide)]
    calc
      _ ≤ 8*(T^4)^3*(T^2)^3+108*(T^4)^3*(T^3)^2+108*(T^6)^2*(T^2)^3+729*(T^6)^2*(T^3)^2 := by
        gcongr <;> first | exact s.one | exact s.two | exact s.three | exact s.four
      _ = _ := by ring
  change |(-27:ℤ)*(16*V)| ≤ _
  rw [abs_mul,abs_mul,abs_neg,abs_of_pos (show (0:ℤ)<27 by decide),
    abs_of_pos (show (0:ℤ)<16 by decide)]
  calc
    _ ≤ 27*(16*(953*T^18)) := by gcongr
    _ = 411696*T^18 := by ring
    _ ≤ T^6*T^18 := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      exact le_trans (by decide : (411696:ℤ) ≤ 128^6) (pow_le_pow_left₀ (by decide) l 6)
    _ = _ := by ring

theorem ready (s : Box T a b c d) (v : valid a b c d) : Small (T^8) (left a c) (right a b c d) :=
  ⟨s.lo.trans (le_self_pow₀ (by have := s.lo;omega) (by decide)),first_bound s,last_bound s,okay v⟩

end
end A366724.Rafter
#print axioms A366724.Rafter.first_bound
#print axioms A366724.Rafter.last_bound
#print axioms A366724.Rafter.ready
end
