import R3Followup

/-! Exact counterexample to the original A135508 R3.H3. -/

/-- The original R3.H3 fails at the input `m = 27`. -/
theorem OMA.disproof : ¬ OMA.R_OeisA135508_conjecture_R3.H3 :=
  A135508Review.h3At27
