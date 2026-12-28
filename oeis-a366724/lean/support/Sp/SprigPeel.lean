import SprigWindow

namespace A366724.Sprig
variable {ι : Type} [Fintype ι] {u v w : ι → ℤ} {M A B : ℤ} {T : ℕ}

theorem largest (x : ι) (v : ι → ℤ) : ∃ H, Peak v H := by
  obtain ⟨i,_,h⟩ := Finset.exists_max_image Finset.univ (fun i ↦ |v i|)
    ⟨x,Finset.mem_univ _⟩
  exact ⟨|v i|,⟨i,rfl⟩,fun j ↦ h j (Finset.mem_univ _)⟩

structure Plane (w : ι → ℤ) (M : ℤ) (T : ℕ) (u v : ι → ℤ) : Prop where
  live : ∃ i j, blade u v i j ≠ 0
  fit : ∀ i j, T * |blade u v i j| ≤ 2*M
  span : ∃ a b : ℤ, ∀ i, w i = a*u i+b*v i

omit [Fintype ι] in
theorem Plane.positive (p : Plane w M T u v) (q : Peak u A) : 0 < A := by
  obtain ⟨i,j,l⟩ := p.live
  by_contra! n
  have e (r : ι) : u r=0 := abs_nonpos_iff.mp ((q.bound r).trans n)
  exact l (by simp [blade,e])

omit [Fintype ι] in
theorem Plane.flip (p : Plane w M T u v) : Plane w M T v u := by
  have e (i j : ι) : blade v u i j=blade u v j i := by unfold blade;ring
  obtain ⟨i,j,z⟩ := p.live
  obtain ⟨a,b,h⟩ := p.span
  exact ⟨⟨j,i,by rwa [e]⟩,fun l r ↦ by rw [e];exact p.fit r l,
    b,a,fun r ↦ by rw [h,add_comm]⟩

omit [Fintype ι] in
theorem Plane.take (p : Plane w M T u v) (z : ℤ) :
    Plane w M T u (fun i ↦ v i-z*u i) := by
  have e (i j : ι) : blade u (fun i ↦ v i-z*u i) i j=blade u v i j := by
    unfold blade;ring
  obtain ⟨i,j,n⟩ := p.live
  obtain ⟨a,b,h⟩ := p.span
  refine ⟨⟨i,j,by rwa [e]⟩,fun l r ↦ by rw [e];exact p.fit l r,a+b*z,b,?_⟩
  intro r
  rw [h]
  ring

theorem peel (p : Plane w M T u v) (q : Peak u A) (r : Peak v B) (side : A ≤ B)
    (h : ∀ i j, 2*|blade u v i j| < A*B) :
    ∃ v' B', Plane w M T u v' ∧ Peak v' B' ∧ B' < B := by
  obtain ⟨j,t⟩ := q.top
  have a := p.positive q
  have b := p.flip.positive r
  obtain ⟨z,l⟩ := round_int (v j) (u j) (by intro n;rw [n,abs_zero] at t;omega)
  rw [t] at l
  let v' := fun i ↦ v i-z*u i
  obtain ⟨B',g⟩ := largest j v'
  refine ⟨v',B',p.take z,g,?_⟩
  obtain ⟨i,k⟩ := g.top
  have e : u j*v' i=blade u v j i+u i*(v j-z*u j) := by unfold blade v';ring
  have w₀ := abs_add_le (blade u v j i) (u i*(v j-z*u j))
  rw [← e,abs_mul,abs_mul,t,k] at w₀
  have w₁ := mul_le_mul (q.bound i) l (by positivity) a.le
  have w₂ := mul_le_mul_of_nonneg_left side a.le
  apply lt_of_mul_lt_mul_left _ a.le
  linarith only [h j i,w₀,w₁,w₂]

end A366724.Sprig
#print axioms A366724.Sprig.peel
