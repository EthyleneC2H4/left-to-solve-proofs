import RedwoodAll

/- ChestnutNormal -/
section
namespace A366724.Chestnut
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (Seven)

theorem denominator (g : 480<d) (h : Lift R P) : ∃ z : ℤ, P.v=z^2 := by
  have l := h.nz
  rw [h.low]
  obtain ⟨x,y,t,rfl⟩ := real_affine g l
  change ∃ z : ℤ, (x.den:ℤ)=z^2
  let u := x.num
  let v : ℤ := x.den
  have p : 0 < v := by unfold v;exact_mod_cast x.den_pos
  have e : (u:ℚ)/v=x := x.num_div_den
  let r := y.num
  let s : ℤ := y.den
  have b : (r:ℚ)/(s:ℚ)=y := y.num_div_den
  have q : s^2*F d u v=v^3*r^2 := by
    have i := homogeneous d (u:=u) p
    rw [e,← t,← b] at i
    have sn : (s:ℚ) ≠ 0 := by unfold s;exact_mod_cast y.den_nz
    have j : (s:ℚ)^2*(F d u v:ℤ)=(v:ℚ)^3*(r:ℚ)^2 := by rw [← i];field_simp
    exact_mod_cast j
  exact (den_square p (prim x) (prim y) q).2

theorem cop_odd (w : Odd k) (i : ℕ) : IsCoprime ((2:ℤ)^i) k :=
  (Int.prime_two.coprime_iff_not_dvd.mpr (Int.two_dvd_ne_zero.mpr (Int.odd_iff.mp w))).pow_left

