import ValeContent
import ValeScalar
namespace A366724.Vale
open Elm
def Cases (g : ℕ) := g=1 ∨ g=3 ∨ g=4 ∨ g=12 ∨ g=64 ∨ g=192 ∨ g=256 ∨ g=768
instance (g : ℕ) : Decidable (Cases g) := by unfold Cases;infer_instance

def residue {R : Type} [CommRing R] (g b t v : R) :=
  t^2*(g*t-1299*v)-3765*b*t*v^2-890459*b^2*v^3

set_option maxRecDepth 12000 in
set_option maxHeartbeats 8000000 in
theorem tables : ∀ i : Fin 769, i.val ∣ 768 → ¬Cases i.val →
    2 ∣ i.val ∧ 2 ∣ 768/i.val ∧
    ∀ t v z : Fin 8, t.val%2=1 → v.val=1 →
      residue (i.val:ZMod 8) (↑(768/i.val):ZMod 8) t.val v.val ≠ (z.val:ZMod 8)^2 := by
  decide +kernel

theorem parity (P : Base) (h : 2 ∣ P.g) : P.v%8=1 := by
  have p : ¬ (2:ℤ) ∣ P.v :=
    fun k ↦ P.vunit h ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (by simpa using k))
  obtain ⟨t,u⟩ := P.square
  have f : P.v%8=(t%8)^2%8 := by rw [u,sq,sq,Int.mul_emod]
  have v : 0 ≤ t%8 := Int.emod_nonneg _ (by decide)
  have w : t%8 < 8 := Int.emod_lt_of_pos _ (by decide)
  generalize t%8=x at f v w
  have l : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 := by omega
  rcases l with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> norm_num at f <;> omega

theorem Base.choices (P : Base) : Cases P.g := by
  have h : P.g ∣ 768 := Int.ofNat_dvd.mp (by exact_mod_cast P.left)
  have m := Nat.mul_div_cancel' h
  let b := 768/P.g
  have s : (P.g:ℤ)*b=768 := by exact_mod_cast m
  by_contra k
  obtain ⟨ev,g,q⟩ := tables ⟨P.g,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) h)⟩ h k
  change 2 ∣ b at g
  change 2 ∣ P.g at ev
  obtain ⟨t,e⟩ := P.right
  obtain ⟨r,u⟩ := P.g_w
  have tp : ¬(2:ℤ) ∣ t := by
    intro a
    have j : 2*P.g ∣ P.g := by
      apply Int.dvd_gcd
      · rw [Nat.cast_mul,Nat.cast_ofNat,← s,mul_comm (2:ℤ)]
        exact mul_dvd_mul (dvd_refl _) (Int.ofNat_dvd.mpr g)
      rw [Nat.cast_mul,Nat.cast_ofNat,e,mul_comm (2:ℤ)]
      exact mul_dvd_mul (dvd_refl _) a
    exact (Nat.not_succ_le_self 1) (Nat.le_of_mul_le_mul_right
      (by simpa using Nat.le_of_dvd P.pos j : 2*P.g ≤ 1*P.g) P.pos)
  have f : residue (P.g:ℤ) b t P.v=r^2 := by
    have z : 0 < (P.g:ℤ) := by exact_mod_cast P.pos
    apply mul_left_cancel₀ (pow_ne_zero 2 z.ne')
    rw [← mul_pow,u.symm,← P.eqn]
    rw [show P.u=P.g*t-432*P.v by omega]
    unfold F residue
    have c := congrArg (fun k : ℤ ↦ -3765*k*(P.g*t)*P.v^2-890459*k^2*P.v^3) s
    linear_combination c
  let mk (n : ℤ) : Fin 8 := ⟨(n:ZMod 8).val,ZMod.val_lt _⟩
  have d := q (mk t) (mk P.v) (mk r)
  simp only [mk,ZMod.natCast_zmod_val] at d
  have a := ZMod.val_intCast (n:=8) t
  have c := ZMod.val_intCast (n:=8) P.v
  have w := parity P ev
  apply d (by omega) (by omega)
  have y := congrArg (Int.castRingHom (ZMod 8)) f
  simp only [residue,map_sub,map_mul,map_pow,map_ofNat,Int.coe_castRingHom,Int.cast_natCast] at y
  exact y

end A366724.Vale
#print axioms A366724.Vale.Base.choices
