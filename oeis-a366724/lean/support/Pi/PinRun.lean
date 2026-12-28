import Pin

namespace A366724.Pin

theorem all_good {f : ℕ → Bool} {n : ℕ} :
    all f n = true ↔ ∀ j < n, f j = true := by
  induction n with
  | zero => simp [all]
  | succ n ih =>
    rw [all,Bool.and_eq_true,ih]
    exact ⟨fun h j hj ↦ if e : j=n then e.symm ▸ h.1 else h.2 j (by omega),
      fun h ↦ ⟨h n (by omega),fun j hj ↦ h j (by omega)⟩⟩

theorem scan_good {q : Task} {a n : ℕ} :
    scan q a n = true ↔ ∀ d, a < d → d ≤ a+n → check q d = true := by
  rw [scan,all_good]
  constructor
  · intro f d h j
    have w := f (d-a-1) (by omega)
    rwa [show a+(d-a-1)+1=d by omega] at w
  intro h i hi
  exact h _ (by omega) (by omega)

theorem join {q : Task} {a m n : ℕ} (p : scan q a m = true)
    (u : scan q (a+m) n = true) : scan q a (m+n) = true := by
  rw [scan_good] at p u ⊢
  intro d dl dr
  rcases le_or_gt d (a+m) with h | h
  · exact p d dl h
  exact u d h (by omega)

def Band (up : Bool) (a b : ℕ) : Prop :=
  ∀ k : ℕ, a ≤ k → k < b → run ⟨k,up⟩ = true

theorem unitB {k : ℕ} {v : Bool} (x : run ⟨k,v⟩ = true) : Band v k (k+1) := by
  intro j a b
  rwa [show j=k by omega]

theorem joinB {v : Bool} {a b c : ℕ} (x : Band v a b) (y : Band v b c) :
    Band v a c := by
  intro k l h
  exact (lt_or_ge k b).elim (x k l) (fun m ↦ y k m h)

end A366724.Pin
#print axioms A366724.Pin.joinB
#print axioms A366724.Pin.join