theorem normal (h : Lift R P) (t : Seven (coord R)) : Odd P.v ∧ 8∣P.u+P.v := by
  obtain ⟨u,v,s,q,w⟩ := t
  rw [← h.x,Base.X,div_mul_eq_mul_div,div_eq_iff (by exact_mod_cast P.vp.ne')] at w
  have m : P.u*v=u*P.v := by exact_mod_cast w
  have i : P.v∣v := P.cop.symm.dvd_of_dvd_mul_left (by rw [m];exact dvd_mul_left _ _)
  obtain ⟨a,y⟩ := i
  have l := s
  rw [y] at l
  refine ⟨(Int.odd_mul.mp l).1,?_⟩
  apply (cop_odd s 3).dvd_of_dvd_mul_right
  rw [add_mul,m,mul_comm P.v,← add_mul]
  exact dvd_mul_of_dvd_left q _

theorem odd_square (a : Odd u) : u^2%4=1 := by
  obtain ⟨x,rfl⟩ := a
  rw [show (2*x+1)^2=4*(x^2+x)+1 by ring]
  omega

end
end A366724.Chestnut
#print axioms A366724.Chestnut.denominator
#print axioms A366724.Chestnut.cop_odd
#print axioms A366724.Chestnut.normal
#print axioms A366724.Chestnut.odd_square
end

/- ChestnutSplit -/
section
namespace A366724.Chestnut
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (Seven)

theorem derivative (a : d%4=2) (b : Odd v) (f : 8∣u+v) : L d u v%16=12 := by
  have p : (4:ZMod 16)*d=8 := by
    have t := (ZMod.intCast_zmod_eq_zero_iff_dvd (4*d-8) 16).mpr
      (by change (16:ℤ)∣4*d-8;omega)
    push_cast at t
    exact sub_eq_zero.mp t
  have q : (8:ZMod 16)*v=8 := by
    have t := (ZMod.intCast_zmod_eq_zero_iff_dvd (8*v-8) 16).mpr
      (by rw [Int.odd_iff] at b;change (16:ℤ)∣8*v-8;omega)
    push_cast at t
    exact sub_eq_zero.mp t
  have r : (2:ZMod 16)*(u+v)=0 := by
    have t := (ZMod.intCast_zmod_eq_zero_iff_dvd (2*(u+v)) 16).mpr
      (by change (16:ℤ)∣2*(u+v);omega)
    push_cast at t
    exact t
  have h : (↑(L d u v):ZMod 16)=12 := by
    unfold L Hinge.a
    push_cast
    exact (show ∀ d : ZMod 16, 4*d=8 → ∀ v : ZMod 16, 8*v=8 → ∀ u : ZMod 16,
        2*(u+v)=0 → 3*u^2+Hinge.a d*v^2=12 by decide +kernel) _ p _ q _ r
  have k : 16 ∣ L d u v-12 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 16).mp
    (by rw [Int.cast_sub,Int.cast_ofNat,h,sub_self])
  omega

theorem split (a : d%4=2) (b : Odd P.v) (f : 8∣P.u+P.v) :
    ∃ u v j : ℤ, F d P.u P.v=16*u ∧ L d P.u P.v=4*v ∧ psi d P.u P.v=16*j ∧
      u%4=1 ∧ v%4=3 ∧ j%4=1 := by
  obtain ⟨w,m,h⟩ := (height_mod a b f).1
  have e : F d P.u P.v=16*w := h
  have t : (4:ℤ)∣P.w := by
    apply (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
    rw [← P.eqn,e]
    exact dvd_mul_right _ _
  obtain ⟨x,y⟩ := t
  have q : w=x^2 := by
    apply mul_left_cancel₀ (show (16:ℤ)≠0 by decide)
    rw [← e,P.eqn,y];ring
  have s : w%4=1 := by
    rw [q] at m ⊢
    exact odd_square ((Int.odd_pow.mp m).resolve_right (by decide))
  have t₀ := derivative a b f
  obtain ⟨v,r,j⟩ : ∃ v : ℤ, L d P.u P.v=4*v ∧ v%4=3 :=
    ⟨L d P.u P.v/4,by omega,by omega⟩
  refine ⟨w,v,v^2-12*w*P.u,e,r,?_,s,j,?_⟩
  · rw [psi_sq,e,r];ring
  have := odd_square (u:=v) (Int.odd_iff.mpr (by omega))
  rw [show v^2-12*w*P.u=v^2-4*(3*w*P.u) by ring]
  omega

end
end A366724.Chestnut
#print axioms A366724.Chestnut.derivative
#print axioms A366724.Chestnut.split
end

/- ChestnutTriple -/
section
namespace A366724.Chestnut
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (Seven)

theorem pull (h : u%4=1) (k : v%4=3) (q : j%4=1) (a : w%4=1)
    (e : m*j^2=32*u*(v*j+32*u^2)*n) : 128∣m-96*w*n := by
  obtain ⟨x,t⟩ : ∃ x : ℤ, u=4*x+1 := ⟨u/4,by omega⟩
  obtain ⟨y,b⟩ : ∃ y : ℤ, v=4*y+3 := ⟨v/4,by omega⟩
  obtain ⟨z,l⟩ : ∃ z : ℤ, j=4*z+1 := ⟨j/4,by omega⟩
  obtain ⟨d,r⟩ : ∃ d : ℤ, w=4*d+1 := ⟨w/4,by omega⟩
  have s : 4∣u*(v*j+32*u^2)-3*w*j^2 := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 4).mp
    rw [t,b,l,r]
    push_cast
    rw [show (4:ZMod 4)=0 by decide]
    simp only [zero_mul,zero_add]
    decide
  have p : Odd j := Int.odd_iff.mpr (by omega)
  apply ((cop_odd p 7).pow_right (n:=2)).dvd_of_dvd_mul_right
  rw [show (m-96*w*n)*j^2=32*(u*(v*j+32*u^2)-3*w*j^2)*n by linear_combination e]
  exact dvd_mul_of_dvd_left (mul_dvd_mul (dvd_refl (32:ℤ)) s) _

theorem triple_eq (g : 480<d) (a : d%4=2) (h : Lift R P)
    (t : Lift ((3:ℤ) • R) I) :
    (I.u*P.v-P.u*I.v)*psi d P.u P.v^2=
      8*F d P.u P.v*(L d P.u P.v*psi d P.u P.v+8*F d P.u P.v^2)*I.v := by
  obtain ⟨Y,j,_,_⟩ := recover g (show R+R≠0 from fun e ↦ h.nz (real_no_two g e))
  have w := (Myrtle.Curve.three g (.inl a) h.nz).1
  rw [← h.x,← j] at w
  have v := trace_mul (twice_base g h.nz h.x j) w
  rw [← t.x,Base.X] at v
  have c : (I.v:ℚ)≠0 := by exact_mod_cast I.vp.ne'
  apply Int.cast_injective (α:=ℚ)
  push_cast
  field_simp at v
  linear_combination v

theorem pattern_triple (g : 480<d) (a : d%4=2) (h : Lift R P)
    (t : Lift ((3:ℤ) • R) I) (y : Seven (coord R)) :
    128∣I.u*P.v-P.u*I.v-96*P.v*I.v := by
  obtain ⟨v,f⟩ := normal h y
  obtain ⟨z,s⟩ := denominator g h
  have w : P.v%4=1 := by
    rw [s] at v ⊢
    exact odd_square ((Int.odd_pow.mp v).resolve_right (by decide))
  obtain ⟨l,r,j,x,b,m,o,i,e⟩ := split a v f
  apply pull o i e w
  have q := triple_eq g a h t
  rw [b,m,x] at q
  apply mul_left_cancel₀ (show (256:ℤ)≠0 by decide)
  linear_combination q

end
end A366724.Chestnut
#print axioms A366724.Chestnut.pull
#print axioms A366724.Chestnut.triple_eq
#print axioms A366724.Chestnut.pattern_triple
end

/- ChestnutCross -/
section
namespace A366724.Chestnut
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (Seven)

theorem next_seven (h : Lift R P) (t : Lift S I) (z : Seven (coord R))
    (e : 128∣I.u*P.v-P.u*I.v-96*P.v*I.v) : Seven (coord S) := by
  obtain ⟨v,w⟩ := normal h z
  have b : 8∣(I.u+I.v)*P.v := by
    have i : 8∣I.u*P.v-P.u*I.v := by
      have j : 8∣96*P.v*I.v := dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (by decide) _) _
      exact (dvd_sub_left j).mp ((show (8:ℤ)∣128 by decide).trans e)
    rw [show (I.u+I.v)*P.v=(I.u*P.v-P.u*I.v)+(P.u+P.v)*I.v by ring]
    exact dvd_add i (dvd_mul_of_dvd_left w _)
  have m : 8∣I.u+I.v := (cop_odd v 3).dvd_of_dvd_mul_right b
  have a : Odd I.v := by
    apply Int.not_even_iff_odd.mp
    intro k
    have o := unit_top I.cop k
    rw [Int.odd_iff] at o
    rw [Int.even_iff] at k
    omega
  refine ⟨I.u,I.v,a,m,?_⟩
  rw [← t.x,Base.X]
  exact div_mul_cancel₀ _ (by exact_mod_cast I.vp.ne')

theorem four_w (a : d%4=2) (t : Lift R P) (h : Seven (coord R)) : (4:ℤ)∣P.w := by
  obtain ⟨v,w⟩ := normal t h
  obtain ⟨u,_,e⟩ := (height_mod a v w).1
  apply (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
  rw [← P.eqn,e]
  exact dvd_mul_right _ _

theorem split_cross (p : (4:ℤ)∣j) (q : (4:ℤ)∣k) (g : 4∣m)
    (e : 256∣n) (h : Odd w)
    (x : z^4*(4*w)^2=(2*j*(2*k))^2*u*v*m^2*n^2) : 128∣z := by
  have b : (64:ℤ) ∣ 2*j*(2*k) := mul_dvd_mul (mul_dvd_mul_left 2 p) (mul_dvd_mul_left 2 q)
  have d : (128:ℤ)^4*16∣(2*j*(2*k))^2*u*v*m^2*n^2 := by
    change (64:ℤ)^2*4^2*256^2∣_
    exact mul_dvd_mul (mul_dvd_mul (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd b 2) _) _)
      (pow_dvd_pow_of_dvd g 2)) (pow_dvd_pow_of_dvd e 2)
  rw [← x,mul_pow,← mul_assoc,mul_right_comm] at d
  have r := (mul_dvd_mul_iff_right (show (16:ℤ)≠0 by decide)).mp d
  apply (Int.pow_dvd_pow_iff (n:=4) (by decide)).mp
  exact ((cop_odd h 7).pow_left.pow_right).dvd_of_dvd_mul_right r

