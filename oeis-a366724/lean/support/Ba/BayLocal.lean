import BayWitness
import BayGrid

/-! Either the projected local tests exclude a representative, or an explicit product is a square. -/
namespace A366724.Bay
open A366724.Ark (Record Hits)
open Elm

def keep (g : ℕ) (a : Elm ℤ) : Bool :=
  Binary.ok g a && smallOk g a && extra g a && primes.all (passes g a)

def Kind (g i : ℕ) : Prop :=
  (g=1 ∨ g=4) ∧ (i=0 ∨ i=3) ∨ (g=24 ∨ g=48) ∧ (i=1 ∨ i=2)
instance (g i : ℕ) : Decidable (Kind g i) := by unfold Kind;infer_instance

def attest (g : ℕ) (q : Record) (w : Cert) :=
  decide (q=w.1) && decide (Kind g w.2.1) &&
    decide (fromRec q*delta w.2.1=(fromRec w.2.2)^2)

def filterRow (g : ℕ) (q : Record) :=
  if keep g (fromRec q) then proposed.any (attest g q) else true

def Tagged (g : ℕ) (a : Elm ℤ) := ∃ i, Kind g i ∧ ∃ b, a*delta i=b^2

variable {P : Base} {a : Elm ℤ}

theorem remains (u : Linked P a) (s : (P.g:ℤ) ∣ a.x-214*a.y) (t : (P.g:ℤ) ∣ a.z) :
    keep P.g a=true := by
  rw [keep,Binary.follows u s t,small_ok u,more u,goodAt u]
  rfl

theorem tagged {g : ℕ} {q : Record} (z : filterRow g q=true) (u : keep g (fromRec q)=true) :
    Tagged g (fromRec q) := by
  rw [filterRow,if_pos u,List.any_eq_true] at z
  obtain ⟨w,_,k⟩ := z
  simp only [attest,Bool.and_eq_true,decide_eq_true_eq] at k
  exact ⟨w.2.1,k.1.2,_,k.2⟩

theorem tested_row {g n : ℕ} {w : Hits} (q : Covered g n w) (v : w.all (filterRow g)=true)
    (eq : P.g=g) (i : Inside g n a.x a.y a.z) (u : Linked P a) : Tagged P.g a := by
  subst g
  have e := List.all_eq_true.mp v _ (q _ _ _ i)
  exact tagged e (remains u i.da i.dc)

end A366724.Bay
#print axioms A366724.Bay.tested_row
