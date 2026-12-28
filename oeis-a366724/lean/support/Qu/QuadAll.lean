import QuadLift

namespace A366724.Planes
variable {D a b c x : ℤ} {n : ℕ}

theorem seed (p : Splits 1 D a b c) (d : (D:F) ≠ 0) : Near 1 D a b c := by
  obtain ⟨u,v,w⟩ := pivot p d
  constructor
  · change (13:ℤ) ∣ a+D
    rw [← vanished,Int.cast_add,u,neg_add_cancel]
  · change (13:ℤ) ∣ b-2*D
    rw [← vanished,Int.cast_sub,Int.cast_mul,Int.cast_ofNat,v,sub_self]
  · exact (vanished _).mp w

theorem all_powers (p : Splits 1 D a b c) (d : (D:F) ≠ 0)
    (hn : 1 ≤ n) : Near n D a b c := by
  induction n,hn using Nat.le_induction with
  | base => exact seed p d
  | succ n hn ih => exact advance p d hn ih

theorem gap (z : ∀ n : ℕ, 1 ≤ n → P n ∣ x) : x=0 := by
  by_contra no
  have h := Int.natAbs_pos.mpr no
  have w := z x.natAbs h
  have v := Int.natAbs_dvd_natAbs.mpr w
  rw [P,Int.natAbs_pow] at v
  have t : x.natAbs < (13:ℤ).natAbs^x.natAbs :=
    (Nat.lt_two_pow_self (n:=x.natAbs)).trans_le (Nat.pow_le_pow_left (by decide) _)
  exact t.not_ge (Nat.le_of_dvd h v)

theorem fixed (p : Splits 1 D a b c) (d : (D:F) ≠ 0) :
    a= -D ∧ b=2*D ∧ c=0 :=
  ⟨add_eq_zero_iff_eq_neg.mp (gap (fun _ n ↦ (all_powers p d n).hd)),
    sub_eq_zero.mp (gap (fun _ n ↦ (all_powers p d n).hv)),
    gap (fun _ n ↦ (all_powers p d n).hc)⟩

theorem diagonal_split (D : ℤ) : Splits 1 D (-D) (2*D) 0 := by
  refine ⟨⟨1,-2,1,0,0,0⟩,⟨2*D^4,-4*D^4,14*D^4,0,0,-116*D^4⟩,?_⟩
  intro x y
  simp only [sectionAt,quartic,Quad.eval]
  push_cast
  ring

theorem classification (d : (D:F) ≠ 0) :
    Splits 1 D a b c ↔ a= -D ∧ b=2*D ∧ c=0 := by
  refine ⟨fun p ↦ fixed p d,?_⟩
  rintro ⟨rfl,rfl,rfl⟩
  exact diagonal_split D

end A366724.Planes
#check @A366724.Planes.classification
#print axioms A366724.Planes.fixed
#print axioms A366724.Planes.classification