end
end A366724.Chestnut
#print axioms A366724.Chestnut.next_seven
#print axioms A366724.Chestnut.four_w
#print axioms A366724.Chestnut.split_cross
end

/- ChestnutMatch -/
section
namespace A366724.Chestnut
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (Seven)

theorem matched (g : 480<d) (a : d%4=2)
    (h : Lift R P) (t : Lift S I) (x : Seven (coord R)) (y : Seven (coord S))
    (q : Pole 2 (R+S)) (u : Pole i (R-S)) (w : 8 ≤ i) :
    128 ∣ P.u*I.v-I.u*P.v := by
  obtain ⟨J₀,j⟩ := lift g q.nz
  obtain ⟨K,k⟩ := lift g u.nz
  have v := cross g h t j k
  have b : orderTwo 2 J₀.v := by rw [j.low];exact q.exact_den
  have c : orderTwo i K.v := by rw [k.low];exact u.exact_den
  have l := unit_top K.cop (c.even u.pos)
  obtain ⟨m,r,n⟩ := b
  obtain ⟨z,_,e⟩ := c
  have p : 256∣K.v := by rw [e];exact dvd_mul_of_dvd_left (pow_dvd_pow 2 w) _
  obtain ⟨x₀,s⟩ := p
  have f : J₀.u*K.v-K.u*J₀.v=4*(J₀.u*(64*x₀)-K.u*m) := by rw [s,n];ring
  rw [f] at v
  have d₀ : Odd (J₀.u*(64*x₀)-K.u*m) :=
    (((show Even (64:ℤ) by decide).mul_right _).mul_left _).sub_odd (l.mul r)
  exact split_cross (four_w a h x) (four_w a t y) ⟨m,n⟩ ⟨x₀,s⟩ d₀ v

