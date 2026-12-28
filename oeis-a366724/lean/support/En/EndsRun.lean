import EndsBase
namespace A366724.LastFour
variable {i j a b c n r : ℕ}

theorem every_spec {f : ℕ → Bool} (w : every f n=true) (h : i < n) :
    f i=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [every,Bool.and_eq_true] at w
    rcases Nat.lt_succ_iff.mp h |>.eq_or_lt with t|t
    · exact t.symm ▸ w.1
    exact ih w.2 t

def Safe (a b : ℕ) : Prop := ∀ r, a ≤ r → r < b → check r=true

theorem glue (x : Safe a b) (y : Safe b c) : Safe a c := by
  intro r h g
  rcases lt_or_ge r b with u|u
  · exact x r h u
  exact y r u g

theorem section_ok (h : block a n=true) : Safe a (a+n) := by
  intro r l u
  have e := every_spec (i:=r-a) h (by omega)
  rwa [Nat.add_sub_of_le l] at e

end A366724.LastFour
#print axioms A366724.LastFour.glue
#print axioms A366724.LastFour.section_ok
