import JointLift
namespace A366724.Joint

abbrev Z := ZMod 961

set_option maxRecDepth 6000 in
set_option maxHeartbeats 4000000 in
theorem simple : ∀ i : Fin 961, (i.val:Z)^31=((i.val%31:ℕ):Z)^31 := by decide +kernel

theorem compress (z : Z) : ∃ i : Fin 31, z^31=(i.val:Z)^31 := by
  refine ⟨⟨z.val%31,by omega⟩,?_⟩
  have h := simple ⟨_,z.val_lt⟩
  rwa [ZMod.natCast_zmod_val] at h

def test31 (x y : Z) :=
  relation x y=0 → ∀ t : Fin 961, chord (t.val:Z) x=y →
    quartic ((t.val:Z)+x) ≠ 2*quartic ((t.val:Z)-x)

instance (x y : Z) : Decidable (test31 x y) := by unfold test31;infer_instance

set_option maxRecDepth 9000 in
set_option maxHeartbeats 12000000 in
theorem impossible : ∀ a b : Fin 31, test31 ((a.val:Z)^31) (48*(b.val:Z)^31) :=
  by decide +kernel

theorem special : ¬Extended 31 1 := by
  rintro ⟨a,b,t,e,h⟩
  have d := Joint.reduce 961 e h
  norm_num at d h e
  obtain ⟨i,u⟩ := compress (a:Z)
  obtain ⟨j,v⟩ := compress (b:Z)
  have g := impossible i j
  rw [← u,← v] at g
  have f := g d ⟨_,(t:Z).val_lt⟩
  rw [ZMod.natCast_zmod_val] at f
  unfold pair quartic at e
  unfold chord slope at h
  have r := congrArg (Int.castRingHom Z) h
  have s := congrArg (Int.castRingHom Z) e
  simp only [map_add,map_sub,map_mul,map_pow,map_ofNat,Int.coe_castRingHom,
    Int.cast_natCast] at r s
  exact f r.symm s

end A366724.Joint
#print axioms A366724.Joint.special

