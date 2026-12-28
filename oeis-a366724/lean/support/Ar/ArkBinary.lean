import ArkScalar
import ArkBits

namespace A366724.Ark
open Elm

def res512 (i : ℕ) := (i^3+(512-1)*i^2+(512-148296%512)*i+(512-736919604%512))%512

set_option maxHeartbeats 3000000 in
set_option maxRecDepth 4000 in
theorem square512 : ∀ i : Fin 512, i.val%2=0 →
    (squares 512).testBit (res512 i.val)=true → i.val%32=18 := by decide +kernel

theorem formula512 (i : ℕ) :
    (res512 i:ZMod 512)=F (i:ZMod 512) 1 := by
  have a : 148296%512=328 := by decide
  have b : 736919604%512=52 := by decide
  rw [res512,a,b,ZMod.natCast_mod]
  push_cast
  unfold F
  have e : (511:ZMod 512)= -1 := by decide
  have w : (184:ZMod 512)= -148296 := by decide
  have y : (460:ZMod 512)= -736919604 := by decide
  rw [e,w,y]
  ring

theorem even_norm {x y : ZMod 512} (k : x.val%2=0)
    (h : F x 1=y^2) : x.val%32=18 := by
  have e := formula512 x.val
  rw [ZMod.natCast_zmod_val,h,sq] at e
  have u := congrArg ZMod.val e
  rw [ZMod.val_natCast,Nat.mod_eq_of_lt (show res512 x.val<512 from Nat.mod_lt _ (by decide)),
    ZMod.val_mul] at u
  exact square512 ⟨_,x.val_lt⟩ k (by dsimp;rw [u];exact square_bit (by decide) _)

theorem cop2 (a : ℤ) (h : (a:ZMod 2) ≠ 0) : IsCoprime a 2 := by
  have e : ¬(2:ℤ) ∣ a := fun u ↦ h ((ZMod.intCast_zmod_eq_zero_iff_dvd a 2).mpr (by simpa using u))
  refine ⟨1,-(a/2),?_⟩
  omega

theorem solve512 (P : Base) (d : 2 ∣ P.g) : (32:ℤ) ∣ P.u-18*P.v := by
  have f := P.vunit d
  have t : IsCoprime P.v 512 := by
    rw [show (512:ℤ)=2^9 by decide]
    exact (cop2 P.v f).pow_right
  obtain ⟨k,z,q⟩ := t
  have j : (P.v:ZMod 512)*k=1 := by
    have b := congrArg (Int.castRingHom (ZMod 512)) q
    simp only [map_add,map_mul,map_ofNat,map_one,Int.coe_castRingHom] at b
    rw [show (512:ZMod 512)=0 by decide,mul_zero,add_zero,mul_comm] at b
    exact b
  obtain ⟨m,s⟩ := P.square
  have e : F ((P.u:ZMod 512)*k) 1=((P.w:ZMod 512)*k^2*m)^2 := by
    have h := P.eqn
    have b : F (P.u:ZMod 512) P.v=(P.w:ZMod 512)^2 := by
      have a := congrArg (Int.castRingHom (ZMod 512)) h
      simp only [F,map_sub,map_mul,map_pow,map_ofNat,Int.coe_castRingHom] at a
      exact a
    rw [← j,mul_pow,mul_pow,show (m:ZMod 512)^2=P.v by rw [s,Int.cast_pow]]
    calc
      _ = F (P.u:ZMod 512) P.v*(k:ZMod 512)^3 := by unfold F;ring
      _ = _ := by rw [b];linear_combination -(P.w:ZMod 512)^2*(k:ZMod 512)^3*j
  let i := ((P.u:ZMod 512)*k).val
  have a : (512:ℤ) ∣ P.u*k-i := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 512).mp
    rw [Int.cast_sub,Int.cast_mul,Int.cast_natCast,ZMod.natCast_zmod_val,sub_self]
  have u := (Int.ofNat_dvd.mpr d).trans P.right
  have ke := dvd_mul_of_dvd_left (show (2:ℤ) ∣ P.u by omega) k
  have y : i%32=18 := even_norm (by change i%2=0;omega) e
  have u1 : (32:ℤ) ∣ (i:ℤ)-18 := by omega
  have u2 : (32:ℤ) ∣ P.u*k-18 := by omega
  have v1 := dvd_mul_of_dvd_left u2 P.v
  have v2 : (32:ℤ) ∣ k*P.v-1 := by omega
  rw [show P.u-18*P.v=(P.u*k-18)*P.v-P.u*(k*P.v-1) by ring]
  exact dvd_sub v1 (dvd_mul_of_dvd_right v2 _)

end A366724.Ark
#print axioms A366724.Ark.solve512
