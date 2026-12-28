import ValeBase

namespace A366724.Vale
open Elm

variable {R : Type} [CommRing R]

theorem derivative_test (u v : R) :
    589824*12695226486203577987*v^4=
    (62171766*u-14219031208716*v)*F u v+
    (-20723922*u^2+4739697793494*u*v+42980427715104*v^2)*tr (adj (alpha u v)) := by
  rw [tr2_alpha]
  unfold F
  ring

theorem mixed_test (u v : R) :
    12695226486203577987*v^2*(u+432*v)^2=
    (-20735660988*u-32149239233211*v)*F u v+
    (6911886996*u^2+10709501190741*u*v+4215815733768346224*v^2)*tr (adj (alpha u v)) := by
  rw [tr2_alpha]
  unfold F
  ring

theorem alt_norm (u v : R) : Nm (alpha u v+adj (alpha u v))=
    tr (adj (alpha u v))^2+
    F u v*(1+F u v+(3*u-3*v)^2-2*tr (adj (alpha u v))-2*(3*u-3*v)) := by
  rw [tr2_alpha,adj_alpha]
  simp only [alpha,add_def,sum,Nm,F]
  ring

variable (P : Base) {p : ℕ} [Fact p.Prime]
def Disc (p : ℕ) := (12695226486203577987:ZMod p) ≠ 0

theorem Base.derivative (d : Disc p) (g : ¬p ∣ P.g) (y : (P.w:ZMod p)=0) :
    tr (adj (alpha (P.u:ZMod p) P.v)) ≠ 0 := by
  have f : F (P.u:ZMod p) P.v=0 := by
    have t := congrArg (Int.castRingHom (ZMod p)) P.eqn
    simp only [F,map_sub,map_mul,map_pow,map_ofNat,Int.coe_castRingHom,y,zero_pow (by decide : 2≠0)] at t
    exact t
  have b : (P.v:ZMod p) ≠ 0 := by
    intro k
    have n := P.nonvanish k
    simp [F,k,n] at f
  intro e
  have z := derivative_test (P.u:ZMod p) P.v
  have t := mixed_test (P.u:ZMod p) P.v
  rw [f,e,mul_zero,mul_zero,add_zero] at z t
  have w : (768:ZMod p)=0 := by
    apply eq_zero_of_pow_eq_zero (n:=2)
    have l := (mul_eq_zero.mp z).resolve_right (pow_ne_zero _ b)
    rw [show (768:ZMod p)^2=589824 by ring]
    exact (mul_eq_zero.mp l).resolve_right d
  have a : ((P.u:ZMod p)+432*P.v)=0 :=
    eq_zero_of_pow_eq_zero ((mul_eq_zero.mp t).resolve_left (mul_ne_zero d (pow_ne_zero _ b)))
  apply g
  apply Int.dvd_gcd
  · exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp (by push_cast;exact w)
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp (by push_cast;exact a)

theorem Base.nonsingular (d : Disc p) (g : ¬p ∣ P.g) :
    ((Nm P.A:ℤ):ZMod p) ≠ 0 ∨ ((Nm P.alt:ℤ):ZMod p) ≠ 0 := by
  by_cases h : (P.w:ZMod p)=0
  · right
    have z := P.derivative d g h
    change (Int.castRingHom (ZMod p)) (Nm P.alt) ≠ 0
    rw [← lift_Nm,Base.alt,Base.A,map_add,map_add,lift_adj,lift_alpha,lift_emb,
      map_mul,map_ofNat]
    simp only [Int.coe_castRingHom,h,mul_zero,map_zero,add_zero,alt_norm]
    have k : F (P.u:ZMod p) P.v=0 := by
      have t := congrArg (Int.castRingHom (ZMod p)) P.eqn
      simp only [F,map_sub,map_mul,map_pow,map_ofNat,Int.coe_castRingHom,h,zero_pow (by decide : 2≠0)] at t
      exact t
    rw [k,zero_mul,add_zero]
    exact pow_ne_zero _ z
  left
  rw [P.norm_A,Int.cast_pow]
  exact pow_ne_zero _ h

end A366724.Vale
#print axioms A366724.Vale.Base.nonsingular
