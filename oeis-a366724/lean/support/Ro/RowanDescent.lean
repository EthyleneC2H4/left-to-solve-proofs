import RowanLedger
import HazelScreen
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Tactic.Abel
import Mathlib.Data.Rat.Lemmas

/- RowanModel -/
section
/-! Denominator normalization of the affine cubic. -/
namespace A366724.Rowan
open Elm
noncomputable section

def cubic {R : Type} [CommRing R] (x : R) := x^3-x^2-52075000*x-101963027924

def Base.num (P : Base) := P.u
def Base.X (P : Base) : ℚ := (P.num:ℚ)/P.v

theorem homogeneous {u v : ℤ} (h : 0 < v) :
    cubic (((u:ℤ):ℚ)/v)*(v:ℚ)^3=(F u v:ℤ) := by
  have a : (v:ℚ) ≠ 0 := by exact_mod_cast h.ne'
  unfold cubic F
  push_cast
  field_simp

theorem Base.eq_X (P : Base) : cubic P.X*(P.v:ℚ)^3=(P.w:ℚ)^2 := by
  unfold X num
  rw [homogeneous P.vp,P.eqn,Int.cast_pow]

theorem prim (x : ℚ) : IsCoprime x.num (x.den:ℤ) := by
  rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast]
  exact x.reduced

