import BriarRingData
import Mathlib.Data.Rat.Lemmas

/- BriarModel -/
section
/-! Denominator normalization of the affine cubic. -/
namespace A366724.Briar
open Elm
noncomputable section

def cubic {R : Type} [CommRing R] (x : R) := x^3-x^2-126217560*x-1043829712404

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
    apply IsCoprime.of_add_mul_right_right (z:=u^2+126217560*u*v+1043829712404*v^2)
    rw [show F u v + (u^2+126217560*u*v+1043829712404*v^2)*v=u^3 by unfold F;ring]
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
end A366724.Briar
#print axioms A366724.Briar.model
end

/- BriarHalf -/
section
namespace A366724.Briar
open Finset 
noncomputable section

open Elm
abbrev rat := lift (Int.castRingHom ℚ)

theorem translated (P : Base) : rat P.A=emb (P.v:ℚ)*alpha P.X 1 := by
  have y : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  rw [Base.A,rat,lift_alpha,emul,Base.X,Base.num]
  simp [alpha,mul_div_cancel₀ _ y]

def Scalars := ∀ P : Base, P.u%2=1 → ∃ x : ℤ, ∃ b, P.A*emb x=b^2 ∧ b ≠ 0

theorem half_root (f : Scalars) (P : Base) (o : P.u%2=1) :
    ∃ z : Elm ℚ, z^2=alpha P.X 1 := by
  obtain ⟨x,b,u,t⟩ := f P o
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

def slope (x : ℚ) := 3*x^2-2*x-126217560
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


theorem split_odd (f : Scalars) {x y : ℚ} (p : y^2=cubic x) (o : x.num%2=1) :
    ∃ X Y : ℚ, Y^2=cubic X ∧ dup x X := by
  obtain ⟨P,e,w,_⟩ := model p
  obtain ⟨z,t⟩ := half_root f P (by rwa [w])
  rw [e] at t
  exact halve t

theorem nz {x y : ℚ} (p : y^2=cubic x) : y ≠ 0 := by
  obtain ⟨P,e,_,_⟩ := model p
  have m := P.eq_X
  rw [e,← p] at m
  have v : (P.w:ℚ) ≠ 0 := by exact_mod_cast P.wp.ne'
  intro z
  rw [z,zero_pow (by decide : 2≠0),zero_mul] at m
  exact (pow_ne_zero _ v) m.symm

end
end A366724.Briar
#print axioms A366724.Briar.half_root
#print axioms A366724.Briar.halve
#print axioms A366724.Briar.split_odd
#print axioms A366724.Briar.nz
end

/- BriarEven -/
section
namespace A366724.Briar
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {x y r t : ℚ} {u v k : ℤ}

theorem odd_half (f : Scalars) {x y : ℚ} (p : y^2=cubic x) (o : x.num%2=1) :
    ∃ X Y : ℚ, Y^2=cubic X ∧ dup x X := split_odd f p o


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
end A366724.Briar
#print axioms A366724.Briar.odd_half
#print axioms A366724.Briar.Base.mod4
end

/- BriarTreble -/
section
namespace A366724.Briar
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {x y r t : ℚ} {u v k : ℤ}

section
variable {R : Type} [CommRing R]

def der (u v : R) := 3*u^2-2*u*v-126217560*v^2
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
end A366724.Briar
#print axioms A366724.Briar.cleared
#print axioms A366724.Briar.residues6
#print axioms A366724.Briar.six
end

/- BriarSwitch -/
section
namespace A366724.Briar
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {x y r t : ℚ} {u v k : ℤ}

def Last (P : Base) := P.u%8=2 ∧ P.v%8=1

