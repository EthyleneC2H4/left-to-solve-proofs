import FreshTest
namespace A366724.Fresh

variable {f c l t n b : ℕ}

def OK (f c l n : ℕ) := ∀ i, l ≤ i → i < l+n → row 210 f c i=true

theorem of_sheet (h : sheet 210 f c l n=true) : OK f c l n := fun _ a b ↦ each h a b

theorem blend (h : OK f c l n) (e : OK f c t b) (s : t=l+n) : OK f c l (n+b) := by
  intro i a p
  by_cases z : i<t
  · exact h i a (by omega)
  exact e i (by omega) (by omega)

def Done (f : ℕ) := OK f 0 1 (5*f) ∧ OK f 1 1 f ∧ OK f 2 1 f
def Covers (l t : ℕ) := ∀ f, l ≤ f → f < t → f ∣ 10080 → Done f

theorem skips (d : Done f)
    (s : check (fun j ↦ decide (¬j ∣ 10080)) (f+1) (t-(f+1))=true) :
    Covers f t := by
  intro i v y b
  rcases v.eq_or_lt with rfl|h
  · exact d
  have q := each (i:=i) s h (by omega)
  exact (of_decide_eq_true q b).elim

theorem union (x : Covers l f) (y : Covers f t) : Covers l t := by
  intro i a b q
  rcases lt_or_ge i f with h|h
  · exact x i a h q
  exact y i h b q

end A366724.Fresh
#print axioms A366724.Fresh.skips