theorem compact (g : 480<d) (a : d%4=2) (h : Lift R P)
    (r : Seven (coord R)) (b : S≠0) (k : coord S=(u:ℚ)) (w : u%8=7)
    (q : Pole 2 (S+(3:ℤ) • R)) (v : Pole i (S-(3:ℤ) • R)) (e : 8 ≤ i) :
    128 ∣ u*P.v-P.u-96*P.v := by
  have n : (3:ℤ) • R≠0 := fun z ↦ h.nz (Myrtle.Curve.no_three g (.inl a) z)
  obtain ⟨I,t⟩ := lift g n
  obtain ⟨K,m⟩ := lift g b
  have j := pattern_triple g a h t r
  have y := next_seven h t r j
  have x : Seven (coord S) := ⟨u,1,by decide,by omega,by rw [k];norm_num⟩
  have l := matched g a m t x y q v e
  rw [m.top,m.low,k,Rat.num_intCast,Rat.den_intCast,Nat.cast_one,mul_one] at l
  apply (cop_odd (normal t y).1 7).dvd_of_dvd_mul_right
  rw [show (u*P.v-P.u-96*P.v)*I.v=(u*I.v-I.u)*P.v+
    (I.u*P.v-P.u*I.v-96*P.v*I.v) by ring]
  exact dvd_add (dvd_mul_of_dvd_left l _) j

end
end A366724.Chestnut
#print axioms A366724.Chestnut.matched
#print axioms A366724.Chestnut.compact
end

/- ChestnutLevels -/
section
namespace A366724.Chestnut
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (Seven)

theorem deeper (g : 480<d) (a : Pole 2 ((4:ℤ) • T))
    (f : (15:ℤ) • R=n • T) (x : n= -23 ∨ n=9) :
    ∃ i : ℕ, 8 ≤ i ∧ Pole i ((15:ℤ) • (R-(7:ℤ) • T)) := by
  have b : Pole 4 ((8:ℤ) • T) := twice_pole g a
  have c : Pole 6 ((16:ℤ) • T) := twice_pole g b
  have d : Pole 8 ((32:ℤ) • T) := twice_pole g c
  rw [zsmul_sub,f,← mul_zsmul,sub_eq_add_neg,← sub_zsmul]
  rcases x with rfl|rfl
  · have h : Pole 12 ((128:ℤ) • T) := twice_pole g (twice_pole g d)
    rw [show (-23:ℤ)-15*7= -128 by decide,neg_zsmul]
    exact ⟨12,by decide,h.neg⟩
  rw [show (9:ℤ)-15*7= -3*32 by decide,mul_zsmul]
  exact ⟨8,le_rfl,d.odd_multiple g (by decide)⟩

