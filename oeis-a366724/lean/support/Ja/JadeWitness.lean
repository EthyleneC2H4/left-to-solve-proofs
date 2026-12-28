import JadeFinal

namespace A366724.Jade
open Finset 
noncomputable section

open Joint Ample
variable {x b c m g t z : ℕ}

def P (k : ℕ) : ℤ := ((k:ℤ)-1)*((k:ℤ)^3+3*k^2-10*k+72)

theorem relation (b : ℕ) : P b=24+R (b:ℤ) := by
  unfold P R
  ring

theorem real_count (h : 2 ≤ b) : ∃ w : ℕ, R (b:ℤ)=24*w := by
  have u : (24:ℤ) ∣ R (b:ℤ) := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 24).mp
    have p : ∀ t : ZMod 24, R t=0 := by decide +kernel
    unfold R
    push_cast
    exact p _
  have l : 0 ≤ R (b:ℤ) := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
    unfold R
    push_cast
    ring_nf
    positivity
  obtain ⟨m,t⟩ := u
  exact ⟨m.toNat,by omega⟩

theorem obtain_count (l : 2 ≤ b) (p : b < c) (e : 24+P c=2*P b) :
    ∃ w : ℕ, hit b c w := by
  obtain ⟨w,r⟩ := real_count l
  rw [relation,relation] at e
  exact ⟨w,l,p,r,by linarith only [r,e]⟩

def tests (b c w : ℕ) :=
  (∃ p : ℕ, p.Prime ∧ 7 ≤ p ∧ p ∣ w ∧ Odd (w.factorization p)) ∧
  (∃ p : ℕ, p.Prime ∧ (p%8=5 ∨ p%8=7) ∧ (p:ℤ) ∣ Ample.marks b c ∧
    ¬IsSquare (w:ZMod p))

theorem new_tests {w : ℕ} (h : hit b c w) : tests b c w := by
  refine ⟨prime h,?_⟩
  have a := Ample.obstruction (b:=b) (c:=c) (by exact_mod_cast h.1)
    (by have := h.1;have := h.2.1;omega) h.2.2.1 h.2.2.2
  simpa only [Int.cast_natCast] using a

end
end A366724.Jade
#print axioms A366724.Jade.relation
#print axioms A366724.Jade.real_count
#print axioms A366724.Jade.obtain_count
#print axioms A366724.Jade.new_tests

