import HorizStrip

namespace A366724.Horizontal

def tighten (q : Sector) (i s : ℤ) (r : Range) : Cells → Range
  | [] => r
  | (j,v)::xs =>
    let z := if i < j then bump q r i s j v else if j < i then bump q r j v i s else r
    tighten q i s z xs

def retain (r : Range) := decide (r.l ≤ r.h)

variable {k d A B i s t : ℤ} {q : Sector} {r : Range} {l : Cells}

theorem tight (p : Within q k d) (h : allows r (theta B d))
    (a : evaluate k d A B i s t) (z : ∀ y ∈ l, ∃ t, evaluate k d A B y.1 y.2 t) :
    allows (tighten q i s r l) (theta B d) := by
  induction l generalizing r with
  | nil => exact h
  | cons b l ih =>
    obtain ⟨j,v⟩ := b
    obtain ⟨u,e⟩ := z (j,v) (by simp)
    change evaluate k d A B j v u at e
    have pr : ∀ y ∈ l, ∃ t, evaluate k d A B y.1 y.2 t :=
      fun y w ↦ z _ (List.mem_cons_of_mem _ w)
    rw [tighten]
    split
    · exact ih (bump_ok p h a e (by omega)) pr
    split
    · exact ih (bump_ok p h e a (by omega)) pr
    exact ih h pr

end A366724.Horizontal
#print axioms A366724.Horizontal.tight
