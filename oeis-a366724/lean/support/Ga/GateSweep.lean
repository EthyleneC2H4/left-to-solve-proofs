import GateCheck

namespace A366724.Bay.Check
open A366724.Ark (reduce mod_lt)

variable {p code first n m j i : ℕ} {l : Roots}

theorem run_full {f : ℕ → Bool} (h : run f first n=true) (a : first ≤ i)
    (b : i < first+n) : f i=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [run,Bool.and_eq_true] at h
    by_cases e : i=first+n
    · rw [e];exact h.1
    exact ih h.2 (by omega)

def Zone (p code : ℕ) (l : Roots) (first n : ℕ) :=
  ∀ x, first ≤ x → x < first+n → ∀ y < p, cell p code l x y=true

theorem check_zone (h : sweep p code l first n=true) : Zone p code l first n := by
  intro x a b y g
  unfold sweep at h
  have q := run_full h a b
  exact run_full (i:=y) (first:=0) (n:=p) q (Nat.zero_le _) (by omega)

theorem combine {k : ℕ} (h : Zone p code l first n) (g : Zone p code l i m)
    (a : first+n=i) (b : n+m=k) : Zone p code l first k := by
  intro x u v
  by_cases w : x < i
  · exact h x u (by omega)
  exact g x (by omega) (by omega)

theorem success (h : Zone p code l 0 p) (prime : p.Prime) (cs : Checks p l) :
    Book p code := by
  have : Fact p.Prime := ⟨prime⟩
  have w := prime.pos
  intro x m i z
  have f : F p (reduce p x) (reduce p m)=0 := by
    have a := castF (x:=x) (m:=m) w
    rw [z.eq,Int.cast_zero,ZMod.natCast_eq_zero_iff] at a
    exact (Nat.eq_zero_of_dvd_of_lt a (Nat.mod_lt _ w))
  have g := h (reduce p x) (Nat.zero_le _) (by simpa using mod_lt x w) _ (mod_lt m w)
  rw [cell,if_pos f] at g
  simp only [Bool.and_eq_true] at g
  have a : markOK p code i (reduce p x) (reduce p m) l=true := by
    have e := z.small
    rcases (show i=0 ∨ i=1 ∨ i=2 ∨ i=3 by omega) with rfl|rfl|rfl|rfl
    · exact g.1.1.1
    · exact g.1.1.2
    · exact g.1.2
    exact g.2
  rw [markOK,if_pos (retained z cs),castG w,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq,
    reduce_zero _ _ w] at a
  exact ⟨a.1,fun k ↦ a.2.resolve_left k⟩

theorem none (p : ℕ) : Checks p [] := by simp [Checks]

theorem more {r t : ℤ} (d : Disc p) (v : Chart p r t) (z : Checks p l) :
    Checks p ((r,t)::l) := by
  rintro w a
  rcases List.mem_cons.mp a with rfl|q
  · exact ⟨d,v⟩
  exact z w q

end A366724.Bay.Check
#print axioms A366724.Bay.Check.success
