import PeakMask

/-! Bit masks, periodic extension and lookup. -/
namespace A366724.Peak
open A366724.Ark (gathered mask entry square_bit)
variable {p b i m h t r n : ℕ}

theorem band_bit {j l k : ℕ} (hl : l < p) (hp : 0 < p)
    (e : j*form p l t k%p=r*r%p) : (band p j k t).testBit l=true := by
  apply gathered hl
  rw [Nat.testBit_shiftLeft,decide_eq_true le_rfl,Nat.sub_self,Nat.testBit_and,
    Nat.testBit_shiftRight,add_zero,e,square_bit hp r]
  rfl

theorem page_bit {j l k : ℕ} (ht : t < p) (hl : l < p)
    (e : j*form p l t k%p=r*r%p) :
    (entry p (page p j k) t).testBit l=true := by
  apply mask _ hl
  rw [Nat.testBit_shiftRight]
  apply gathered ht
  rw [Nat.testBit_shiftLeft,decide_eq_true (Nat.le_add_right _ _),Nat.add_sub_cancel_left]
  exact Bool.and_eq_true_iff.mpr ⟨rfl,band_bit hl (by omega) e⟩

end A366724.Peak
#print axioms A366724.Peak.page_bit