theorem pair_levels (g : 480<d) (a : Pole 2 ((4:ℤ) • T)) (w : Pole o (R+T))
    (f : (15:ℤ) • R=n • T) (x : n= -23 ∨ n=9) :
    ∃ i : ℕ, 8 ≤ i ∧ Pole 2 (R-T+(3:ℤ) • (T+T)) ∧ Pole i (R-T-(3:ℤ) • (T+T)) := by
  obtain ⟨i,h,k⟩ := deeper g a f x
  have q : R-(7:ℤ) • T ∈ kernel 2 g := by
    rw [show R-(7:ℤ) • T=R+T-(2:ℤ) • ((4:ℤ) • T) by abel]
    exact (kernel 2 g).sub_mem (w.kernel_two g) ((kernel 2 g).zsmul_mem (a.kernel_two g) _)
  obtain ⟨j,p⟩ := from_kernel g q (by intro y;apply k.nz;rw [y,zsmul_zero])
  have s := k.same (p.odd_multiple g (by decide))
  subst j
  have v := a.odd_multiple g (n:=3) (by decide)
  have l := v.add g p (by omega)
  rw [show (3:ℤ) • ((4:ℤ) • T)+(R-(7:ℤ) • T)=R-T+(3:ℤ) • (T+T) by abel] at l
  exact ⟨i,h,l,by rw [show R-T-(3:ℤ) • (T+T)=R-(7:ℤ) • T by abel];exact p⟩

end
end A366724.Chestnut
#print axioms A366724.Chestnut.deeper
#print axioms A366724.Chestnut.pair_levels
end

/- ChestnutRemainder -/
section
namespace A366724.Chestnut
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (Seven)

def section_test (d r k : ℤ) :=
  (9*k+522-16*d^2)*(28*d^2-783)^2-9*(5*d^3-261*r-23328)^2

def remainder (a k c : ℤ) :=
  99424*a^6 + 2452992*a^5*c + 3612672*a^5*k + 298272*a^5 - 161052672*a^4*c^2 - 111992832*a^4*c*k + 6132480*a^4*c
    + 9483264*a^4*k^2 + 9031680*a^4*k + 23622*a^4 + 2565668864*a^3*c^3 + 1271660544*a^3*c^2*k - 322105344*a^3*c^2
    - 303464448*a^3*c*k^2 - 223985664*a^3*c*k - 7948992*a^3*c + 18966528*a^3*k^2 - 3596544*a^3*k - 1499636*a^3
    - 18399756288*a^2*c^4 - 6011486208*a^2*c^3*k + 3848503296*a^2*c^3 + 3641573376*a^2*c^2*k^2 + 1907490816*a^2*c^2*k
    + 116822016*a^2*c^2 - 455196672*a^2*c*k^2 + 21434112*a^2*c*k + 7138272*a^2*c - 18924192*a^2*k^2 - 14426496*a^2*k
    - 1698713*a^2 + 61838721024*a*c^5 + 7398752256*a*c^4*k - 18399756288*a*c^4 - 19421724672*a*c^3*k^2 - 6011486208*a*c^3*k
    - 391323648*a*c^3 + 3641573376*a*c^2*k^2 + 347590656*a*c^2*k + 76320768*a*c^2 + 302787072*a*c*k^2 + 133426944*a*c*k
    + 32566188*a*c - 28407456*a*k^2 + 2693394*a*k + 1075678*a - 77519126528*c^6 + 14797504512*c^5*k + 30919360512*c^5
    + 38843449344*c^4*k^2 + 3699376128*c^4*k - 372891648*c^4 - 9710862336*c^3*k^2 - 2311077888*c^3*k - 299601920*c^3
    - 1211148288*c^2*k^2 - 144119808*c^2*k - 78872862*c^2 + 227259648*c*k^2 + 51391890*c*k - 501090*c + 21273887*k^2
    + 4052169*k - 37482398

