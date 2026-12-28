import AxisExtend
namespace A366724.PellPoint
open A366724.Fiber
variable {p m n b c : ℕ}

theorem where_supported (h : Candidate b c) (d : n ∣ axis b c) :
    support n ↔ ¬5 ∣ n ∧ ¬227 ∣ n := by
  constructor
  · intro s
    constructor
    · intro q
      obtain ⟨z,_,e,_⟩ := project s q
      exact exceptions (.inl rfl) z e
    intro q
    obtain ⟨z,_,e,_⟩ := project s q
    exact exceptions (.inr rfl) z e
  induction n using Nat.strong_induction_on with
  | h n ih =>
    rintro ⟨a,j⟩
    by_cases e : base.Coprime n
    · exact splits h d e
    obtain ⟨p,hp,u,v⟩ := Nat.Prime.not_coprime_iff_dvd.mp e
    have np : 0 < n := Nat.pos_of_dvd_of_pos d (lt_of_le_of_lt (Nat.zero_le _) (bound h.cone).1)
    have f : p ≠ 5 := by rintro rfl;exact a v
    have g : p ≠ 227 := by rintro rfl;exact j v
    have i : p=7 ∨ p=71 ∨ p=29567 := by
      rcases base_cases hp u with (x|x|x|x|x) <;> omega
    have pp : support p := ((prime_support h hp (v.trans d)).resolve_left f).resolve_left g
    have l : n/p ∣ n := ⟨p,by rw [mul_comm,Nat.mul_div_cancel' v]⟩
    have t := ih (n/p) (Nat.div_lt_self np hp.one_lt) (l.trans d)
      ⟨fun r ↦ a (r.trans l),fun r ↦ j (r.trans l)⟩
    have r : support (p*(n/p)) := by
      by_cases q : p ∣ n/p
      · exact extend hp i q t
      exact roots_join (hp.coprime_iff_not_dvd.mpr q) pp t
    rwa [Nat.mul_div_cancel' v] at r

theorem prime_class (h : Candidate b c) (hp : p.Prime) (d : p ∣ axis b c) :
    p%8=1 ∨ p%8=7 ∨ (p=5 ∨ p=227) ∧ p^2 ∣ axis b c ∧ ¬p^3 ∣ axis b c := by
  by_cases q : p=5 ∨ p=227
  · exact .inr (.inr ⟨q,exceptional_square h q d⟩)
  have a : p ≠ 2 := by
    have w := even_jump h
    intro e
    rw [e] at d
    omega
  let : Fact p.Prime := ⟨hp⟩
  obtain ⟨z,_,t,_⟩ := (prime_support h hp d).resolve_left
    (fun r ↦ q (.inl r)) |>.resolve_left (fun r ↦ q (.inr r))
  have square2 : IsSquare (2:ZMod p) := ⟨z,by rw [← sq,t]⟩
  exact ((ZMod.exists_sq_eq_two_iff a).mp square2).imp_right Or.inl

end A366724.PellPoint
#print axioms A366724.PellPoint.where_supported
#print axioms A366724.PellPoint.prime_class
