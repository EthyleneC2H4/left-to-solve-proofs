import HorizSum

namespace A366724.Horizontal
structure Range where
  l : ℤ
  h : ℤ

def allows (v : Range) (x : ℤ) := v.l ≤ x ∧ x ≤ v.h
def initialRange (q : Sector) : Range := ⟨(q.lo:ℤ)*10000000/q.h^2,(q.hi:ℤ)*10000000/q.l^2⟩
def theta (B d : ℤ) := 100000*B/(24*d^2)
def condense (r : Range) (a b m : ℤ) :=
  Range.mk (max r.l (a/m)) (min r.h (b/m))

variable {k d A B X Y i j s v t u : ℤ} {q : Sector} {r : Range}

theorem dpos (h : Within q k d) : 0 < d := by
  have e := mul_pos (show 0 < q.l by have := h.l0;omega) (show 0 < k by have := h.large;omega)
  have := h.low
  omega

theorem start_range (p : Within q k d) (lo : 24*(q.lo:ℤ)*k^2 ≤ 10000*B)
    (hi : 10000*B ≤ 24*(q.hi:ℤ)*k^2) : allows (initialRange q) (theta B d) := by
  have d0 := dpos p
  have kp := p.large
  have pl := p.l0
  have ph := p.lh
  have l0 : 0 < q.l := by omega
  have h0 : 0 < q.h := by omega
  have sp : 0 < 24*d^2 := by positivity
  have sq := pow_le_pow_left₀ (show 0 ≤ q.l*k by positivity) p.low 2
  have sq' := pow_le_pow_left₀ (show 0 ≤ 1000*d by positivity) p.high 2
  have a : theta B d*(24*d^2) ≤ 100000*B :=
    (Int.le_ediv_iff_mul_le sp).mp (show theta B d ≤ theta B d from le_rfl)
  constructor
  · let y := (q.lo:ℤ)*10000000/q.h^2
    have h : y*q.h^2 ≤ (q.lo:ℤ)*10000000 :=
      (Int.le_ediv_iff_mul_le (by positivity : 0 < q.h^2)).mp
        (show y ≤ y from le_rfl)
    apply (Int.le_ediv_iff_mul_le sp).mpr
    change y*(24*d^2) ≤ 100000*B
    apply le_of_mul_le_mul_right _ (by positivity : 0 < q.h^2)
    linarith only [mul_le_mul_of_nonneg_right h (sq_nonneg d),
      mul_le_mul_of_nonneg_left sq' (Int.natCast_nonneg q.lo),
      mul_le_mul_of_nonneg_right lo (sq_nonneg q.h)]
  apply (Int.le_ediv_iff_mul_le (by positivity : 0 < q.l^2)).mpr
  apply le_of_mul_le_mul_right _ (by positivity : 0 < d^2)
  linarith only [mul_le_mul_of_nonneg_right hi (sq_nonneg q.l),
    mul_le_mul_of_nonneg_right a (sq_nonneg q.l),
    mul_le_mul_of_nonneg_left sq (Int.natCast_nonneg q.hi)]

theorem narrow {a b m : ℤ} (p : 0 < m) (dp : 0 < d) (h : allows r (theta B d))
    (left : a*(24*d^2) ≤ m*(100000*B)) (right : m*(100000*B) ≤ b*(24*d^2)) :
    allows (condense r a b m) (theta B d) := by
  have d0 : 0 < 24*d^2 := by positivity
  have l := (Int.le_ediv_iff_mul_le p).mp (show a/m ≤ a/m from le_rfl)
  have u := (Int.le_ediv_iff_mul_le d0).mp (show theta B d ≤ theta B d from le_rfl)
  constructor
  · refine max_le h.1 ((Int.le_ediv_iff_mul_le d0).mpr ?_)
    apply le_of_mul_le_mul_left _ p
    linarith only [mul_le_mul_of_nonneg_right l d0.le,left]
  refine le_min h.2 ((Int.le_ediv_iff_mul_le p).mpr ?_)
  apply le_of_mul_le_mul_right _ d0
  linarith only [mul_le_mul_of_nonneg_left u p.le,right]

def bump (q : Sector) (r : Range) (i s j v : ℤ) :=
  condense r (low q i s-up q j v) (up q i s-low q j v) (j-i)

theorem bump_ok (p : Within q k d) (h : allows r (theta B d))
    (a : evaluate k d A B i s t) (b : evaluate k d A B j v u) (o : i < j) :
    allows (bump q r i s j v) (theta B d) := by
  obtain ⟨l,w⟩ := limits p a
  obtain ⟨m,z⟩ := limits p b
  exact narrow (by omega) (dpos p) h (by linarith only [l,z]) (by linarith only [m,w])

end A366724.Horizontal
#print axioms A366724.Horizontal.bump_ok
#print axioms A366724.Horizontal.start_range