theorem den_square {u v r s : ℤ} (vp : 0 < v) (c : IsCoprime u v)
    (t : IsCoprime r s) (eq : s^2*F u v = v^3*r^2) :
    F u v=r^2 ∧ ∃ z : ℤ, v=z^2 := by
  have a : IsCoprime v (F u v) := by
    apply IsCoprime.of_add_mul_right_right (z:=u^2+52075000*u*v+101963027924*v^2)
    rw [show F u v + (u^2+52075000*u*v+101963027924*v^2)*v=u^3 by unfold F;ring]
    exact c.symm.pow_right
  have u1 : v^3 ∣ s^2 := a.pow_left.dvd_of_dvd_mul_right ⟨_,eq⟩
  have u2 : s^2 ∣ v^3 := t.symm.pow_left.pow_right.dvd_of_dvd_mul_right ⟨_,eq.symm⟩
  have r1 := Int.dvd_antisymm (by positivity) (sq_nonneg _) u1 u2
  rw [← r1] at eq
  have z : v ∣ s := (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
    ((pow_dvd_pow _ (by decide : 2 ≤ 3)).trans u1)
  obtain ⟨k,rfl⟩ := z
  refine ⟨mul_left_cancel₀ (pow_ne_zero _ vp.ne') eq,k,?_⟩
  apply mul_left_cancel₀ (pow_ne_zero 2 vp.ne')
  linear_combination r1

theorem model {x y : ℚ} (t : y^2=cubic x) : ∃ P : Base, P.X=x ∧ P.u=x.num ∧ P.v=x.den := by
  let u := x.num
  let v : ℤ := x.den
  have h : 0 < v := by unfold v;exact_mod_cast x.den_pos
  have e : (u:ℚ)/v=x := x.num_div_den
  let r := y.num
  let s : ℤ := y.den
  have b : (r:ℚ)/(s:ℚ)=y := y.num_div_den
  have q : s^2*F u v=v^3*r^2 := by
    have i := homogeneous (u:=u) h
    rw [e,← t,← b] at i
    have sn : (s:ℚ) ≠ 0 := by unfold s;exact_mod_cast y.den_nz
    have j : (s:ℚ)^2*(F u v:ℤ)=(v:ℚ)^3*(r:ℚ)^2 := by rw [← i];field_simp
    exact_mod_cast j
  obtain ⟨f,k⟩ := den_square h (prim x) (prim y) q
  change F u v=r^2 at f
  have ne : r ≠ 0 := by
    intro z
    have g := vanishing (a:=alpha u v) (by rw [Nm_alpha,f,z];ring)
    have a := congrArg Elm.y g
    change -v=0 at a
    omega
  exact ⟨⟨u,v,|r|,h,abs_pos.mpr ne,prim x,k,by rw [f,sq_abs]⟩,e,rfl,rfl⟩

end
end A366724.Rowan
#print axioms A366724.Rowan.model
end

/- RowanHalf -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
abbrev rat := lift (Int.castRingHom ℚ)

theorem translated (P : Base) : rat P.A=emb (P.v:ℚ)*alpha P.X 1 := by
  have y : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  rw [Base.A,rat,lift_alpha,emul,Base.X,Base.num]
  simp [alpha,mul_div_cancel₀ _ y]

theorem half_root (P : Base) {x : ℤ} {b : Elm ℤ} (u : P.A*emb x=b^2) (t : b ≠ 0) :
    ∃ z : Elm ℚ, z^2=alpha P.X 1 := by
  obtain ⟨n,hn,e⟩ := norm_square u t
  rw [Nm_emb] at e
  have z : (x:ℚ)^3=(n:ℚ)^2 := by rw [_root_.sq (n:ℚ)];exact_mod_cast e
  have w : x ≠ 0 := by intro h;rw [h,map_zero,mul_zero] at u;exact t (by
    apply vanishing
    apply eq_zero_of_pow_eq_zero (n:=2)
    rw [← Nm_square,← u];simp [Nm,zero_def])
  have xq : (x:ℚ) ≠ 0 := by exact_mod_cast w
  obtain ⟨k,v⟩ := P.square
  have y : (k:ℚ) ≠ 0 := by
    have t : k ≠ 0 := by intro z;rw [z] at v;have := P.vp;nlinarith
    exact_mod_cast t
  have vp : (P.v:ℚ)=(k:ℚ)^2 := by exact_mod_cast v
  have nn : (n:ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  refine ⟨rat b*emb ((x:ℚ)/(n*k)),?_⟩
  rw [mul_pow,← map_pow,← u,map_mul,translated,← map_pow]
  have hb : rat (emb x)=emb (x:ℚ) := by simp [rat]
  rw [hb]
  have s : emb (P.v:ℚ)*emb (x:ℚ)*emb (((x:ℚ)/(n*k))^2)=1 := by
    rw [← map_mul,← map_mul,vp]
    have g : (k:ℚ)^2*x*((x:ℚ)/(n*k))^2=1 := by
      field_simp
      linear_combination z
    rw [g,map_one]
  linear_combination alpha P.X (1:ℚ)*s

def slope (x : ℚ) := 3*x^2-2*x-52075000
def dup (x y : ℚ) := 4*cubic y*(x+2*y-1)=slope y^2

theorem halve {x : ℚ} {z : Elm ℚ} (h : z^2=alpha x 1) :
    ∃ X Y : ℚ, Y^2=cubic X ∧ dup x X := by
  let s := tr z
  let t := tr (adj z)
  let r := Nm z
  have a : s^2-2*t=3*x-1 := by
    unfold s t
    rw [← tr_square,h,tr_alpha]
  have b : t^2-2*s*r=slope x := by
    unfold s t r slope
    rw [← tr2_square,h,tr2_alpha]
    ring
  have c : r^2=cubic x := by
    unfold r cubic
    rw [← Nm_square,h,Nm_alpha,F]
    ring
  have d : (s*t-r)^2=cubic (x+t) := by
    unfold slope at b
    unfold cubic at c ⊢
    linear_combination t^2*a+t*b+c
  have y : slope (x+t)=2*s*(s*t-r) := by
    unfold slope at b ⊢
    linear_combination -2*t*a - b
  refine ⟨x+t,s*t-r,d,?_⟩
  rw [dup,← d,y]
  linear_combination -4*(s*t-r)^2*a


theorem nz {x y : ℚ} (p : y^2=cubic x) : y ≠ 0 := by
  obtain ⟨P,e,_,_⟩ := model p
  have m := P.eq_X
  rw [e,← p] at m
  have v : (P.w:ℚ) ≠ 0 := by exact_mod_cast P.wp.ne'
  intro z
  rw [z,zero_pow (by decide : 2≠0),zero_mul] at m
  exact (pow_ne_zero _ v) m.symm

end
end A366724.Rowan
#print axioms A366724.Rowan.half_root
#print axioms A366724.Rowan.halve
#print axioms A366724.Rowan.nz
end

/- RowanEven -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {x y r t : ℚ} {u v k : ℤ}

theorem odd_square {t : ℤ} (o : t%2=1) : t^2%8=1 := by
  have s : t%8=1 ∨ t%8=3 ∨ t%8=5 ∨ t%8=7 := by omega
  rw [pow_two,Int.mul_emod]
  rcases s with h|h|h|h <;> rw [h] <;> decide

theorem den_odd (p : P.u%2=0) : P.v%2=1 := by
  by_contra z
  have k := P.nonvanish (p:=2) ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr (by norm_num;omega))
  exact k ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr (by norm_num;omega))

theorem den_one (p : P.u%2=0) : P.v%8=1 := by
  have o := den_odd p
  obtain ⟨m,e⟩ := P.square
  rw [e,pow_two,Int.mul_emod] at o
  rw [e]
  exact odd_square (by by_contra l;rw [show m%2=0 by omega] at o;norm_num at o)

theorem Base.mod4 (p : P.u%2=0) : (P.u-2*P.v)%4=0 := by
  have o := den_one p
  by_contra s
  let i := P.u/4
  let j := P.v/8
  have h : P.u=4*i := by unfold i;omega
  have e : P.v=8*j+1 := by unfold j;omega
  have t : P.w^2%16=12 := by
    rw [← P.eqn,h,e]
    unfold F
    ring_nf
    omega
  have b : ∀ m : Fin 16, (m.val:ℤ)^2%16 ≠ 12 := by decide +kernel
  apply b ⟨(P.w%16).toNat,by omega⟩
  rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (by decide)),pow_two,← Int.mul_emod,← pow_two]
  exact t

end
end A366724.Rowan
#print axioms A366724.Rowan.Base.mod4
end

/- RowanTreble -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {x y r t : ℚ} {u v k : ℤ}

section
variable {R : Type} [CommRing R]

def der (u v : R) := 3*u^2-2*u*v-52075000*v^2
def psi (u v : R) := (12*u-4*v)*F u v-der u v^2
def phi (u v : R) := u*psi u v^2-8*F u v*(der u v*psi u v-8*F u v^2)
end

