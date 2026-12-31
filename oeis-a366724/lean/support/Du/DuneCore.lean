import JuncoRejected
import Mathlib.NumberTheory.LucasPrimality

/- DuneZero -/
section
namespace A366724.Dune
open Finset 
noncomputable section

variable {a b c d e u v w q k l m i j t : ℤ} {x y z s : ℚ}

def Checked := Junco.Done 54 110064

theorem rootV (f : Checked) (h : Fen.Origin (-1) Fen.X7 Fen.Y7 u v w) (r : v=q^2) :
    ∃ b k l m i j : ℤ, Fen.Frame (-1) Fen.X7 Fen.Y7 u v w b (4*k-1) (4*l) (16*m) ∧
      j ≠ 0 ∧ Fen.V v b k l m i j=0 := by
  obtain ⟨x,e⟩ := Fen.has_root
  obtain ⟨b,k,l,m,i,j,d,a,g,_⟩ := Fen.narrow e h ⟨q,r⟩
  have y : Fen.Live (Fen.U v b k l m i j) (Fen.V v b k l m i j) :=
    d.reduced.soluble (d.sol h.co r) a
  have n : Fen.V v b k l m i j=0 := by
    by_contra p
    obtain ⟨t,z,h₁,h₂,h₃⟩ := Junco.list_has f ⟨x,e,g⟩ p y
    exact Junco.rejected h₁ (by rwa [← h₂,← h₃])
  refine ⟨b,k,l,m,i,j,d,?_,n⟩
  intro z
  obtain ⟨r,s,u⟩ := a
  simp only [z,zero_mul,sub_zero] at u
  have s : i≠0 := by intro p;simp [p] at u
  simp [Fen.V,z,h.pos.ne',s] at n

def raw (u v w t j : ℤ) :=
  t^4-2*(3*u-v)*t^2*j^2+8*w*t*j^3+(v^2+2*u*v-3*u^2+4*836102296*v^2)*j^4

theorem raw_root
    (d : Fen.Frame (-1) Fen.X7 Fen.Y7 u v w b (4*k-1) (4*l) (16*m))
    (y : Fen.V v b k l m i j=0) : raw u v w (2*v*i+b*j) j = 0 := by
  have c : Fen.lead v b k=(u:ℝ) := by
    rw [d.base];unfold Fen.lead;push_cast;rfl
  have h : Fen.aux v b k l=(w:ℝ) := by
    have e := congrArg (Int.cast (R:=ℝ)) d.val
    push_cast at e
    unfold Fen.aux
    linarith only [e]
  have o : Fen.V (v:ℝ) b k l m i j=0 := by
    unfold Fen.V at *
    exact_mod_cast y
  have z := Fen.raw_V v b k l m i j
  rw [d.reduced.real_compatible.1,c,h,o,mul_zero] at z
  unfold Fen.X7 Fen.rawV at z
  push_cast at z
  unfold raw
  apply Int.cast_injective (α:=ℝ)
  push_cast
  linear_combination -z

end
end A366724.Dune
#print axioms A366724.Dune.rootV
#print axioms A366724.Dune.raw_root
end

/- DuneModel -/
section
namespace A366724.Dune
open Finset 
noncomputable section

/- Normalization is adapted from the local RowanModel. -/
def F (u v : ℤ) := u^3-u^2*v-836102296*u*v^2-724549367621780*v^3
def der (u v : ℤ) := 3*u^2-2*u*v-836102296*v^2
def G {R : Type} [CommRing R] (u v : R) :=
  u^4+1672204592*u^2*v^2+5796394940974240*u*v^3+696168851905984496*v^4

structure Base where
  u : ℤ
  v : ℤ
  w : ℤ
  vp : 0 < v
  wp : 0 < w
  cop : IsCoprime u v
  square : ∃ q : ℤ, v=q^2
  eqn : F u v=w^2

theorem Base.origin (P : Base) :
    Fen.Origin (-1) Fen.X7 Fen.Y7 P.u P.v P.w := by
  refine ⟨P.vp,P.cop.symm,?_⟩
  rw [← P.eqn]
  unfold F Fen.cubic Fen.X7 Fen.Y7
  ring

def cubic {R : Type} [CommRing R] (x : R) := x^3-x^2-836102296*x-724549367621780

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
    apply IsCoprime.of_add_mul_right_right (z:=u^2+836102296*u*v+724549367621780*v^2)
    rw [show F u v + (u^2+836102296*u*v+724549367621780*v^2)*v=u^3 by unfold F;ring]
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
  have g : Fen.Origin (-1) Fen.X7 Fen.Y7 u v r := by
    refine ⟨h,(prim x).symm,?_⟩
    rw [← f]
    unfold Fen.cubic Fen.X7 Fen.Y7 F
    ring
  exact ⟨⟨u,v,|r|,h,abs_pos.mpr (Fen.nontorsion g),prim x,k,by rw [f,sq_abs]⟩,e,rfl,rfl⟩

theorem Base.lower (P : Base) : 92918*P.v < P.u := by
  obtain ⟨r,i⟩ := Fen.has_root
  have t := Fen.above_int i P.origin
  have h := mul_le_mul_of_nonneg_right i.left (Int.cast_nonneg (R:=ℝ) P.vp.le)
  exact_mod_cast lt_of_le_of_lt h (sub_pos.mp t)

end
end A366724.Dune
#print axioms A366724.Dune.Base.origin
#print axioms A366724.Dune.den_square
#print axioms A366724.Dune.model
#print axioms A366724.Dune.Base.lower
end

/- DuneHalve -/
section
namespace A366724.Dune
open Finset 
noncomputable section

variable {a b c d e u v w q k l m i j t : ℤ} {x y z s : ℚ}

def poly (x y s : ℚ) :=
  s^4-2*(3*x-1)*s^2+8*y*s+(1+2*x-3*x^2+4*836102296)

def dup (x z : ℚ) := 4*cubic z*x=G z 1

theorem halve (p : y^2=cubic x) (d : poly x y s=0) :
    ∃ z t : ℚ, t^2=cubic z ∧ dup x z := by
  let z := (s^2+1-x)/2
  let t := y+s*(z-x)
  have q : t^2=cubic z := by
    unfold poly at d
    unfold t z cubic
    unfold cubic at p
    linear_combination p+((s^2+1-x)/2-x)/4*d
  have r : 2*t*s=3*z^2-2*z-836102296 := by
    unfold poly at d
    unfold t z
    linear_combination d/4
  have i : G z 1 = (3*z^2-2*z-836102296)^2-4*cubic z*(2*z-1) := by
    unfold G cubic
    ring
  refine ⟨z,t,q,?_⟩
  rw [dup,i,← r,← q]
  unfold z
  ring

theorem root_poly (hq : q≠0) (hj : j≠0) (e : raw u (q^2) w t j=0) :
    poly ((u:ℚ)/(q:ℚ)^2) ((w:ℚ)/(q:ℚ)^3) ((t:ℚ)/((q:ℚ)*j))=0 := by
  have a : (q:ℚ)≠0 := by exact_mod_cast hq
  have b : (j:ℚ)≠0 := by exact_mod_cast hj
  have p := congrArg (Int.cast (R:=ℚ)) e
  unfold raw at p
  push_cast at p
  unfold poly
  field_simp
  linear_combination p

theorem half_coord (f : Checked) (P : Base) : ∃ Q : Base, dup P.X Q.X := by
  obtain ⟨q,r⟩ := P.square
  have n : q ≠ 0 := by have := P.vp;intro h;rw [h] at r;norm_num at r;omega
  obtain ⟨b,k,l,m,i,j,e,t,v⟩ := rootV f P.origin r
  have w := raw_root e v
  generalize 2*P.v*i+b*j=z at w
  rw [r] at w
  have d := root_poly n t w
  have u : P.X=(P.u:ℚ)/(q:ℚ)^2 := by rw [Base.X,Base.num,r,Int.cast_pow]
  rw [← u] at d
  have x : (P.w/(q:ℚ)^3)^2=cubic P.X := by
    have a := P.eq_X
    rw [r,Int.cast_pow] at a
    have q₀ : (q:ℚ)≠0 := by exact_mod_cast n
    field_simp
    linear_combination -a
  obtain ⟨r,y,s,h⟩ := halve x d
  obtain ⟨Q,v,_,_⟩ := model s
  exact ⟨Q,by rwa [v]⟩

end
end A366724.Dune
#print axioms A366724.Dune.halve
#print axioms A366724.Dune.root_poly
#print axioms A366724.Dune.half_coord
end

/- DuneDouble -/
section
namespace A366724.Dune
open Finset 
noncomputable section

def Double (P Q : Base) :=
  4*F Q.u Q.v*Q.v*P.num=G Q.num Q.v*P.v

theorem clear_dup {P Q : Base} (h : dup P.X Q.X) : Double P Q := by
  have a : 4*cubic Q.X*P.X=G Q.X 1 := h
  have j : G Q.X 1*(Q.v:ℚ)^4=(G Q.num Q.v:ℤ) := by
    have v : (Q.v:ℚ) ≠ 0 := by exact_mod_cast Q.vp.ne'
    unfold Base.X G
    push_cast
    field_simp
  have t : 4*(F Q.u Q.v:ℤ)*(Q.v:ℚ)*P.X=(G Q.num Q.v:ℤ) := by
    rw [← j,← a,Q.eqn,Int.cast_pow,← Q.eq_X]
    ring
  have v : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  rw [Base.X,← mul_div_assoc,div_eq_iff v] at t
  unfold Double
  exact_mod_cast t

end
end A366724.Dune
#print axioms A366724.Dune.clear_dup
end
