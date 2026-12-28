import MirrorExact
namespace A366724.Mirror
variable {p m t : ℕ}

def unobstructed (n : ℕ) : Prop :=
  ∃ y : ZMod n, y^4-58*y^2+768*y-2247=0

theorem short_support (k : cross m t) : (m:ℤ) ∣ shortPoly t := by
  have d := (dvd_pow_self _ (by decide : 2≠0)).trans k.1
  exact (dvd_sub_left (dvd_mul_right _ _)).mp d

theorem residue (k : cross m t) (s : p ∣ m) :
    (t:ZMod p)^4-58*(t:ZMod p)^2+768*t-2247=0 := by
  have v := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr
    ((Int.ofNat_dvd.mpr s).trans (short_support k))
  unfold shortPoly at v
  push_cast at v
  exact v

theorem witness (k : cross m t) (s : p ∣ m) : unobstructed p := ⟨t,residue k s⟩

theorem check_no_root (n : ℕ) [NeZero n]
    (h : ∀ i : Fin n, (i.val:ZMod n)^4-58*(i.val:ZMod n)^2+768*i.val-2247≠0) :
    ¬ unobstructed n := by
  rintro ⟨z,e⟩
  have k := h ⟨z.val,z.val_lt⟩
  simp [e] at k

theorem large_shared (k : cross m t) (p1 : p=7 ∨ p=107) (q : p ∣ m) : p ∣ t := by
  have aux : ∀ i : Fin p, (i.val:ZMod p)^4-58*(i.val:ZMod p)^2+768*i.val-2247=0 → (i.val:ZMod p)=0 := by
    rcases p1 with (rfl|rfl) <;> decide +kernel
  let : NeZero p := ⟨by omega⟩
  rw [← ZMod.natCast_eq_zero_iff]
  have r := aux ⟨(t:ZMod p).val,(t:ZMod p).val_lt⟩
  simpa [residue k q] using r

def barred : List ℕ := [5,11,29,37,41,47,59,71,73,89,97,113,131]

set_option maxHeartbeats 1500000 in
theorem no_root (f : p ∈ barred) : ¬unobstructed p := by
  unfold barred at f
  simp only [List.mem_cons,List.not_mem_nil,or_false] at f
  rcases f with (rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl) <;>
    apply check_no_root <;> decide +kernel

theorem exclude_class (f : p ∈ barred) (s : p ∣ m) : fast m = true := by
  apply fast_iff.mpr
  exact fun k ↦ no_root f (witness k s)

end A366724.Mirror
#print axioms A366724.Mirror.large_shared
#print axioms A366724.Mirror.exclude_class
