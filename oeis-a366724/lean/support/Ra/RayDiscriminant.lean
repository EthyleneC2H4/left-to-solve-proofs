import RaySlope
namespace A366724.Pencil
variable {t : ℚ}

def homogeneous {R : Type} [CommRing R] (x y : R) :=
  2304*(x^2-12*y^2)^3+224443*(x+4*y)^2*y^4

theorem local19 : ∀ i j : Fin 19,
    homogeneous (i.val:ZMod 19) j.val=0 → i.val=0 ∧ j.val=0 := by decide +kernel

theorem residue {x y : ℤ} (e : homogeneous x y=0) : 19 ∣ x ∧ 19 ∣ y := by
  let u := (x:ZMod 19)
  let v := (y:ZMod 19)
  have f := congrArg (fun i : ℤ ↦ (i:ZMod 19)) e
  unfold homogeneous at f
  push_cast at f
  have g := local19 ⟨u.val,ZMod.val_lt _⟩ ⟨v.val,ZMod.val_lt _⟩
  dsimp only at g
  rw [ZMod.natCast_zmod_val,ZMod.natCast_zmod_val] at g
  obtain ⟨a,b⟩ := g f
  have k := ZMod.natCast_zmod_val u
  have j := ZMod.natCast_zmod_val v
  rw [a,Nat.cast_zero] at k
  rw [b,Nat.cast_zero] at j
  exact ⟨(ZMod.intCast_zmod_eq_zero_iff_dvd x 19).mp k.symm,
    (ZMod.intCast_zmod_eq_zero_iff_dvd y 19).mp j.symm⟩

theorem finite (t : ℚ) : 2304*A t^3+224443*B t^2 ≠ 0 := by
  intro h
  have f : homogeneous t.num (t.den:ℤ)=0 := by
    apply Int.cast_injective (α:=ℚ)
    have k : (t.num:ℚ)=t*t.den :=
      (div_eq_iff (show (t.den:ℚ)≠0 by exact_mod_cast t.den_nz)).mp t.num_div_den
    unfold homogeneous
    unfold A B at h
    push_cast
    rw [k]
    linear_combination (t.den:ℚ)^6*h
  obtain ⟨u,v⟩ := residue f
  have l : 19 ∣ t.num.natAbs := Int.natAbs_dvd_natAbs.mpr u
  have r : 19 ∣ t.den := Int.ofNat_dvd.mp v
  exact (by decide : (19:ℕ) ≠ 1) ((t.reduced.of_dvd_left l).eq_one_of_dvd r)

theorem infinity (hp : 0 < t) : 0 < A t^3+108*B t^2 := by
  rw [show A t^3+108*B t^2=t^2*((t^2-18)^2+216)+864*t by unfold A B;ring]
  positivity

end A366724.Pencil
#print axioms A366724.Pencil.finite
#print axioms A366724.Pencil.infinity
