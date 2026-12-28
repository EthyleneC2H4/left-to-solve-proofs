import BiasSum
namespace A366724.Bias
open Chord

def anchor (g : Bool) (q : Sector) := if g then q.h else q.l
def initial (g : Bool) (q : Sector) : Range :=
  ⟨low g*1000000000/(240*(anchor g q)^2)-50000,
    high g*1000000000/(240*q.l^2)-50000⟩

variable {g : Bool} {k d A B i s t : ℤ} {q : Sector}

theorem start (p : Within q k d) (lo : low g*k^2-120*d^2 ≤ 10*B)
    (hi : 10*B ≤ high g*k^2-120*d^2) : allows (initial g q) (theta B d) := by
  have d0 := dpos p
  have kp := p.large
  have pl := p.l0
  have ph := p.lh
  have l0 : 0 < q.l := by omega
  have h0 : 0 < q.h := by omega
  have sp : 0 < 24*d^2 := by positivity
  have sq := pow_le_pow_left₀ (show 0 ≤ q.l*k by positivity) p.low 2
  have sq' := pow_le_pow_left₀ (show 0 ≤ 100*d by positivity) p.high 2
  have a : theta B d*(24*d^2) ≤ 100000*B :=
    (Int.le_ediv_iff_mul_le sp).mp (show theta B d ≤ theta B d from le_rfl)
  have v : 0 < anchor g q := by unfold anchor;split <;> omega
  have e : low g*10000*d^2 ≤ low g*k^2*(anchor g q)^2 := by
    cases g
    · change -140*10000*d^2 ≤ -140*k^2*q.l^2
      linarith only [sq]
    · change 121*10000*d^2 ≤ 121*k^2*q.h^2
      linarith only [sq']
  constructor
  · let y := low g*1000000000/(240*(anchor g q)^2)
    have h : y*(240*(anchor g q)^2) ≤ low g*1000000000 :=
      (Int.le_ediv_iff_mul_le (by positivity : 0 < 240*(anchor g q)^2)).mp
        (show y ≤ y from le_rfl)
    apply (Int.le_ediv_iff_mul_le sp).mpr
    change (y-50000)*(24*d^2) ≤ 100000*B
    apply le_of_mul_le_mul_right _ (by positivity : 0 < (anchor g q)^2)
    linarith only [mul_le_mul_of_nonneg_right h (sq_nonneg d),e,
      mul_le_mul_of_nonneg_right lo (sq_nonneg (anchor g q))]
  have cap : (theta B d+50000)*(240*q.l^2) ≤ high g*1000000000 := by
    apply le_of_mul_le_mul_right _ (show 0 < d^2 by positivity)
    have h := mul_le_mul_of_nonneg_right hi (sq_nonneg q.l)
    have b := mul_le_mul_of_nonneg_right a (sq_nonneg q.l)
    have z := mul_le_mul_of_nonneg_left sq (by cases g <;> decide : 0 ≤ high g)
    linarith only [b,h,z]
  have m := (Int.le_ediv_iff_mul_le (by positivity : 0 < 240*q.l^2)).mpr cap
  change theta B d ≤ high g*1000000000/(240*q.l^2)-50000
  omega

end A366724.Bias
#print axioms A366724.Bias.start
