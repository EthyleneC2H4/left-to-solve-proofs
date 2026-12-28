import GlyphRound
namespace A366724.Rowan.Glyph
variable {a b p : Bin} {x y z t : ℚ}

theorem same_bound (u : Has a x) (v : Has b y) :
    ((same S a.lo b.lo:ℕ):ℚ) ≤ same (S:ℚ) (S*x) (S*y) ∧
    same (S:ℚ) (S*x) (S*y) ≤ ((same S a.hi b.hi:ℕ):ℚ) := by
  rw [same_nat,same_nat]
  exact ⟨same_le (Nat.cast_nonneg _) u.1 (Nat.cast_nonneg _) v.1,
    same_le ((Nat.cast_nonneg _).trans u.1) u.2 ((Nat.cast_nonneg _).trans v.1) v.2⟩

theorem dub_bound (u : Has a x) (zp : 0 ≤ z)
    (e : z*same (S:ℚ) (S*x) (S*x)=plus (S:ℚ) (S*x)-minus (S:ℚ) (S*x)) :
    Has (dub a) z := by
  let y := (S:ℚ)*x
  let n := plus (S:ℚ) y-minus (S:ℚ) y
  have q := same_bound u u
  have f : 0 ≤ n := by
    rw [show n=z*same (S:ℚ) y y by exact e.symm]
    exact mul_nonneg zp ((Nat.cast_nonneg _).trans q.1)
  have p : 0 ≤ y := (Nat.cast_nonneg _).trans u.1
  have h : ((plus S a.lo-minus S a.hi:ℕ):ℚ) ≤ n := by
    apply limit f
    have w := sub_le_sub (plus_le (Nat.cast_nonneg _) u.1) (minus_le p u.2)
    simpa only [plus,minus,n,Nat.cast_mul,Nat.cast_pow,Nat.cast_add,Nat.cast_ofNat] using w
  have k : n ≤ ((plus S a.hi-minus S a.lo:ℕ):ℚ) := by
    refine le_trans ?_ (diff _ _)
    have w := sub_le_sub (plus_le p u.2) (minus_le (Nat.cast_nonneg _) u.1)
    simpa only [plus,minus,n,Nat.cast_mul,Nat.cast_pow,Nat.cast_add,Nat.cast_ofNat] using w
  have l := mul_le_mul_of_nonneg_left h pos.le
  have b := mul_le_mul_of_nonneg_left k pos.le
  refine bracket (same_pos a.lo a.lo) (y:=(S:ℚ)*n) ?_ ?_ ?_ q.1 q.2
  · rw [mul_assoc,e]
  · rwa [Nat.cast_mul]
  rwa [Nat.cast_mul]

theorem spread (u : Has a x) (v : Has b y) :
    ((a.lo-b.hi+(b.lo-a.hi):ℕ):ℚ) ≤ |S*x-S*y| ∧
    |S*x-S*y| ≤ ((max (a.hi-b.lo) (b.hi-a.lo):ℕ):ℚ) := by
  have e := abs_nonneg ((S:ℚ)*x-S*y)
  have r := le_abs_self ((S:ℚ)*x-S*y)
  have s := neg_le_abs ((S:ℚ)*x-S*y)
  obtain ⟨x₁,x₂⟩ := u
  obtain ⟨y₁,y₂⟩ := v
  constructor
  · rw [Nat.cast_add]
    by_cases h : b.hi ≤ a.lo
    · have k : b.lo ≤ a.hi := by
        have w : (b.hi:ℚ) ≤ a.lo := by exact_mod_cast h
        exact_mod_cast y₁.trans (y₂.trans (w.trans (x₁.trans x₂)))
      rw [Nat.sub_eq_zero_of_le k,Nat.cast_zero,add_zero,Nat.cast_sub h]
      exact (sub_le_sub x₁ y₂).trans r
    rw [Nat.sub_eq_zero_of_le (le_of_not_ge h),Nat.cast_zero,zero_add]
    apply limit e
    linarith only [s,x₂,y₁]
  rw [Nat.cast_max,abs_le]
  have f := (diff a.hi b.lo).trans (le_max_left _ ((b.hi-a.lo:ℕ):ℚ))
  have g := (diff b.hi a.lo).trans (le_max_right ((a.hi-b.lo:ℕ):ℚ) _)
  constructor <;> linarith only [f,g,x₁,y₁,x₂,y₂]

end A366724.Rowan.Glyph
#print axioms A366724.Rowan.Glyph.dub_bound
#print axioms A366724.Rowan.Glyph.spread

