import BraceGeneral
import LyricLink

namespace A366724.Brace
variable {k o x m K d r B : ℕ} {u : ℕ → ℕ}

theorem two_slot (h : 3 ≤ k) (s : Cross.slot k o 2) :
    ∃ i : Fin 3, o+i.val=i.val*k+2 := by
  rcases s with ⟨_,t⟩|⟨j,r,w,l,_,a,_,y,e⟩|⟨_,t⟩
  · omega
  · have t : j=1 ∨ j=2 := by omega
    rcases t with t|t
    · subst j
      have : r=0 := by omega
      rw [this,show A366724.span k 1=0 by simp [A366724.span]] at y
      exact ⟨0,by change o+0=0*k+2;omega⟩
    subst j
    rw [show A366724.span k 2=k by simp [A366724.span,Finset.sum_range_succ]] at y
    rcases (show r=0 ∨ r=1 by omega) with t|t <;> subst r
    · exact ⟨1,by change o+1=1*k+2;omega⟩
    exact ⟨2,by change o+2=2*k+2;omega⟩
  omega

theorem straight (h : 3 ≤ k) (p : Cross.located 2 x k) :
    ∃ s : Fin 3, paper s.val (2*(k:ℝ)+1)=384*((x:ℝ)+1) := by
  obtain ⟨o,_,a,b⟩ := p
  obtain ⟨s,t⟩ := two_slot h b
  refine ⟨s,?_⟩
  have u := congrArg (fun z : ℤ ↦ (z:ℝ)) a
  have v := congrArg (fun z : ℕ ↦ (z:ℝ)) t
  unfold Quartic.P at u
  unfold paper
  push_cast at u v ⊢
  linear_combination -16*u-384*v

theorem two_scale (q : 1 ≤ m) (p : Cross.path 2 x m u) (e : K=u 3) :
    Lyric.Scale 3 K m (x+1:ℕ) := by
  have a := (Vine.stages (by decide : 2 ≤ 2) q p).1
  change 1000000 < u 3 at a
  rw [← e] at a
  have c := Cross.enclosure (p 3 (by decide))
  rw [← e] at c
  have t := Bend.outer (by omega : 3 ≤ K)
  have g : K^4 ≤ 24*(x+3*m+1) ∧ 24*(x+3*m+1) < (K+2)^4 := by
    exact_mod_cast (show (K:ℤ)^4 ≤ 24*((x+3*m:ℕ)+1:ℤ) ∧
      24*((x+3*m:ℕ)+1:ℤ) < ((K:ℤ)+2)^4 by omega)
  have i := Nat.pow_le_pow_left (show K+2 ≤ 2*K by omega) 4
  rw [mul_pow] at i
  have w := Sample.stride (by decide : 2 ≤ 2) q p e
  refine ⟨by norm_num,by exact_mod_cast (show 1 ≤ K by omega),
    by exact_mod_cast (show 0 < m by omega),by positivity,?_,?_,?_⟩
  · exact_mod_cast (show x+1 ≤ K^4 by omega)
  · exact_mod_cast (show K^4 ≤ 24*((x+1)+3*m) by omega)
  exact_mod_cast w

theorem regular (q : 1 ≤ m) (p : Cross.path 2 x m u) (e : K=u 3)
    (l : 48*3*(m:ℝ) < (K:ℝ)^4) : Four (x+1:ℕ) m := by
  have a : 48*3*m < K^4 := by exact_mod_cast l
  have h := (two_scale q p e).last
  have b : K^4 ≤ 24*((x+1)+3*m) := by exact_mod_cast h
  have t := (Vine.stages (by decide : 2 ≤ 2) q p).1
  change 1000000 < u 3 at t
  rw [← e] at t
  have y := Nat.pow_le_pow_left (show 10 ≤ K by omega) 4
  have loc (i : Fin 4) := p i.val (by have := i.isLt;omega)
  have g (i : Fin 4) : 3 ≤ u i.val := by
    have z₀ := (Cross.enclosure (loc i)).2
    have r := (Local.as_pos (loc i)).2.1
    by_contra! j
    rw [show u i.val=2 by omega] at z₀
    norm_num [Quartic.P] at z₀
    have y₀ : (0:ℤ) ≤ (i.val:ℤ)*(m:ℤ) := by positivity
    omega
  choose s w using fun i ↦ straight (g i) (loc i)
  refine ⟨s,fun i ↦ 2*(u i.val:ℤ)+1,fun _ ↦ by positivity,?_⟩
  intro i
  have z := w i
  push_cast at z ⊢
  rw [z];ring

theorem two_bound (hw : 1 ≤ B) (d₀ : 1 ≤ d) (r₀ : 3 ≤ r) (f : Full B d r)
    (q : 1 ≤ m) (p : Cross.path 2 x m u) :
    Lyric.claim r (amount B d) 2 m (u 3) := by
  have t := reject hw d₀ r₀ f (two_scale q p rfl) (regular q p rfl)
  unfold Lyric.pay at t
  change u 3^(4*r-1) < (10^6*amount B d*3^3*m)^r
  exact_mod_cast t

end A366724.Brace
#print axioms A366724.Brace.two_slot
#print axioms A366724.Brace.straight
#print axioms A366724.Brace.two_scale
#print axioms A366724.Brace.regular
#print axioms A366724.Brace.two_bound
