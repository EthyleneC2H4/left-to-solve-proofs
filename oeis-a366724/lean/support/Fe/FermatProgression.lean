import FermatArea
namespace A366724.Descent
variable {a b c : ℤ}

theorem no_triangle (p : Triangle a b c) : False := by
  generalize h : c.natAbs=n
  induction n using Nat.strong_induction_on generalizing a b c with
  | h n ih =>
    have dec : ∃ i j k : ℤ, Triangle i j k ∧ k<c := by
      by_cases t : a.gcd b=1
      · rcases p.eq.even_odd_of_coprime t with w|w
        · exact p.swap.primitive (by rwa [Int.gcd_comm]) w.2
        exact p.primitive t w.1
      exact p.reduce t
    obtain ⟨i,j,k,u,l⟩ := dec
    have h1 := p.cp
    have h2 := u.cp
    exact ih _ (by omega : k.natAbs<n) u rfl

theorem half_square {x : ℚ} (h : x^2=2) : False := by
  obtain ⟨a,f⟩ := Planes.integer (x:=x) (a:=0) (b:=2) (c:=0)
    (by push_cast;linear_combination x*h)
  rw [f] at h
  have t : a^2=2 := by exact_mod_cast h
  have v : a*a%4≠2 := Int.sq_ne_two_mod_four a
  rw [← sq,t] at v
  contradiction

theorem unbalanced (h : a^4=2*b^4) : b=0 := by
  by_contra no
  have b0 := show (b:ℚ) ≠ 0 by exact_mod_cast no
  have t : (a:ℚ)^4=2*b^4 := by exact_mod_cast h
  apply half_square (x:=(a:ℚ)^2/b^2)
  field_simp
  linarith only [t]

theorem equal_fourth (h : a^4+c^4 = 2*b^4) : a^4=c^4 := by
  have z (hb : b=0) : a^4=c^4 := by
    rw [hb] at h
    nlinarith only [h,sq_nonneg (a^2),sq_nonneg (c^2)]
  by_cases k : b=0
  · exact z k
  have na : a≠0 := by
    intro q
    rw [q,zero_pow (by decide : (4:ℕ)≠0),zero_add] at h
    exact k (unbalanced h)
  have nc : c≠0 := by
    intro q
    rw [q,zero_pow (by decide : (4:ℕ)≠0),add_zero] at h
    exact k (unbalanced h)
  by_contra neq
  have f : 4*(b^8-(a*c)^4)=(a^4-c^4)^2 := by
    linear_combination -(a^4+c^4+2*b^4)*h
  have l : 0 < b^8-(a*c)^4 := by
    linarith only [f,sq_pos_of_ne_zero (sub_ne_zero.mpr neq)]
  have m : 0 < 2*b^4*(a*c)^2 := by positivity
  apply no_triangle (a:=b^8-(a*c)^4) (b:=2*b^4*(a*c)^2) (c:=b^8+(a*c)^4)
  refine ⟨l,m,by positivity,?_,((a:ℚ)^4-c^4)/2*b^2*(a*c),?_⟩
  · unfold PythagoreanTriple
    ring
  have q := congrArg (fun i : ℤ ↦ (i:ℚ)) f
  push_cast at q ⊢
  linear_combination ((b:ℚ)^4*(a*c)^2/2)*q

theorem equal_squares (h : a^4+c^4=2*b^4) : a^2=b^2 ∧ c^2=b^2 := by
  have e := equal_fourth h
  have u : (a^2)^2=(b^2)^2 := by linarith only [e,h]
  have v : (c^2)^2=(b^2)^2 := by linarith only [e,h]
  exact ⟨(sq_eq_sq₀ (sq_nonneg _) (sq_nonneg _)).mp u,
    (sq_eq_sq₀ (sq_nonneg _) (sq_nonneg _)).mp v⟩

end A366724.Descent
#print axioms A366724.Descent.no_triangle
#print axioms A366724.Descent.equal_squares
