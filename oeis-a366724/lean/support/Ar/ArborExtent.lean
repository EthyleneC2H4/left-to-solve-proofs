import ArborFields

namespace A366724.Arbor
open Polynomial
noncomputable section

open IntermediateField Polynomial.Bivariate

theorem free_of_degree {x : K} (h : 0 < size x) : Transcendental ℚ x := by
  have no : ¬∃ c, x=RatFunc.C c := by
    rw [RatFunc.eq_C_iff]
    unfold size at h
    omega
  have calc₀ {R : Type} [Field R] (t : RatFunc R) (a : Algebra R (RatFunc R))
      (e : a=canonical R) (n : ¬∃ c, t=RatFunc.C c) :
      let _ : Algebra R (RatFunc R) := a
      Transcendental R t := by
    subst a
    exact t.transcendental_of_ne_C n
  exact calc₀ x (inferInstanceAs (Algebra ℚ K)) (Subsingleton.elim _ _) no

variable {W : WeierstrassCurve ℚ} [W.IsElliptic] {p : ℕ → K}

theorem Chain.minimum (s : Chain W p) {a b : ℕ} (h : a.Coprime b) (ap : 0 < a)
    {q : P[X]} (n : q ≠ 0) (z : aevalAeval (p a) (p b) q=0) :
    a^2 ≤ q.natDegree := by
  have co : (Module.finrank ℚ⟮p a⟯ K).Coprime (Module.finrank ℚ⟮p b⟯ K) := by
    rw [s.rank a,s.rank b]
    exact (h.pow_left 2).pow_right 2
  have t := free_of_degree (x:=p a) (by rw [s.degree];positivity)
  have v := relation_degree co t n z
  rwa [s.rank a] at v

theorem Chain.necessary (s : Chain W p) {a b : ℕ} (h : a.Coprime b)
    (ap : 0 < a) (bp : 0 < b) {q : P[X]} (n : q ≠ 0)
    (z : aevalAeval (p b) (p a) q=0) :
    a^2 ≤ (swap q).natDegree ∧ b^2 ≤ q.natDegree :=
  ⟨s.minimum h ap (by simpa using n) (by rwa [aevalAeval_swap]),s.minimum h.symm bp n z⟩

end
end A366724.Arbor
#print axioms A366724.Arbor.free_of_degree
#print axioms A366724.Arbor.Chain.minimum
#print axioms A366724.Arbor.Chain.necessary
