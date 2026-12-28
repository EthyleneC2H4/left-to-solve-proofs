import ExactRoot
namespace A366724.Orbit
open Local OMA.S_oeis_a366724

theorem first_bad {n : ℕ} (bad : ¬safe (start n)) :
    ∃ k, 2048 ≤ k ∧ k < n ∧ (∀ j, 1 < j → j ≤ k → formula j) ∧ Early k := by
  obtain ⟨t,lt,ok,fail⟩ := earliest bad
  have next : ¬safe (t+1) := by
    intro h
    have := safe_controlled h t (by omega)
    omega
  obtain ⟨k,nk,data,e⟩ := first_out ok next
  have sn := data.earlier
  have kn : k < n := by
    by_contra! rev
    have := start_mono rev
    omega
  exact ⟨k,nk,kn,fun j hj jk ↦ horizon hj jk (safe_mono ok sn.le),e⟩

theorem each_prefix {n : ℕ} (hn : 2 ≤ n) :
    (passes n = true ↔ NoEarlyThrough n) ∧
    (NoEarlyThrough n ↔ ∀ j, 1 < j → j ≤ n → formula j) := by
  have a : passes n = true → ∀ j, 1 < j → j ≤ n → formula j :=
    fun h _ hj le ↦ certified hj le h
  have b : (∀ j, 1 < j → j ≤ n → formula j) → NoEarlyThrough n := by
    intro f j hj le
    have h := f j hj le
    unfold formula at h
    rw [← poly_start j hj] at h
    omega
  have c : NoEarlyThrough n → passes n = true := by
    intro lower
    apply (passes_iff hn).mpr
    by_contra bad
    obtain ⟨k,nk,kn,_,e⟩ := first_bad bad
    have lo := lower (k+1) (by omega) kn
    unfold Early at e
    rw [← poly_start (k+1) (by omega)] at e
    omega
  exact ⟨⟨fun h ↦ b (a h),c⟩,⟨fun h ↦ a (c h),b⟩⟩

theorem one_side : (type_of% @OMA.S_oeis_a366724.main) ↔
    ∀ n : ℕ, 1 < n → ((n:ℤ)-1)*((n:ℤ)^3+3*(n:ℤ)^2-10*n+72) ≤ 24*(firstIdx n:ℤ) := by
  refine ⟨fun h n hn ↦ (h n hn).ge,?_⟩
  intro lower n hn
  apply (each_prefix hn).2.mp _ n hn le_rfl
  intro j hj _
  have a := lower j hj
  rw [← poly_start j hj] at a
  omega

theorem all_or_first :
    (type_of% @OMA.S_oeis_a366724.main) ∨
      ∃ k, 2048 ≤ k ∧ (∀ j, 1 < j → j ≤ k → formula j) ∧ Early k := by
  by_cases h : Local.growth
  · exact Or.inl (from_local_growth h)
  obtain ⟨t,ok,bad⟩ := earliest_skip h
  obtain ⟨k,lo,z,w⟩ := first_out ok bad
  exact Or.inr ⟨k,lo,fun j hj jk ↦ horizon hj jk (safe_mono ok z.earlier.le),w⟩

end A366724.Orbit
#check @A366724.Orbit.each_prefix
#check @A366724.Orbit.one_side
#check @A366724.Orbit.all_or_first
#print axioms A366724.Orbit.first_bad
#print axioms A366724.Orbit.each_prefix
#print axioms A366724.Orbit.one_side
#print axioms A366724.Orbit.all_or_first
