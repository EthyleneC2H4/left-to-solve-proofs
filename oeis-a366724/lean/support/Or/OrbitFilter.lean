import OrbitParity
import OrbitTables
namespace A366724.Bay.Orbit
open MW

def Tests (p : ℕ) (l : Table) (goal : ℤ → Prop)
    (C : ZMod p → ZMod p → Prop) : Prop :=
  ∀ a b : Fin p, let x := (a.val:ZMod p); let m := (b.val:ZMod p)
  let j := 3*x^2+26*x*m+61*m^2-29
  m ≠ 0 → x^3-47*x*m^2-144*m^3-29*x+192=0 → j ≠ 0 → C m j →
    ∀ i : Fin l.length, Consistent p l i.val x m → goal i.val

instance (p : ℕ) (l : Table) (g : ℤ → Prop) (C : ZMod p → ZMod p → Prop)
    [DecidablePred g] [DecidableRel C] : Decidable (Tests p l g C) := by
  unfold Tests Consistent
  infer_instance

variable {p : ℕ} [Fact p.Prime] {x m i j t : ℤ} {l : Table}
variable {goal : ℤ → Prop} {C : ZMod p → ZMod p → Prop}

theorem sieve (s : Tests p l goal C) (r : Ready p l t) (e : plane x m=0) (u : 6 ≤ m)
    (w : point e u=word i j) (v : ¬(p:ℤ) ∣ m) (z : ¬(p:ℤ) ∣ J x m)
    (c : C m (J x m)) : goal ((i+t*j)%l.length) := by
  have f := both r e u w
  let a := i+t*j
  have n : 0 < (l.length:ℤ) := by exact_mod_cast r.2.2.2.2.1.1
  have q : idx l.length a < l.length := by
    have k := Int.emod_lt_of_pos a n
    unfold idx
    omega
  have b : Consistent p l (a%l.length) x m := by
    simp only [Consistent,vec,idx,Int.emod_emod,Int.emod_add_emod]
    exact f
  have y := s ⟨_,(x:ZMod p).val_lt⟩ ⟨_,(m:ZMod p).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at y
  have v' := mt (ZMod.intCast_zmod_eq_zero_iff_dvd m p).mp v
  have z' := mt (ZMod.intCast_zmod_eq_zero_iff_dvd (J x m) p).mp z
  unfold J at c z'
  push_cast at c z'
  have h := congrArg (Int.castRingHom (ZMod p)) e
  simp only [plane,map_mul,map_add,map_sub,map_pow,map_zero,map_ofNat,Int.coe_castRingHom] at h
  have g := y v' h z' c ⟨_,q⟩
  have k : ((idx l.length a:ℕ):ℤ)=a%l.length :=
    Int.toNat_of_nonneg (Int.emod_nonneg _ n.ne')
  dsimp only at g
  rw [k] at g
  exact g b

def power (p r n : ℕ) (m : ZMod p) : Prop := ∃ i : Fin p, m=r*(i.val:ZMod p)^n
instance (p r n : ℕ) (m : ZMod p) : Decidable (power p r n m) := by unfold power;infer_instance

theorem is_power {r n : ℕ} {a b : ℤ} (h : a=r*b^n) : power p r n a := by
  refine ⟨⟨_,(b:ZMod p).val_lt⟩,?_⟩
  rw [h,Int.cast_mul,Int.cast_pow,Int.cast_natCast,ZMod.natCast_zmod_val]

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.sieve
