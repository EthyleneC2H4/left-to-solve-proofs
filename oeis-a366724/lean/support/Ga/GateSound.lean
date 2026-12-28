import GatePlan
namespace A366724.Bay.Check

theorem repeatPower {p l t : ℕ} (e : p^(t+1)%l=p%l) (i : ℕ) :
    p^(i%t+1)%l=p^(i+1)%l := by
  have add (r n : ℕ) : p^(r+t*n+1) ≡ p^(r+1) [MOD l] := by
    induction n with
    | zero => simp [Nat.ModEq]
    | succ n ih =>
      rw [Nat.mul_succ,← add_assoc,add_assoc _ t 1,pow_add p _ (t+1)]
      have h : p^(t+1) ≡ p [MOD l] := e
      have w := h.mul_left (p^(r+t*n))
      rw [← pow_succ] at w
      exact w.trans ih
  have f := add (i%t) (i/t)
  rw [Nat.mod_add_div] at f
  exact f.symm

variable {a : Atlas} {bank b w j k m n : ℕ} {d : Plan}

theorem series_sound (g : Sound a) (bank n w : ℕ) :
    ∀ t ∈ series a bank n w, t.card.Sound := by
  induction n generalizing w with
  | zero => simp [series]
  | succ n h =>
    intro t v
    rw [series,List.mem_cons] at v
    rcases v with rfl|v
    · exact g _
    exact h _ _ v

theorem decoded (g : Sound a) (bank w : ℕ) :
    ∀ t ∈ (decode a bank w).tests, t.card.Sound := by
  intro t f
  unfold decode at f
  dsimp only at f
  split at f
  · simp only [List.mem_singleton] at f
    subst t
    exact g _
  exact series_sound g _ _ _ _ f

theorem pass_cycle {t : Test} (u : Survive b j (k+1)) (h : t.card.Sound)
    (f : cycleOK b n t=true) : flag b j (k%n) t=true := by
  obtain ⟨d,e⟩ := of_decide_eq_true f
  have r : b^(k%t.cycle+1)*scale j%t.card.p=b^(k+1)*scale j%t.card.p :=
    (show b^(k%t.cycle+1) ≡ b^(k+1) [MOD t.card.p] from repeatPower e k).mul_right _
  rw [flag,Nat.mod_mod_of_dvd _ d,observed,r]
  exact u _ h

theorem repeat_guard (v : Needed b j (k+1)) (f : fits b j n=true) :
    Needed b j (k%n+1) := by
  obtain ⟨d,e⟩ := of_decide_eq_true f
  constructor
  · intro h
    rw [Nat.add_mod,Nat.mod_mod_of_dvd k (d h),← Nat.add_mod]
    exact v.1 h
  intro h
  rw [Nat.add_mod,Nat.mod_mod_of_dvd k (e h),← Nat.add_mod]
  exact v.2 h

theorem certifies (g : ∀ t ∈ d.tests, t.card.Sound)
    (z : checked b j d=true) (s : skip b j=false)
    (v : Needed b j (k+1)) (h : Survive b j (k+1)) : False := by
  simp only [checked,s,Bool.false_eq_true,if_false,Bool.and_eq_true,decide_eq_true_eq] at z
  obtain ⟨⟨⟨e,f⟩,y⟩,u⟩ := z
  have i := run_full u (Nat.zero_le (k%d.period)) (by simpa using Nat.mod_lt k e)
  have w : d.tests.all (flag b j (k%d.period))=true :=
    List.all_eq_true.mpr fun t ht ↦ pass_cycle h (g t ht) (List.all_eq_true.mp y _ ht)
  simp only [decide_eq_true (repeat_guard v f),w,Bool.true_and,Bool.not_true] at i
  contradiction

theorem line_ok (g : Sound a) (z : line a bank b j n w=true) (l : j ≤ m)
    (u : m < j+n) (s : skip b m=false)
    (v : Needed b m (k+1)) (h : Survive b m (k+1)) : False := by
  induction n generalizing j w with
  | zero => omega
  | succ n ih =>
    rw [line,Bool.and_eq_true] at z
    rcases l.eq_or_lt with rfl|r
    · exact certifies (decoded g _ _) z.1 s v h
    exact ih z.2 r (by omega)

theorem tried (g : Sound a) (z : tryBase a bank b w=true) (p : b.Prime) : Excluded b := by
  rw [tryBase] at z
  split at z
  · obtain ⟨i,l,v⟩ := of_decide_eq_true z
    rcases p.eq_one_or_self_of_dvd _ v with t|t <;> omega
  intro j l s k t v h
  cases k with
  | zero => omega
  | succ k => exact line_ok g z (Nat.zero_le _) l s v h

def Range (b n : ℕ) := ∀ p : ℕ, b ≤ p → p < b+n → p.Prime → Excluded p

theorem batch_sound (g : Sound a) {l : List ℕ} (z : batch a bank b l=true) (w : l.length=n) :
    Range b n := by
  induction l generalizing b n with
  | nil => intro p f h;rw [List.length_nil] at w;omega
  | cons h l ih =>
    intro p f r t
    rw [batch,Bool.and_eq_true] at z
    rw [List.length_cons] at w
    rcases f.eq_or_lt with q|q
    · subst p;exact tried g z.1 t
    exact ih z.2 rfl _ q (by omega) t

theorem merge_range (h : Range b m) (u : Range j n) (f : b+m=j)
    (g : m+n=k) : Range b k := by
  intro p l r v
  by_cases z : p < j
  · exact h p l (by omega) v
  exact u p (by omega) (by omega) v

end A366724.Bay.Check
#print axioms A366724.Bay.Check.batch_sound
