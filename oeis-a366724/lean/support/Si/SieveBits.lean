import SieveDefs
namespace A366724.Filters
variable {p i h a b c t r n m : ℕ}

theorem gathered {f : ℕ → ℕ} (hi : i < n) (q : (f i).testBit r = true) :
    (collect f n).testBit r = true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [collect,Nat.testBit_or,Bool.or_eq_true]
    rcases Nat.lt_succ_iff.mp hi |>.eq_or_lt with e|e
    · exact .inl (e ▸ q)
    exact .inr (ih e)

theorem mask {w : ℕ} (q : w.testBit t=true) (ht : t < p) :
    (w &&& box p).testBit t=true := by
  rw [box,Nat.shiftLeft_eq,one_mul,Nat.testBit_and,q,Nat.testBit_two_pow_sub_one,
    decide_eq_true ht]
  rfl

theorem find (hc : c < p) (e : t=value p c) : (pre p t).testBit c=true := by
  rw [pre]
  apply mask _ hc
  rw [Nat.testBit_shiftRight,e]
  apply gathered hc
  simp [Nat.shiftLeft_eq]

theorem rotate {w : ℕ} (hb : b < p) (hm : m < p)
    (g : w.testBit ((b+m)%p)=true) : ((w ||| (w <<< p)) >>> b).testBit m=true := by
  rw [Nat.testBit_shiftRight,Nat.testBit_or,Bool.or_eq_true]
  rcases lt_or_ge (b+m) p with l|l
  · exact .inl (by rwa [Nat.mod_eq_of_lt l] at g)
  have e : (b+m)%p=b+m-p := by rw [Nat.mod_eq_sub_mod l,Nat.mod_eq_of_lt (by omega)]
  rw [e] at g
  exact .inr (by rw [Nat.testBit_shiftLeft,decide_eq_true l];exact g)

theorem catalog_hit (ha : a < p) (hp : 0 < p) (hm : m < p)
    (e : (a+h)%p=b)
    (z : (2*value p b+p-value p a)%p=value p ((b+m)%p)) :
    (strip p h).testBit m=true := by
  rw [strip]
  apply mask _ hm
  apply gathered ha
  rw [cell,e]
  exact rotate (e ▸ Nat.mod_lt _ hp) hm (find (Nat.mod_lt _ hp) z)

theorem board_hit (hp : 0 < p) (hm : m < p)
    (q : (strip p (h%p)).testBit m=true) : (read p h).testBit m=true := by
  rw [read]
  apply mask _ hm
  rw [Nat.testBit_shiftRight]
  apply gathered (Nat.mod_lt h hp)
  rw [Nat.testBit_shiftLeft,decide_eq_true (by omega),Nat.add_sub_cancel_left]
  exact q

theorem bounded (p h : ℕ) : read p h < 2^p := by
  rw [read]
  apply lt_of_le_of_lt Nat.and_le_right
  rw [box,Nat.shiftLeft_eq,one_mul]
  exact Nat.sub_lt (by positivity) (by decide)

end A366724.Filters
#print axioms A366724.Filters.catalog_hit
#print axioms A366724.Filters.board_hit
