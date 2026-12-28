import ArkMask

/-! Bit masks, periodic extension and lookup. -/
namespace A366724.Ark
variable {p b i m h t r n : ℕ}

theorem gathered {f : ℕ → ℕ} (hi : i < n) (q : (f i).testBit r = true) :
    (orBits f n).testBit r = true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [orBits,Nat.testBit_or,Bool.or_eq_true]
    rcases Nat.lt_succ_iff.mp hi |>.eq_or_lt with e|e
    · exact .inl (e ▸ q)
    exact .inr (ih e)

theorem mask {w : ℕ} (q : w.testBit t=true) (ht : t < p) :
    (w &&& bits p).testBit t=true := by
  rw [bits,Nat.shiftLeft_eq,one_mul,Nat.testBit_and,q,Nat.testBit_two_pow_sub_one,
    decide_eq_true ht]
  rfl

theorem rotate {w : ℕ} (hb : b < p) (hm : m < p)
    (g : w.testBit ((b+m)%p)=true) : ((w ||| (w <<< p)) >>> b).testBit m=true := by
  rw [Nat.testBit_shiftRight,Nat.testBit_or,Bool.or_eq_true]
  rcases lt_or_ge (b+m) p with l|l
  · exact .inl (by rwa [Nat.mod_eq_of_lt l] at g)
  have e : (b+m)%p=b+m-p := by rw [Nat.mod_eq_sub_mod l,Nat.mod_eq_of_lt (by omega)]
  rw [e] at g
  exact .inr (by rw [Nat.testBit_shiftLeft,decide_eq_true l];exact g)

variable {a : ℕ}
theorem tiles_spec (ha : 0 < a) (n : ℕ) :
    2^(a*n)=(2^a-1)*tiles a n+1 := by
  have h : 1 < (2:ℕ)^a := Nat.one_lt_two_pow (by omega)
  have r (m y : ℕ) (e : 2^(a*m)=(2^a-1)*y+1) : tiles a m=y := by
    unfold tiles bits
    simp only [Nat.shiftLeft_eq,one_mul,e,Nat.add_sub_cancel]
    exact Nat.mul_div_cancel_left _ (by omega)
  induction n with
  | zero => simp [tiles,bits]
  | succ n ih =>
    have e : 2^(a*(n+1))=(2^a-1)*(2^a*tiles a n+1)+1 := by
      rw [Nat.mul_succ,pow_add,ih]
      set z := (2:ℕ)^a-1
      have t : 2^a=z+1 := by omega
      rw [t]
      ring
    rw [r _ _ e]
    exact e

theorem tiles_more (ha : 0 < a) (n : ℕ) : tiles a (n+1)=2^a*tiles a n+1 := by
  have u := tiles_spec ha (n+1)
  rw [Nat.mul_succ,pow_add,tiles_spec ha n] at u
  have z := Nat.one_lt_two_pow (show a ≠ 0 by omega)
  apply Nat.eq_of_mul_eq_mul_left (show 0 < 2^a-1 by omega)
  set w := (2:ℕ)^a-1
  have t : 2^a=w+1 := by omega
  rw [t] at u ⊢
  linarith only [u]


theorem many (hp : 0 < p) {w : ℕ} (u : w < 2^p) (hm : m < p)
    (q : w.testBit m=true) (hi : i < n) :
    (w*tiles p n).testBit (p*i+m)=true := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    rw [tiles_more hp, mul_add, mul_one,mul_left_comm,
      Nat.testBit_two_pow_mul_add _ u]
    cases i with
    | zero =>
      rw [mul_zero,zero_add,if_pos hm]
      exact q
    | succ i =>
      rw [Nat.mul_succ,if_neg (by omega),show p*i+p+m-p=p*i+m by omega]
      exact ih (by omega)


theorem square_bit (hp : 0 < p) (j : ℕ) :
    (squares p).testBit (j*j%p)=true := by
  apply gathered (f:=fun i ↦ 1 <<< (i*i%p)) (Nat.mod_lt j hp)
  simp only [Nat.shiftLeft_eq,one_mul,← Nat.mul_mod,Nat.testBit_two_pow,decide_eq_true_eq]

theorem band_bit {j l k : ℕ} (hl : l < p) (hp : 0 < p)
    (e : j*form p l t k%p=r*r%p) : (band p j k t).testBit l=true := by
  apply gathered hl
  rw [Nat.testBit_shiftLeft,decide_eq_true le_rfl,Nat.sub_self,Nat.testBit_and,
    Nat.testBit_shiftRight,add_zero,e,square_bit hp r]
  rfl

theorem page_bit {j l k : ℕ} (ht : t < p) (hl : l < p)
    (e : j*form p l t k%p=r*r%p) :
    (entry p (page p j k) t).testBit l=true := by
  apply mask _ hl
  rw [Nat.testBit_shiftRight]
  apply gathered ht
  rw [Nat.testBit_shiftLeft,decide_eq_true (Nat.le_add_right _ _),Nat.add_sub_cancel_left]
  exact Bool.and_eq_true_iff.mpr ⟨rfl,band_bit hl (by omega) e⟩

theorem periodic_bit {pg j l N : ℕ} (hp : 0 < p) (hl : l < p) (hj : j < N)
    (e : (entry p pg t).testBit ((l+j)%p)=true) :
    (periodic p pg t l N).testBit j=true := by
  unfold periodic
  let q := ((entry p pg t ||| (entry p pg t <<< p)) >>> l) &&& bits p
  change (q*tiles p (N/p+1)).testBit j=true
  have u : q < 2^p := by
    unfold q bits
    rw [Nat.shiftLeft_eq 1 p,one_mul]
    exact Nat.and_le_right.trans_lt (by have := Nat.one_lt_two_pow hp.ne';omega)
  have g : q.testBit (j%p)=true := by
    apply mask _ (Nat.mod_lt j hp)
    apply rotate hl (Nat.mod_lt j hp)
    rwa [Nat.add_mod_mod]
  conv => lhs;arg 2;rw [← Nat.div_add_mod j p]
  exact many hp u (Nat.mod_lt _ hp) g (Nat.lt_succ_of_le (Nat.div_le_div_right hj.le))

end A366724.Ark
#print axioms A366724.Ark.page_bit
#print axioms A366724.Ark.periodic_bit