set_option maxHeartbeats 2600000 in
theorem expand {a c r : ℤ} (h : r= -1-2*a+16*c)
    (b : u= -r+4*k) (e : d=2*r) :
    section_test d r (chord d u a)=128*remainder a k c+64*(a^2+a)+32*k^2 := by
  rw [b,e,h]
  unfold section_test chord remainder
  ring

theorem cannot {a : ℤ} (t : d%4=2) (p : allowed d a u)
    (q : d=2*j) : ¬128∣section_test d j (chord d u a)-96*(9*(28*d^2-783)^2) := by
  unfold allowed at p
  obtain ⟨c,h⟩ : ∃ c : ℤ, j= -1-2*a+16*c := ⟨(4*a+d+2)/32,by omega⟩
  obtain ⟨k,l⟩ : ∃ k : ℤ, u= -j+4*k := ⟨(2*u+d)/8,by omega⟩
  have o : Odd (28*d^2-783) := ((show Even (28:ℤ) by decide).mul_right _).sub_odd (by decide)
  have y := odd_square o
  have v : Even (a^2+a) := by
    rw [show a^2+a=a*(a+1) by ring]
    rcases Int.even_or_odd a with w|w
    · exact w.mul_right _
    exact (w.add_one).mul_left _
  rw [Int.even_iff] at v
  rw [expand h l q]
  intro z
  rcases Int.even_or_odd k with ⟨w,rfl⟩|e
  · rw [show (w+w)^2=4*w^2 by ring] at z
    omega
  have := odd_square e
  omega

end
end A366724.Chestnut
#print axioms A366724.Chestnut.expand
#print axioms A366724.Chestnut.cannot
end

/- ChestnutDeny -/
section
namespace A366724.Chestnut
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (Seven)

theorem reduce_T (g : 480<d) (q : T≠0) (t : coord T=tx d) (h : Lift (T+T) P)
    (e : d=2*j) :
    9*(28*d^2-783)^2*(k*P.v-P.u-96*P.v)=
      (section_test d j k-96*(9*(28*d^2-783)^2))*P.v := by
  have z := slope g (Lupin.section_two g q t)
  have v := reduced z
  rw [← h.top,← h.low] at v
  unfold section_test
  unfold Sorrel.mark at v
  apply mul_left_cancel₀ (show (4:ℤ)≠0 by decide)
  subst d
  linear_combination -v

theorem deny {a : ℤ} (g : 480<d) (m : d%4=2) (e : 9∣d) (p : allowed d a u)
    (q : T≠0) (t : coord T=tx d) (b : R-T≠0) (v : coord (R-T)=(chord d u a:ℚ))
    (z : chord d u a%8=7) (h : Pole o (R+T)) (f : (15:ℤ) • R=n • T)
    (x : n= -23 ∨ n=9) : False := by
  obtain ⟨i,u₀,l,y⟩ := pair_levels g (four_T g m e q t) h f x
  obtain ⟨P,w⟩ := lift g (show T+T≠0 from fun s ↦ q (real_no_two g s))
  have r := Lupin.divided g m e q t
  have j := compact g m w r b v z l y u₀
  have s : d=2*(d/2) := by omega
  apply cannot m p s
  apply (cop_odd (normal w r).1 7).dvd_of_dvd_mul_right
  rw [← reduce_T g q t w s]
  exact dvd_mul_of_dvd_right j _

end
end A366724.Chestnut
#print axioms A366724.Chestnut.reduce_T
#print axioms A366724.Chestnut.deny
end

/- ChestnutRoutes -/
section
namespace A366724.Chestnut
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
variable {i o j₁ t₁ r₁ : ℕ}
open Lupin (Seven)

def Routes (R T : (W d).Point) :=
  ∃ S : (W d).Point, Track S ∧ T=(15:ℤ) • S ∧ Whole ((15:ℤ) • S) ∧
    ((R=(-7:ℤ) • S ∧ Whole ((7:ℤ) • S) ∧ Whole ((11:ℤ) • S) ∧ Whole ((22:ℤ) • S)) ∨
      (R=(17:ℤ) • S ∧ Whole ((17:ℤ) • S)))

