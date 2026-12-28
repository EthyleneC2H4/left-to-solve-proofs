import RetTwin
import ChordWall
namespace A366724.Return
open Local
variable {v K A x m : ℕ}

structure Wall (K v A x m : ℕ) : Prop extends Old K v x m where
  va : v ≤ A
  ak : A < K
  lo : start A ≤ x
  left : x < start (A+1)

namespace Wall
variable (p : Wall K v A x m)
include p

theorem far (high : 25000 ≤ K) : (K-v)^3 ≤ 14*K^2 := by
  by_contra! h
  let r := K-v
  have full := p.room
  have a := p.half
  have kr : K=v+r := by unfold r;omega
  have rp := (TwoArc.choose high h).1
  have cost := p.old_cap a.le
  have t : TwoArc.Part.Track K v A x m r :=
    ⟨high,p.low,p.prior,p.step,p.va,p.ak,kr,p.crude high kr p.va p.ak p.lo p.left,
      p.lo,p.left,p.last,p.top,cost,p.gap_mass kr (by unfold r;omega)⟩
  exact h.not_ge t.fourteen

theorem speed : 390*m < 8*K^3 := by
  have high := p.big
  have h := p.halfMore
  have c := p.old_cap p.half.le
  rcases lt_or_ge K 25000 with s|s
  · have w := p.room
    exact Rotation.Part.cap ⟨p.low,by omega,by omega,c,p.last,p.top,p.prior⟩
      p.step (by omega) s h
  have u := p.far s
  have q := TwoArc.ratio s (p.va.trans p.ak.le) u
  have e := Nat.mul_lt_mul_of_pos_right
    (show 65*(K-v+2) < 8*K by omega) (show 0 < K^2 by positivity)
  linarith only [c,e]

theorem mass : 3*K ≤ 4*v := by
  by_contra! bad
  have lo := p.big
  have half := p.half
  have ends := p.ends
  have cap1 : 390*(m:ℤ) < 8*(K:ℤ)^3 := by exact_mod_cast p.speed
  have h := mul_nonneg (show 0 ≤ 4*((K:ℤ)-v)-K by omega)
    (show 0 ≤ 4*((K:ℤ)-v)+K-4 by omega)
  have u := mul_le_mul_of_nonneg_right
    (show 2*(K:ℤ) ≤ K+1+2*(v:ℤ) by omega)
    (show 0 ≤ ((K:ℤ)-v)*((K:ℤ)-v-1) by
      exact mul_nonneg (by omega) (by omega))
  have w := mul_le_mul_of_nonneg_left h (Int.natCast_nonneg K)
  have k := mul_le_mul_of_nonneg_right (show (2048:ℤ) ≤ K by omega) (sq_nonneg (K:ℤ))
  have d := mul_le_mul_of_nonneg_right (show (2048:ℤ) ≤ K by omega) (Int.natCast_nonneg K)
  unfold Rigid.distance at ends
  linarith only [u,w,k,d,cap1,ends,Int.natCast_nonneg K]

theorem short : K ≤ A+17 := by
  by_contra! many
  have h := p.big
  have va := p.va
  have q := Rotation.budget (by omega) p.mass p.va p.ak p.lo p.top
  obtain ⟨k,n,lg,a,c,d,f,g⟩ :=
    Rotation.place (by omega) p.va (by omega) q p.speed p.step
  obtain ⟨u,b,large,w,s⟩ := Chord.transverse lg (by omega) d f g
    (p.left.trans_le (start_mono (by omega))) c p.step p.prior
  exact Chord.stop large w s

end Wall
end A366724.Return
#print axioms A366724.Return.Wall.mass
#print axioms A366724.Return.Wall.short
