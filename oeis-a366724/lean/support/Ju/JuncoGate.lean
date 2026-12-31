import JuncoCore
namespace A366724.Junco

def kept : Hits := [
  (20625,6073072650),
  (21520,5734816000),
  (34800,6064046496),
  (39586,8131693483),
  (42520,5465280856),
  (48385,8114073350),
  (50380,5969704000),
  (53700,6052011624),
  (58425,6049002906),
  (60545,6401876125),
  (62180,7463504500),
  (64905,9232885125)]

def Done (a b : Nat) := ∀ t, a ≤ t → t < b → job kept t = true

theorem pair {a b c : Nat} (l : Done a b) (r : Done b c) : Done a c := by
  intro t u v
  by_cases i : t < b
  · exact l t u i
  exact r t (Nat.le_of_not_lt i) v

theorem lane {a n : Nat} (l : batch kept a n = true) : Done a (a+n) := by
  induction n with
  | zero =>
    intro t u v
    exact False.elim ((Nat.not_lt_of_ge u) v)
  | succ n i =>
    simp only [batch,Bool.and_eq_true] at l
    intro t u v
    have f := Nat.le_of_lt_succ v
    by_cases e : t < a+n
    · exact i l.2 t u e
    exact (Nat.le_antisymm f (Nat.le_of_not_lt e)).symm ▸ l.1

theorem one {a : Nat} (l : job kept a = true) : Done a (a+1) := by
  intro t u v
  exact (Nat.le_antisymm (Nat.le_of_lt_succ v) u).symm ▸ l

end A366724.Junco
#print axioms A366724.Junco.pair
#print axioms A366724.Junco.lane
#print axioms A366724.Junco.one