def Occurs (a u d : ℤ) := ∃ (g : 480<d) (z : ℤ)
    (p : (z:ℚ)^2=rhs (d:ℚ) (moved d u a:ℚ)),
    Sable.S d (Fork.M u d) (Sable.shift a u d)=d*z ∧
    coord (real_pt g p-real_pt g (fixed_on d))=(chord d u a:ℚ) ∧
    Routes (real_pt g p) (real_pt g (fixed_on d))

def Fifteenth (d : ℤ) :=
  ∃ S : (W d).Point, Track S ∧ coord ((15:ℤ) • S)=tx d ∧ Whole ((15:ℤ) • S) ∧
    ((Whole ((7:ℤ) • S) ∧ Whole ((11:ℤ) • S) ∧ Whole ((22:ℤ) • S)) ∨ Whole ((17:ℤ) • S))

theorem Occurs.image {a : ℤ} (h : Occurs a u d) : Fifteenth d := by
  obtain ⟨g,z,p,_,_,S,t,e,f,r⟩ := h
  refine ⟨S,t,by rw [← e];rfl,f,?_⟩
  exact r.imp And.right And.right

theorem either_way (g : 480<d) (f : (15:ℤ) • R=n • T) (e : n= -7 ∨ n=17)
    (r : Whole R) (t : Whole T) (u : Whole (R-T)) : Routes R T := by
  have c : IsCoprime (15:ℤ) n := by
    apply Int.isCoprime_iff_gcd_eq_one.mpr
    rcases e with rfl|rfl <;> decide
  obtain ⟨S,v,l⟩ := combine_point c f
  rw [v] at t
  rw [l] at r
  rw [l,v,sub_eq_add_neg,← sub_zsmul] at u
  have s : Track S := by
    refine ⟨Whole.of_multiple g t,?_,t.down g (by decide),t.down g (by decide)⟩
    rw [← two_zsmul]
    exact u.down g (by omega)
  refine ⟨S,s,v,t,?_⟩
  rcases e with rfl|rfl
  · exact .inl ⟨l,r.down g (by decide),u.down g (by decide),u.down g (by decide)⟩
  exact .inr ⟨l,r⟩

end
end A366724.Chestnut
#print axioms A366724.Chestnut.Occurs.image
#print axioms A366724.Chestnut.either_way
end

