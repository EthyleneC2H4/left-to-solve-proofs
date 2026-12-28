import DatePair
namespace A366724.Dates
open Local
variable {v x y m t n T : ℕ}

def reject (T m v : ℕ) : Bool :=
  decide (1 ≤ m ∧ (v+1)*m ≤ T) &&
    Pin.all (fun i ↦ mark v (T-(v+1)*m+i*m)) (v+2)

def clean (T m : ℕ) : Bool :=
  if T < 733721314812 then true else
    Pin.all (fun i ↦ !(reject T m (i+1))) ((phase T).log2+1)

theorem test_iff : clean T m=false ↔
    733721314812 ≤ T ∧ ∃ v, 1 ≤ v ∧ v ≤ (phase T).log2+1 ∧ reject T m v=true := by
  unfold clean
  rw [← Bool.not_eq_true]
  split
  · simp [show ¬733721314812 ≤ T by omega]
  rw [Pin.all_good]
  push Not
  constructor
  · rintro ⟨i,h,r⟩
    exact ⟨by omega,i+1,by omega,by omega,by simpa using r⟩
  rintro ⟨_,v,h,k,z⟩
  exact ⟨v-1,by omega,by simpa [Nat.sub_add_cancel h] using z⟩

theorem contradict (hv : 1 ≤ v) (h : reject T m v=true) :
    ∃ x, x+(v+1)*m+1=T+v ∧ 1 ≤ m ∧ line v x m := by
  rw [reject,Bool.and_eq_true,decide_eq_true_eq,Pin.all_good] at h
  refine ⟨T-(v+1)*m+v-1,by omega,h.1.1,fun i hi ↦ ?_⟩
  exact back hv (h.2 i (by omega)) (by omega)

theorem permitted (h : line v x m) (hv : 1 ≤ v) : v ≤ x+1 := by
  have q := h 0 (by omega)
  rw [zero_mul,add_zero] at q
  rcases q with h|⟨k,o,a,e,s⟩
  · omega
  have t := Pool.start_ge k a
  have w := slot_bounds s
  omega

theorem label_bound (hv : 2 ≤ v) (hm : 1 ≤ m)
    {u : ℕ → ℕ} (p : Cross.path v x m u)
    (e : T+v=x+(v+1)*m+1) :
    733721314812 ≤ T ∧ v ≤ (phase T).log2+1 := by
  obtain ⟨far,lo⟩ := Step2048.distant hv hm p
  have high : v^3 < 3*u (v+1) := by
    rcases eq_or_lt_of_le hv with h|h
    · subst v;norm_num at lo ⊢;omega
    exact (Opening.all_large h hm p (i:=v+1) le_rfl).2
  have t := (read (by omega : 6 ≤ u (v+1)) (by omega : 1 ≤ v)
    (by omega) high (by
      rcases eq_or_lt_of_le hv with h|h
      · exact Or.inl h.ge
      exact Or.inr (Opening.all_large h hm p (i:=v+1) le_rfl).1) (p _ le_rfl) e).1
  have exp := Ladder.exponent hv hm p rfl
  rw [t]
  constructor
  · obtain ⟨o,_,h,slot⟩ := p (v+1) le_rfl
    have t1 := (Cross.shifted (by omega : v < u (v+1)) slot).2.2
    have t2 := Quartic.p_strict.monotone lo
    have t3 : Quartic.P 2048=17609311555512 := by decide +kernel
    omega
  by_contra! bad
  have a := Nat.pow_le_pow_right (by decide : 0 < 2)
    (show (u (v+1)).log2+1 ≤ v-1 by omega)
  exact Nat.lt_log2_self.not_ge (a.trans exp)

end A366724.Dates
#print axioms A366724.Dates.test_iff
#print axioms A366724.Dates.contradict
#print axioms A366724.Dates.label_bound