theorem three_cases (P : Base) :
    P.X.num%2=1 ∨ (P.u-6*P.v)%8=0 ∨ Last P := by
  have v : P.X.num=P.u := by
    have d : P.X.num*P.v=P.u*(P.X.den:ℤ) := by
      have t := P.X.num_div_den
      conv at t => rhs; rw [Base.X,Base.num]
      exact_mod_cast (div_eq_div_iff (by exact_mod_cast P.X.den_nz)
        (by exact_mod_cast P.vp.ne')).mp t
    have x : (P.X.den:ℤ) ∣ P.v := (prim P.X).symm.dvd_of_dvd_mul_left ⟨P.u,by rw [mul_comm _ P.u];exact d⟩
    have y : P.v ∣ (P.X.den:ℤ) := P.cop.symm.dvd_of_dvd_mul_left ⟨P.X.num,by rw [mul_comm P.v];exact d.symm⟩
    have e := Int.dvd_antisymm (by exact_mod_cast P.X.den_pos.le) P.vp.le x y
    rw [e] at d
    exact mul_right_cancel₀ P.vp.ne' d
  rw [v]
  by_cases z : P.u%2=0
  · have t := den_one z
    have g := P.mod4 z
    unfold Last
    omega
  omega

def ax : ℚ := 188174522099591088810/13244930793544129
def ay : ℚ := 266023463941963453792070515488/1524314356897704008086367

theorem no_mix (a : Last P) (b : Last Q) (t : ℚ) :
    t^2 ≠ P.X+Q.X+ax-1 := by
  intro f
  let u := t.num
  let v : ℤ := t.den
  have s : (u:ℚ)/v=t := t.num_div_den
  have p : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have q : (Q.v:ℚ) ≠ 0 := by exact_mod_cast Q.vp.ne'
  have w : (v:ℚ) ≠ 0 := by unfold v;exact_mod_cast t.den_nz
  have e : u^2*(P.v*Q.v*13244930793544129)=v^2*((P.u*Q.v+Q.u*P.v)*13244930793544129+188161277168797544681*(P.v*Q.v)) := by
    rw [← s,Base.X,Base.X,Base.num,Base.num,ax] at f
    field_simp at f
    apply (Int.cast_injective (α:=ℚ))
    push_cast
    linear_combination f
  have m := congrArg (fun j : ℤ ↦ j%8) e
  change u^2*(P.v*Q.v*13244930793544129)%8=v^2*((P.u*Q.v+Q.u*P.v)*13244930793544129+188161277168797544681*(P.v*Q.v))%8 at m
  rw [Int.mul_emod,Int.mul_emod (v^2),Int.add_emod ((P.u*Q.v+Q.u*P.v)*13244930793544129),
    Int.mul_emod (P.v*Q.v),Int.mul_emod (P.u*Q.v+Q.u*P.v),
    Int.add_emod (P.u*Q.v),Int.mul_emod P.u,Int.mul_emod Q.u,Int.mul_emod 188161277168797544681,
    Int.mul_emod P.v,a.1,a.2,b.1,b.2] at m
  norm_num at m
  have g : u^2%8=5*(v^2%8)%8 := by omega
  have l : v%2=1 := by
    by_contra j
    have k : u%2=0 := by
      by_contra r
      rw [odd_square (by omega : u%2=1)] at g
      have x : v^2%8=0 ∨ v^2%8=4 := by
        have y : v%8=0 ∨ v%8=2 ∨ v%8=4 ∨ v%8=6 := by omega
        rw [pow_two,Int.mul_emod]
        rcases y with h|h|h|h <;> rw [h] <;> decide
      omega
    have co : IsCoprime u v := prim t
    have r : (2:ℤ) ∣ 1 := (co.isUnit_of_dvd' (by omega : (2:ℤ) ∣ u) (by omega)).dvd
    omega
  rw [odd_square l] at g
  have y : u%2=1 := by
    have z : u^2%2=1 := by omega
    rw [pow_two,Int.mul_emod] at z
    by_contra z'
    rw [show u%2=0 by omega] at z
    norm_num at z
  rw [odd_square y] at g
  omega

end
end A366724.Briar
#print axioms A366724.Briar.three_cases
#print axioms A366724.Briar.no_mix
end