def Tripled (x r : ℚ) := phi x 1=psi x 1^2*r

theorem der_clear (P : Base) : der P.X 1*(P.v:ℚ)^2=(der P.u P.v:ℤ) := by
  have q : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  unfold der Base.X Base.num
  push_cast
  field_simp

theorem clear_F (P : Base) : F P.X 1*(P.v:ℚ)^3=(F P.u P.v:ℤ) := by
  have t := homogeneous (u:=P.u) P.vp
  rw [show F P.X 1=cubic P.X by unfold F cubic;ring]
  exact t

theorem psi_clear (P : Base) : psi P.X 1*(P.v:ℚ)^4=(psi P.u P.v:ℤ) := by
  have m : P.X*(P.v:ℚ)=P.u := div_mul_cancel₀ _ (by exact_mod_cast P.vp.ne')
  rw [psi,psi]
  simp only [Int.cast_sub,Int.cast_mul,Int.cast_ofNat,Int.cast_pow]
  rw [← der_clear P,← clear_F P]
  linear_combination 12*(P.v:ℚ)^3*F P.X 1*m

theorem phi_clear (P : Base) : phi P.X 1*(P.v:ℚ)^9=(phi P.u P.v:ℤ) := by
  have m : P.X*(P.v:ℚ)=P.u := div_mul_cancel₀ _ (by exact_mod_cast P.vp.ne')
  rw [phi,phi]
  simp only [Int.cast_sub,Int.cast_mul,Int.cast_ofNat,Int.cast_pow]
  rw [← der_clear P,← clear_F P,← psi_clear P]
  linear_combination (P.v:ℚ)^8*psi P.X 1^2*m

theorem cleared (h : Tripled P.X r) :
    phi P.u P.v*r.den=P.v*psi P.u P.v^2*r.num := by
  have m : r*r.den=r.num := by
    exact ((div_eq_iff (show (r.den:ℚ) ≠ 0 by exact_mod_cast r.den_nz)).mp r.num_div_den).symm
  have v : (↑(phi P.u P.v):ℚ)*r.den=P.v*(↑(psi P.u P.v):ℚ)^2*r.num := by
    rw [← phi_clear P,← psi_clear P,← m]
    unfold Tripled at h
    rw [h]
    ring
  exact_mod_cast v

set_option maxHeartbeats 1800000 in
theorem residues6 (k v : ℤ) :
    512 ∣ psi (6*v+8*k) v ∧
    ∃ z : ℤ, phi (6*v+8*k) v=262144*(2*z+v^9) := by
  unfold phi psi der F
  constructor
  · ring_nf
    omega
  ring_nf
  refine ⟨(phi (6*v+8*k) v/262144-v^9)/2,?_⟩
  unfold phi psi der F
  ring_nf
  omega

theorem six (p : (P.u-6*P.v)%8=0) (f : Tripled P.X r) : r.num%2=1 := by
  by_contra e
  have z : r.num%2=0 := by omega
  have l : (r.den:ℤ)%2=1 := by
    by_contra! u
    have t := (prim r).isUnit_of_dvd' (x:=2) (by omega) (by omega)
    have j : (2:ℤ) ∣ 1 := t.dvd
    omega
  have m : P.u%2=0 := by omega
  have o := den_odd m
  obtain ⟨k,b⟩ : ∃ k, P.u=6*P.v+8*k := ⟨(P.u-6*P.v)/8,by omega⟩
  obtain ⟨⟨d,g⟩,j,w⟩ := residues6 k P.v
  have q := cleared f
  rw [b,g,w] at q
  have t : (2*j+P.v^9)*(r.den:ℤ)=P.v*d^2*r.num := by
    apply mul_left_cancel₀ (by decide : (262144:ℤ) ≠ 0)
    linear_combination q
  have x := congrArg (Int.castRingHom (ZMod 2)) t
  have p₁ : (P.v:ZMod 2)=1 := by
    apply sub_eq_zero.mp
    rw [← Int.cast_one (R:=ZMod 2),← Int.cast_sub,ZMod.intCast_zmod_eq_zero_iff_dvd]
    omega
  have q₁ : ((r.den:ℤ):ZMod 2)=1 := by
    apply sub_eq_zero.mp
    rw [← Int.cast_one (R:=ZMod 2),← Int.cast_sub,ZMod.intCast_zmod_eq_zero_iff_dvd]
    omega
  have r₁ : (r.num:ZMod 2)=0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr (by omega)
  simp only [Int.coe_castRingHom,Int.cast_mul,Int.cast_add,Int.cast_pow,p₁,q₁,r₁,Int.cast_ofNat,
    show (2:ZMod 2)=0 by decide,zero_mul,zero_add,one_pow,mul_one,mul_zero] at x
  exact one_ne_zero x

end
end A366724.Rowan
#print axioms A366724.Rowan.cleared
#print axioms A366724.Rowan.residues6
#print axioms A366724.Rowan.six
end

/- RowanCurve -/
section
namespace A366724.Rowan.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

def W : Affine ℚ := ⟨0,-1,0,-52075000,-101963027924⟩

variable {x y z t : ℚ}
theorem on_iff (x y : ℚ) : W.Equation x y ↔ y^2=cubic x := by
  rw [equation_iff]
  norm_num [W,cubic,sub_eq_add_neg]

theorem different (h : y^2=cubic x) : y ≠ -y :=
  fun e ↦ nz h (by linarith only [e])

theorem smooth (h : y^2=cubic x) : W.Nonsingular x y := by
  rw [nonsingular_iff,on_iff]
  exact ⟨h,Or.inr (by simpa [W] using different h)⟩

def pt (h : y^2=cubic x) : W.Point := .some x y (smooth h)

def coord : W.Point → ℚ
  | .zero => 0
  | .some u _ _ => u

theorem hx (f : y^2=cubic x) : x ≠ 0 := by
  intro e
  rw [e] at f
  have v := sq_nonneg y
  rw [f] at v
  norm_num [cubic] at v

theorem neg (x y : ℚ) : W.negY x y= -y := by simp [negY,W]

theorem negate (p : y^2=cubic x) : -pt p=pt (show (-y)^2=cubic x by rwa [neg_sq]) := by
  rw [pt,Point.neg_some,pt,Point.some.injEq]
  exact ⟨rfl,neg x y⟩

theorem coord_neg (R : W.Point) : coord (-R)=coord R := by
  cases R with
  | zero => rfl
  | some _ _ h => rw [Point.neg_some]; rfl

theorem same {A B : W.Point} (h : coord A=coord B) : A=B ∨ A= -B := by
  cases A with
  | zero =>
    cases B with
    | zero => exact .inl rfl
    | some x y f => exact (hx ((on_iff x y).mp f.1) h.symm).elim
  | some x y f =>
    cases B with
    | zero => exact (hx ((on_iff x y).mp f.1) h).elim
    | some z t g => exact Point.X_eq_iff.mp h

theorem add_x (x z l : ℚ) : W.addX x z l=l^2-x-z+1 := by
  simp [addX,W]
  ring

def step (x y z t : ℚ) := ((y-t)/(x-z))^2-x-z+1

theorem addition (p : y^2=cubic x) (q : t^2=cubic z) (e : x ≠ z) :
    coord (pt p+pt q)=step x y z t := by
  rw [pt,pt,Point.add_of_X_ne e,coord,add_x,slope_of_X_ne e]
  rfl

theorem twice (p : y^2=cubic x) : dup (coord (pt p+pt p)) x := by
  have h : y ≠ W.negY x y := by rw [neg];exact different p
  rw [pt,Point.add_self_of_Y_ne h,coord,add_x,slope_of_Y_ne rfl h,neg,dup,← p]
  have u := Rowan.nz p
  simp only [W,Rowan.slope,zero_mul,sub_zero]
  rw [show y- -y=2*y by ring]
  field_simp
  ring

theorem no_two {A : W.Point} (e : A+A=0) : A=0 := by
  cases A with
  | zero => rfl
  | some x y h =>
    have n : y ≠ W.negY x y := by rw [neg];exact different ((on_iff x y).mp h.1)
    rw [Point.add_self_of_Y_ne n] at e
    exact (Point.some_ne_zero _ e).elim

theorem double {A : W.Point} (q : t^2=cubic z) (e : dup (coord A) z) :
    ∃ B : W.Point, coord B=z ∧ A=B+B := by
  have d := twice q
  rw [dup,← q] at d e
  have nz := Rowan.nz q
  have f : coord A=coord (pt q+pt q) :=
    by linarith only [mul_left_cancel₀ (by positivity : 4*t^2 ≠ 0) (e.trans d.symm)]
  rcases same f with v|v
  · exact ⟨pt q,rfl,v⟩
  exact ⟨-pt q,coord_neg _,by rw [v,neg_add]⟩


end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.double
#print axioms A366724.Rowan.MW.no_two
end

/- RowanTriple -/
section
namespace A366724.Rowan.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

set_option maxHeartbeats 6500000 in
theorem safe5 : ∀ i j : Fin 5, psi (i.val:ZMod 5) (j.val:ZMod 5)=0 →
    (i.val:ZMod 5)=0 ∧ (j.val:ZMod 5)=0 := by decide +kernel

theorem safe (p : y^2=cubic x) : psi x 1 ≠ 0 := by
  obtain ⟨P,rfl,_,_⟩ := model p
  intro h
  have l := psi_clear P
  rw [h,zero_mul] at l
  have m : psi P.u P.v=0 := by exact_mod_cast l.symm
  have t := congrArg (Int.castRingHom (ZMod 5)) m
  simp only [psi,Elm.F,der,map_sub,map_mul,map_ofNat,map_pow,map_zero,
    Int.coe_castRingHom] at t
  have q := safe5 ⟨_,(P.u:ZMod 5).val_lt⟩ ⟨_,(P.v:ZMod 5).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at q
  let _ : Fact (Nat.Prime 5) := ⟨by decide⟩
  exact P.nonvanish (p:=5) (q t).2 (q t).1

theorem tangent (p : y^2=cubic x) (a : m*(2*y)=der x 1) (b : z=m^2-x-x+1) :
    (x-z)*(4*y^2)=psi x 1 := by
  have f : Elm.F x 1=y^2 := by rw [p];unfold Elm.F cubic;ring
  rw [psi,f,← a,b]
  ring

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.safe5
#print axioms A366724.Rowan.MW.safe
#print axioms A366724.Rowan.MW.tangent
end

/- RowanChord -/
section
namespace A366724.Rowan.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

theorem chord_law (p : y^2=cubic x) (a : m*(2*y)=der x 1)
    (b : z=m^2-x-x+1) (d : t=m*(x-z)-y) (e : x ≠ z) :
    Tripled x (step x y z t) := by
  have f : Elm.F x 1=y^2 := by rw [p];unfold Elm.F cubic;ring
  have h := tangent p a b
  have q : ((y-t)/(x-z))*psi x 1=8*y^3-m*psi x 1 := by
    rw [← h,d]
    field_simp
    ring
  unfold Tripled step
  rw [phi,f,← a]
  have g := congrArg (fun v : ℚ ↦ v^2) q
  change ((y-t)/(x-z)*psi x 1)^2=(8*y^3-m*psi x 1)^2 at g
  linear_combination -g+(psi x 1)^2*b

theorem affine_three (p : y^2=cubic x) :
    pt p+(pt p+pt p) ≠ 0 ∧ Tripled x (coord (pt p+(pt p+pt p))) := by
  let m := W.slope x x y y
  let z := W.addX x x m
  let t := W.addY x x y m
  have n : y ≠ W.negY x y := by rw [neg];exact different p
  have a : m*(2*y)=der x 1 := by
    unfold m
    rw [slope_of_Y_ne rfl n,neg,show y- -y=2*y by ring,
      div_mul_cancel₀ _ (by have := Rowan.nz p;positivity)]
    simp [W,der]
    ring
  have b : z=m^2-x-x+1 := add_x _ _ _
  have d : t=m*(x-z)-y := by
    unfold t z
    rw [addY,neg,negAddY]
    ring
  have e : x ≠ z := by
    intro h
    have g := tangent p a b
    rw [← h,sub_self,zero_mul] at g
    exact safe p g.symm
  change x ≠ W.addX x x (W.slope x x y y) at e
  unfold pt
  rw [Point.add_self_of_Y_ne n,Point.add_of_X_ne e]
  refine ⟨Point.some_ne_zero _,?_⟩
  rw [coord,add_x,slope_of_X_ne e]
  exact chord_law p a b d e

theorem no_three (h : R+(R+R)=0) : R=0 := by
  cases R with
  | zero => rfl
  | some x y p => exact ((affine_three ((on_iff x y).mp p.1)).1 h).elim

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.chord_law
#print axioms A366724.Rowan.MW.affine_three
#print axioms A366724.Rowan.MW.no_three
end

/- RowanPoints -/
section
namespace A366724.Rowan.MW
open Finset 
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
open Elm
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}
def EvenPt (R : W.Point) := ∃ S, R=S+S

theorem zero_even : EvenPt 0 := ⟨0,by abel⟩

theorem affine (h : R ≠ 0) : ∃ x y : ℚ, ∃ f : y^2=cubic x, R=pt f := by
  cases R with
  | zero => exact (h rfl).elim
  | some x y u => exact ⟨x,y,(on_iff x y).mp u.1,rfl⟩

theorem different_X (p : y^2=cubic x) (q : t^2=cubic z) (e : x ≠ z) :
    pt p+pt q ≠ 0 := by
  rw [pt,pt,Point.add_of_X_ne e]
  exact Point.some_ne_zero _


def ax : ℚ := 10438
def ay : ℚ := 701148
def bx : ℚ := -1271842370/299209
def by' : ℚ := 33768888902148/163667323

theorem first : ay^2=cubic ax := by norm_num [ax,ay,cubic]
theorem second : (by')^2=cubic bx := by norm_num [bx,by',cubic]

def A : W.Point := pt first
def B : W.Point := pt second

theorem area (p : y^2=cubic x) (q : t^2=cubic z) (e : x ≠ z)
    (v : m*(x-z)=y-t) : m*(2*y-m*(x-z))=x^2+x*z+z^2-x-z-52075000 := by
  have u : 2*y-m*(x-z)=y+t := by linarith only [v]
  rw [u]
  apply mul_right_cancel₀ (sub_ne_zero.mpr e)
  unfold cubic at p q
  linear_combination (y+t)*v+p-q

theorem chord_ring (p : y^2=cubic x) (q : t^2=cubic z) (e : x ≠ z) :
    ∃ c : Elm ℚ, alpha x 1 * alpha z 1 * alpha (step x y z t) 1=c^2 := by
  let l := (y-t)/(x-z)
  have r := area (m:=l) p q e (div_mul_cancel₀ _ (sub_ne_zero.mpr e))
  have w : step x y z t=l^2-x-z+1 := rfl
  refine ⟨⟨y-l*x,l,0⟩,?_⟩
  rw [w,pow_two (⟨y-l*x,l,0⟩ : Elm ℚ)]
  unfold cubic at p
  apply Elm.ext <;> simp only [alpha,Elm.mul_def,Elm.prod]
  · linear_combination x*r-p
  · linear_combination -r
  ring

theorem half_if (p : y^2=cubic x) {c : Elm ℚ} (f : c^2=alpha x 1) :
    EvenPt (pt p) := by
  obtain ⟨u,v,q,k⟩ := halve f
  obtain ⟨b,_,e⟩ := double (A:=pt p) q k
  exact ⟨b,e⟩

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.first
#print axioms A366724.Rowan.MW.second
#print axioms A366724.Rowan.MW.area
#print axioms A366724.Rowan.MW.chord_ring
#print axioms A366724.Rowan.MW.half_if
end

/- RowanShift -/
section
namespace A366724.Rowan.MW
open Finset 
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
open Elm
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

theorem adjust {b : Elm ℤ} {k : ℤ} (h : P.A*(emb (k^2)*origin)=b^2)
    (n : b≠0) : ∃ a : Elm ℚ, a^2=alpha P.X 1*alpha ax 1 := by
  have e : k≠0 := by
    intro f
    rw [f,zero_pow (by decide : 2 ≠ 0),map_zero,zero_mul,mul_zero] at h
    apply n
    apply vanishing
    apply eq_zero_of_pow_eq_zero (n:=2)
    rw [← Nm_square,← h];simp [Nm,zero_def]
  obtain ⟨j,q⟩ := P.square
  have w : (k:ℚ) ≠ 0 := by exact_mod_cast e
  have y : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have v : (P.v:ℚ)=(j:ℚ)^2 := by exact_mod_cast q
  have i : (j:ℚ)≠0 := by intro e;rw [v,e] at y;norm_num at y
  have r : rat origin=alpha ax 1 := by simp [rat,origin,ax]
  have b₁ : rat (emb (k^2))=emb ((k:ℚ)^2) := by simp [rat]
  refine ⟨rat b*emb (1/((j:ℚ)*k)),?_⟩
  rw [mul_pow,← map_pow,← h,map_mul,map_mul,translated,b₁,r,← map_pow]
  have s : emb (P.v:ℚ)*emb ((k:ℚ)^2)*emb ((1/((j:ℚ)*k))^2)=1 := by
    rw [← map_mul,← map_mul,v]
    rw [show (j:ℚ)^2*k^2*(1/((j:ℚ)*k))^2=1 by field_simp,map_one]
  linear_combination alpha P.X (1:ℚ)*alpha ax 1*s

theorem undo {d r c x' : Elm ℚ} (n : Nm d≠0) (a : r^2=d) (k : d*c=x' ^ 2) :
    ∃ z, z^2=c := by
  let s := adj d*emb (Nm d)⁻¹
  have u : d*s=1 := by
    rw [show s=adj d*emb (Nm d)⁻¹ by rfl,← mul_assoc,mul_adj,← map_mul,mul_inv_cancel₀ n,map_one]
  exact ⟨x'*r*s,by rw [mul_pow,mul_pow,a,← k,show d*c*d*s^2=(d*s)^2*c by ring,u,one_pow,one_mul]⟩

def Good (R : W.Point) := EvenPt R ∨ EvenPt (R+A)

theorem via_A (p : y^2=cubic x) {c : Elm ℚ} (h : c^2=alpha x 1*alpha ax 1) :
    EvenPt (pt p+A) := by
  by_cases f : x=ax
  · have a : coord (pt p)=coord A := f
    rcases same a with e|e
    · exact ⟨A,by rw [e]⟩
    rw [e,neg_add_cancel]
    exact zero_even
  have n : Nm (alpha x 1*alpha ax 1)≠0 := by
    rw [Nm_mul,Nm_alpha,Nm_alpha]
    have u : F x 1=y^2 := by rw [p];unfold F cubic;ring
    have v : F ax 1=ay^2 := by rw [first];unfold F cubic;ring
    rw [u,v]
    exact mul_ne_zero (pow_ne_zero _ (Rowan.nz p)) (pow_ne_zero _ (Rowan.nz first))
  obtain ⟨a,k⟩ := chord_ring p first f
  obtain ⟨m,u⟩ := undo n h k
  have eq : coord (pt p+A)=step x y ax ay := addition p first f
  have ne : pt p+A≠0 := different_X p first f
  obtain ⟨z,t,q,e⟩ := affine ne
  rw [e]
  rw [e] at eq
  change z=_ at eq
  rw [← eq] at u
  exact half_if q u

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.adjust
#print axioms A366724.Rowan.MW.undo
#print axioms A366724.Rowan.MW.via_A
end

/- RowanSide -/
section
namespace A366724.Rowan.MW
open Finset 
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
open Elm
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

theorem band (e : Sky) (p : y^2=cubic x) :
    e.x < (x:ℝ) ∧ (e.z < (x:ℝ) ∨ (x:ℝ)<e.y) := by
  obtain ⟨P,rfl,_,_⟩ := model p
  obtain ⟨a,b⟩ := e.signs P
  have v : (0:ℝ) < P.v := by exact_mod_cast P.vp
  simp only [Sky.image_A] at a b
  unfold Base.X Base.num
  push_cast
  refine ⟨(lt_div_iff₀ v).mpr (sub_pos.mp a),?_⟩
  rcases b with b|b
  · exact Or.inl ((lt_div_iff₀ v).mpr (sub_pos.mp b.2))
  exact Or.inr ((div_lt_iff₀ v).mpr (sub_neg.mp b.1))

theorem interval (p : y^2=cubic x) : -5898 < x ∧ (8046 < x ∨ x < -2148) := by
  obtain ⟨e⟩ := exists_sky
  obtain ⟨t,j⟩ := band e p
  refine ⟨by exact_mod_cast (show (-5898:ℝ)<x by linarith only [e.xl,t]),?_⟩
  rcases j with a|a
  · exact Or.inl (by exact_mod_cast (show (8046:ℝ)<x by linarith only [e.zl,a]))
  exact Or.inr (by exact_mod_cast (show (x:ℝ)< -2148 by linarith only [e.yu,a]))

theorem located (e : Sky) (p : y^2=cubic x) (h : 0<x) : e.z<(x:ℝ) := by
  rcases (band e p).2 with a|a
  · exact a
  have b : (0:ℝ)<x := by exact_mod_cast h
  linarith only [a,b,e.yu]

theorem secant (e : Sky) (p : y^2=cubic x) (q : t^2=cubic z) (v : x≠z) :
    0 ≤ ((x:ℝ)-e.z)*((z:ℝ)-e.z)*((step x y z t:ℝ)-e.z) := by
  let l := (y-t)/(x-z)
  have r := area (m:=l) p q v (div_mul_cancel₀ _ (sub_ne_zero.mpr v))
  have w : step x y z t=l^2-x-z+1 := rfl
  have a := congrArg (fun t : ℚ ↦ (t:ℝ)) r
  have b := congrArg (fun t : ℚ ↦ (t:ℝ)) p
  have c := e.ze
  unfold cubic at b
  unfold Elm.F at c
  rw [w]
  push_cast at a b ⊢
  apply le_of_le_of_eq (sq_nonneg ((y:ℝ)+l*(e.z-x)))
  linear_combination (e.z-x)*a+b+c

theorem stays (p : y^2=cubic x) (q : t^2=cubic z) (v : x ≠ z)
    (h : (0<x ∧ 0<z) ∨ (x<0 ∧ z<0)) : 0 < coord (pt p+pt q) := by
  obtain ⟨e⟩ := exists_sky
  have b : 0<e.z := by linarith only [e.zl]
  have r : 0 < ((x:ℝ)-e.z)*((z:ℝ)-e.z) := by
    rcases h with h|h
    · exact mul_pos (sub_pos.mpr (located e p h.1)) (sub_pos.mpr (located e q h.2))
    exact mul_pos_of_neg_of_neg (sub_neg.mpr (lt_trans (by exact_mod_cast h.1) b))
      (sub_neg.mpr (lt_trans (by exact_mod_cast h.2) b))
  rw [addition p q v]
  exact_mod_cast lt_of_lt_of_le b (sub_nonneg.mp (nonneg_of_mul_nonneg_right (secant e p q v) r))

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.band
#print axioms A366724.Rowan.MW.interval
#print axioms A366724.Rowan.MW.secant
#print axioms A366724.Rowan.MW.stays
end

/- RowanSquare -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {a b d : Elm ℤ} {x y z t : ℚ}

def G {R : Type} [CommRing R] (u v : R) :=
    u^4+104150000*u^2*v^2+815704223392*u*v^3+2711397772888304*v^4

theorem der2 {R : Type} [CommRing R] (u v : R) :
    der u v^2=G u v+4*F u v*(2*u-v) := by
  unfold der G F
  ring

theorem pos_g (x : ℚ) : 0 < G x 1 := by
  unfold G
  linarith only [sq_nonneg (x^2),sq_nonneg (104150000*x+407852111696)]

theorem double_pos (h : y^2=cubic x) (e : dup z x) : 0<z := by
  have s : z*(4*cubic x)=G x 1 := by
    unfold dup slope cubic at e
    unfold cubic G
    linear_combination e
  apply pos_of_mul_pos_left (s.symm ▸ pos_g x)
  rw [← h]
  positivity

end
end A366724.Rowan
#print axioms A366724.Rowan.der2
#print axioms A366724.Rowan.pos_g
#print axioms A366724.Rowan.double_pos
end

/- RowanPositive -/
section
namespace A366724.Rowan.MW
open Finset 
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
open Elm
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

theorem three_pos (p : y^2=cubic x) (u : 0<x) :
    0 < coord (pt p+(pt p+pt p)) := by
  obtain ⟨z,t,f,e⟩ := affine (R:=pt p+pt p) (fun h ↦ Point.some_ne_zero _ (no_two h))
  have v := double_pos p (twice p)
  rw [e] at v
  change 0 < z at v
  have r : x ≠ z := by
    intro b
    have f₀ : coord (pt p)=coord (pt f) := b
    rcases same f₀ with s|s
    · have d : pt p=0 := by
        apply add_left_cancel (a:=pt p)
        rw [add_zero,e,← s]
      exact Point.some_ne_zero _ d
    have t : pt p+pt f=0 := by rw [s,neg_add_cancel]
    exact (affine_three p).1 (by rw [e];exact t)
  rw [e]
  exact stays p f r (.inl ⟨u,v⟩)

theorem odds (w : Classes) (p : y^2=cubic x) (u : 0<x) (e : x.num%2=1) :
    Good (pt p) := by
  obtain ⟨P,rfl,r,_⟩ := model p
  have a : 0 < P.u := by
    have v : (0:ℚ) < P.v := by exact_mod_cast P.vp
    have i : (0:ℚ)<P.u := by simpa only [zero_mul,Base.num] using (lt_div_iff₀ v).mp u
    exact_mod_cast i
  obtain ⟨b,k,s⟩ := w P (by rwa [r]) a
  rcases s with ⟨z,t⟩|⟨j,t⟩
  · obtain ⟨c,f⟩ := half_root P t k
    exact Or.inl (half_if p f)
  obtain ⟨c,f⟩ := adjust t k
  exact Or.inr (via_A p f)

theorem of_three (h : Good (R+(R+R))) : Good R := by
  rcases h with ⟨S,e⟩|⟨S,e⟩
  · left
    refine ⟨S-R,?_⟩
    rw [show S-R+(S-R)=S+S-(R+R) by abel,← e]
    abel
  right
  refine ⟨S-R,?_⟩
  rw [show S-R+(S-R)=S+S-(R+R) by abel,← e]
  abel

theorem positive (w : Classes) (t' : Hazel.Exhausted) (p : y^2=cubic x) (u : 0<x) :
    Good (pt p) := by
  obtain ⟨P,rfl,r,g⟩ := model p
  have a : 0 < P.u := by
    have v : (0:ℚ) < P.v := by exact_mod_cast P.vp
    have i : (0:ℚ)<P.u := by simpa only [zero_mul,Base.num] using (lt_div_iff₀ v).mp u
    exact_mod_cast i
  by_cases f : P.u%2=1
  · exact odds w p u (by rwa [← r])
  have h : P.u%2=0 := by omega
  have l := Base.mod4 h
  have j := den_one h
  by_cases q : (P.u-2*P.v)%8=0
  · obtain ⟨b,k,_,t⟩ := Hazel.collapse t' (P:=P) ⟨q,j⟩ a
    obtain ⟨c,s⟩ := half_root P t k
    exact Or.inl (half_if p s)
  have z : (P.u-6*P.v)%8=0 := by omega
  obtain ⟨n,b⟩ := affine_three p
  have v := three_pos p u
  have o := six z b
  apply of_three
  obtain ⟨x,y,f,e⟩ := affine n
  rw [e] at v o ⊢
  exact odds w f v o

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.three_pos
#print axioms A366724.Rowan.MW.odds
#print axioms A366724.Rowan.MW.of_three
#print axioms A366724.Rowan.MW.positive
end

/- RowanClasses -/
section
namespace A366724.Rowan.MW
open Finset 
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
open Elm
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def Four (R : W.Point) := Good R ∨ Good (R+B)

theorem four (w : Classes) (f : Hazel.Exhausted) (R : W.Point) : Four R := by
  by_cases t : R=0
  · exact .inl (.inl (by rw [t];exact zero_even))
  obtain ⟨x,y,p,rfl⟩ := affine t
  rcases lt_or_gt_of_ne (hx p) with u|u
  · right
    by_cases d : x=bx
    · left
      have g : coord (pt p)=coord B := d
      rcases same g with r|r
      · exact ⟨B,by rw [r]⟩
      rw [r,neg_add_cancel]
      exact zero_even
    have k : bx < 0 := by norm_num [bx]
    have a : 0<coord (pt p+B) := stays p second d (.inr ⟨u,k⟩)
    obtain ⟨z,s,q,e⟩ := affine (different_X p second d)
    change pt p+B=pt q at e
    rw [e] at a ⊢
    exact positive w f q a
  exact Or.inl (positive w f p u)

theorem first_coord : coord A=10438 := rfl
theorem second_coord : coord B= -1271842370/299209 := rfl
theorem joint_coord : coord (A+B)= -27259478439/5396329 := by
  have e : ax ≠ bx := by norm_num [ax,bx]
  rw [A,B,addition first second e]
  norm_num [step,ax,ay,bx,by']

theorem seats (w : Classes) (f : Hazel.Exhausted) (R : W.Point) :
    EvenPt R ∨ EvenPt (R+A) ∨ EvenPt (R+B) ∨ EvenPt (R+(A+B)) := by
  rcases four w f R with (g|g)|(g|g)
  · exact .inl g
  · exact .inr (.inl g)
  · exact .inr (.inr (.inl g))
  right;right;right
  rwa [show R+(A+B)=R+B+A by abel]

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.four
#print axioms A366724.Rowan.MW.first_coord
#print axioms A366724.Rowan.MW.second_coord
#print axioms A366724.Rowan.MW.joint_coord
#print axioms A366724.Rowan.MW.seats
end
