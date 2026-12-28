import CedarGeometry
import CedarBisect

/- CedarEven -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {x y r t : ℚ} {u v k : ℤ}

theorem odd_half (f : Exhausted) {x y : ℚ} (p : y^2=cubic x) (o : x.num%2=1) :
    ∃ X Y : ℚ, Y^2=cubic X ∧ dup x X := split_odd (collapse f) p o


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
end A366724.Cedar
#print axioms A366724.Cedar.odd_half
#print axioms A366724.Cedar.Base.mod4
end

/- CedarTreble -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {x y r t : ℚ} {u v k : ℤ}

section
variable {R : Type} [CommRing R]

def der (u v : R) := 3*u^2-2*u*v-836102296*v^2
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
end A366724.Cedar
#print axioms A366724.Cedar.cleared
#print axioms A366724.Cedar.residues6
#print axioms A366724.Cedar.six
end

/- CedarSwitch -/
section
namespace A366724.Cedar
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

theorem no_mix (a : Last P) (b : Last Q) (t : ℚ) :
    t^2 ≠ P.X+Q.X+41289 := by
  intro f
  let u := t.num
  let v : ℤ := t.den
  have s : (u:ℚ)/v=t := t.num_div_den
  have p : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have q : (Q.v:ℚ) ≠ 0 := by exact_mod_cast Q.vp.ne'
  have w : (v:ℚ) ≠ 0 := by unfold v;exact_mod_cast t.den_nz
  have e : u^2*(P.v*Q.v)=v^2*(P.u*Q.v+Q.u*P.v+41289*(P.v*Q.v)) := by
    rw [← s,Base.X,Base.X,Base.num,Base.num] at f
    field_simp at f
    apply (Int.cast_injective (α:=ℚ))
    push_cast
    linear_combination f
  have m := congrArg (fun j : ℤ ↦ j%8) e
  change u^2*(P.v*Q.v)%8=v^2*(P.u*Q.v+Q.u*P.v+41289*(P.v*Q.v))%8 at m
  rw [Int.mul_emod,Int.mul_emod (v^2),Int.add_emod (P.u*Q.v+Q.u*P.v),
    Int.add_emod (P.u*Q.v),Int.mul_emod P.u,Int.mul_emod Q.u,Int.mul_emod 41289,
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
end A366724.Cedar
#print axioms A366724.Cedar.three_cases
#print axioms A366724.Cedar.no_mix
end
