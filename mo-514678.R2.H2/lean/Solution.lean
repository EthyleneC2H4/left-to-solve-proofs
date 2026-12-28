import OMAReductions.R_mo_514678_R2

/-- Order the two lifted components at each vertex. A parity edge either preserves their
order or exchanges them. -/
theorem OMA.solution : OMA.R_mo_514678_R2.H2 := by
  intro R consistent
  let edge (u v : ℕ × Bool) := R u.1 v.1 (xor u.2 v.2)
  obtain ⟨label, hinj⟩ := Countable.exists_injective_nat (Quot edge)
  let rank (i : ℕ) (b : Bool) := label (Quot.mk edge (i, b))
  have distinct (i : ℕ) : rank i false ≠ rank i true :=
    fun h ↦ consistent i (Quot.eqvGen_exact (hinj h))
  have transport (i j : ℕ) (b c : Bool) (h : R i j (xor b c)) :
      rank i b = rank j c :=
    congrArg label (Quot.sound (r := edge) (a := (i, b)) (b := (j, c)) h)
  refine ⟨fun i ↦ decide (rank i false < rank i true), ?_⟩
  intro i j k h
  change decide (rank j false < rank j true) = xor (decide (rank i false < rank i true)) k
  cases k with
  | false =>
    simp only [← transport i j false false h, ← transport i j true true h, Bool.xor_false]
  | true =>
    rw [← transport i j true false h, ← transport i j false true h]
    rcases lt_or_gt_of_ne (distinct i) with hlt | hgt
    · simp [hlt, lt_asymm hlt]
    · simp [hgt, lt_asymm hgt]