/- ChestnutFinal -/
section
namespace A366724.Chestnut
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem left_over {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1)
    (p₀ : 0<a) (q₀ : d%4=2) (b₀ : 9∣d) (c : ¬Seventh d) :
    Twin d ∨ Occurs a u d := by
  have d₀ : 0<d := by omega
  have m := Sable.equation f
  obtain ⟨z,b⟩ := Sable.div_d m
  obtain ⟨j,t⟩ := Hinge.surface m b d₀
  have v := positive_index (by omega) (by unfold Fork.M;positivity) m
  rw [t] at v
  let x := moved d u a
  have p : (z:ℚ)^2=rhs (d:ℚ) (x:ℚ) := by
    change z^2=rhs d x at j
    unfold rhs Hinge.a Hinge.b at j ⊢
    exact_mod_cast j
  let P := real_pt g p
  let T := real_pt g (fixed_on d)
  have n : P≠0 := Point.some_ne_zero _
  have q : T≠0 := Point.some_ne_zero _
  have e : 9*x<261-8*d^2 := by unfold J at v;unfold x moved;linarith only [v]
  have l : coord P < coord T := by
    change (x:ℚ) < ((261-8*d^2:ℤ):ℚ)/9
    rw [lt_div_iff₀ (by norm_num),mul_comm];exact_mod_cast e
  have w : coord T < 0 := by
    change ((261-8*d^2:ℤ):ℚ)/9 < 0
    rw [div_lt_iff₀ (by norm_num),zero_mul]
    exact_mod_cast (show 261-8*d^2<0 by linarith only [pow_le_pow_left₀ (by decide) g.le 2])
  have k : ht P < 3*d^2 := by
    have t := bounded g n (i:=x) (j:=1) (by decide) (by norm_num;rfl)
    linarith only [t,e,pow_le_pow_left₀ (by decide) g.le 2]
  have h : ht T ≤ 261+19*d^2 := by
    have t := bounded g q (i:=261-8*d^2) (j:=9) (by decide) (by
      rw [show ((9:ℤ):ℚ)=9 by norm_num];rfl)
    linarith only [t]
  by_cases r : Half (P-T)
  case neg => exact .inl ⟨P,T,rfl,⟨x,rfl,e⟩,k,h,Nettle.free g (l.trans w) w r⟩
  by_cases j : P∈lane T
  case neg =>
    left
    refine ⟨P,T,rfl,⟨x,rfl,e⟩,k,h,LinearIndependent.pair_iff.mpr ?_⟩
    intro m n y
    have v := Clover.outside g w j m (-n) (by rw [neg_zsmul];exact eq_neg_of_add_eq_zero_left y)
    exact ⟨v.1,neg_eq_zero.mp v.2⟩
  have z₀ : P-T≠0 := sub_ne_zero.mpr (fun j ↦ l.ne (congrArg coord j))
  have v₀ : coord (P-T)=chord d u a := by
    unfold P T
    rw [sub_eq_add_neg,real_negate]
    have nt : (-ty d)^2=rhs (d:ℚ) (tx d) := by rw [neg_sq];exact fixed_on d
    exact (real_addition g p nt l.ne).trans (line g b e)
  have h₀ := integral_preimage g z₀ r v₀
  have z := gated g h₀
  have d₁ : chord d u a%8=7 := by unfold gate at z;omega
  obtain ⟨i₁,w₁,s⟩ := fixed_sum g q₀ (classify g h₀ f) f p b l.ne
  obtain ⟨j₁,u₁,f₁⟩ := small_relation g q₀ b₀ c q rfl k.le j
  have y := four_left g q₀ b₀ q rfl (l.trans w) f₁ u₁ l.ne v₀ d₁
    (Lupin.chord_size g p₀ i f) w₁ s
  have notpair := deny g q₀ b₀ (classify g h₀ f) q rfl z₀ v₀ d₁ s f₁
  have which : j₁= -7 ∨ j₁=17 := by
    rcases y with t|t|t|t
    · exact (notpair (.inl t)).elim
    · exact .inl t
    · exact (notpair (.inr t)).elim
    exact .inr t
  exact .inr ⟨g,_,p,b,v₀,either_way g f₁ which ⟨n,x,rfl⟩
    (whole_fixed q rfl b₀) ⟨z₀,_,v₀⟩⟩

def Needed (a u d : ℤ) := Twin d ∨ (d%4=2 ∧
  (Seventh d ∨ (9∣d ∧ Fifth d ∧ Occurs a u d)))

theorem physical {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Needed a u d := by
  have g : 480<d := by simpa using (Nettle.general f i j (g:=1) (by decide) (by omega) e).1
  rcases Tamarack.physical f i j l e with t|⟨m,⟨_,v⟩|⟨h,v⟩⟩
  · exact .inl t
  · exact .inr ⟨m,.inl v⟩
  by_cases x : Seventh d
  · exact .inr ⟨m,.inl x⟩
  rcases left_over g i e f m h x with t|t
  · exact .inl t
  exact .inr ⟨m,.inr ⟨h,v,t⟩⟩

theorem all_ratios {a g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (e : Fork.AP a u v g) : Needed a (g*u) (g*v) := by
  rw [show g*(2*u+v)=2*(g*u)+g*v by ring] at l
  exact physical f (mul_pos k i) (mul_pos k j) l (Sable.rescale e)

theorem integer_case {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d) (l : 1000000 < 2*u+d)
    (e : Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    Two d ∨ (d%4=2 ∧ (Seventh d ∨ (9∣d ∧ Fifth d ∧ Fifteenth d))) := by
  have t : Fork.AP a u d 1 := by
    unfold Fork.AP
    rw [show a+1*(u+d)+1*u=a+2*u+d by ring,show a+1*(u+d)=a+u+d by ring]
    exact e
  rcases physical f i j l t with p|⟨r,v|⟨a,b,c⟩⟩
  · exact .inl p.two
  · exact .inr ⟨r,.inl v⟩
  exact .inr ⟨r,.inr ⟨a,b,c.image⟩⟩

end
end A366724.Chestnut
#print axioms A366724.Chestnut.left_over
#print axioms A366724.Chestnut.physical
#print axioms A366724.Chestnut.all_ratios
#print axioms A366724.Chestnut.integer_case
end
