import OrbitFilter
namespace A366724.Bay.Orbit
open MW

def Broad (p : ℕ) (l : Table) (goal : ℤ → Prop)
    (C : ZMod p → ZMod p → Prop) : Prop :=
  ∀ a b : Fin p, let x := (a.val:ZMod p); let m := (b.val:ZMod p)
  let j := 3*x^2+26*x*m+61*m^2-29
  x^3-47*x*m^2-144*m^3-29*x+192=0 → C m j →
    ∀ i : Fin l.length, Consistent p l i.val x m → goal i.val

instance (p : ℕ) (l : Table) (g : ℤ → Prop) (C : ZMod p → ZMod p → Prop)
    [DecidablePred g] [DecidableRel C] : Decidable (Broad p l g C) := by
  unfold Broad Consistent
  infer_instance

variable {p : ℕ} [Fact p.Prime] {x m i j t : ℤ} {l : Table}
variable {goal : ℤ → Prop} {C : ZMod p → ZMod p → Prop}

theorem loose (s : Broad p l goal C) (r : Ready p l t) (e : plane x m=0) (u : 6 ≤ m)
    (w : point e u=word i j)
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
  unfold J at c
  push_cast at c
  have h := congrArg (Int.castRingHom (ZMod p)) e
  simp only [plane,map_mul,map_add,map_sub,map_pow,map_zero,map_ofNat,Int.coe_castRingHom] at h
  have g := y h c ⟨_,q⟩
  have k : ((idx l.length a:ℕ):ℤ)=a%l.length :=
    Int.toNat_of_nonneg (Int.emod_nonneg _ n.ne')
  dsimp only at g
  rw [k] at g
  exact g b

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.loose
