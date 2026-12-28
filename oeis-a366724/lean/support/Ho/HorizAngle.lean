import HorizCover
import LocalHeight

namespace A366724.Horizontal
open Seven (cost chord)

def Mark (k d r : ℤ) := 1 ≤ d ∧ d ≤ k ∧ 0 ≤ r ∧ r ≤ k+1-d
def Z (k d r s t : ℤ) := t-r-(k-d)*s

variable {k d w r i s t m : ℤ} {q : Sector}

theorem identity (h : Mark k (d+s) t)
    (obs : cost k (d+s) t=cost k d r+24*m*i) :
    hit k d (24*d*r) (24*m) (-24*m*d) 0 i s t (Z k d r s t) := by
  obtain ⟨a,_,l,g⟩ := h
  unfold cost at obs
  refine ⟨⟨l,by omega,by omega,?_⟩,?_⟩
  · unfold offset Form.val
    linear_combination obs
  unfold Z bulk Form.val
  linear_combination (s-d)*obs

theorem small (kp : 599 ≤ k) (h : Mark k d r) : 0 ≤ 24*d*r ∧ 24*d*r ≤ 7*k^2 := by
  obtain ⟨l,u,t,x⟩ := h
  refine ⟨by positivity,?_⟩
  linarith only [mul_le_mul_of_nonneg_left x (show 0 ≤ d by omega),
    sq_nonneg (k+1-2*d),mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega),kp]

theorem broad (p : Within q k d) : 640*k ≤ 1000*d ∧ 1000*d ≤ 805*k := by
  have pk : 0 ≤ k := by have := p.large;omega
  exact ⟨(mul_le_mul_of_nonneg_right p.l0 pk).trans p.low,
    p.high.trans (mul_le_mul_of_nonneg_right p.h0 pk)⟩

theorem shift (p : Within q k d) (m0 : 0 ≤ m) (mh : 10*m ≤ 17*k^2)
    (c : Mark k d r) (h : Mark k w t) (hi : |i| ≤ 2)
    (e : cost k w t=cost k d r+24*m*i) : |w-d| ≤ 64 := by
  have kp := p.large
  have w0 := h.1
  have w1 := h.2.1
  obtain ⟨a,b⟩ := broad p
  have g : 2*k^2 ≤ 5*chord k d w := by
    have a0 := mul_nonneg (show 0 ≤ 805*k-1000*d by omega)
      (show 0 ≤ 1000*d-195*k by omega)
    have b0 := mul_nonneg (show 0 ≤ w by omega) (show 0 ≤ k-w by omega)
    unfold chord
    linarith only [a0,b0,sq_nonneg (w-d),kp,sq_nonneg k]
  have z : 4*chord k d w*(w-d)=24*m*i+(24*w*t-24*d*r) := by
    unfold cost at e
    unfold chord
    linear_combination e
  have f := small kp c
  have x := small kp h
  have t1 : |24*m*i| ≤ 48*m := by
    rw [abs_mul,abs_of_nonneg (show 0 ≤ 24*m by omega)]
    linarith only [mul_le_mul_of_nonneg_left hi m0]
  have t2 : |24*w*t-24*d*r| ≤ 7*k^2 := by rw [abs_le];omega
  have u := Seven.I.plus t1 t2
  rw [← z,abs_mul] at u
  apply le_of_mul_le_mul_left _ (by positivity : 0 < k^2)
  linarith only [u,mul_le_mul_of_nonneg_right g (abs_nonneg (w-d)),
    mul_le_mul_of_nonneg_right (le_abs_self (4*chord k d w)) (abs_nonneg (w-d)),
    mh,sq_nonneg k]

theorem obstruction {n : ℕ} (p : Within q k d) (ok : checked q n)
    (m0 : 0 ≤ m) (mh : 10*m ≤ 17*k^2)
    (lo : (q.lo:ℤ)*k^2 ≤ 10000*m) (hi : 10000*m ≤ (q.hi:ℤ)*k^2)
    (center : Mark k d r)
    (all : ∀ i : ℤ, |i| ≤ 2 → ∃ e t, Mark k e t ∧ cost k e t=cost k d r+24*m*i) : False := by
  have points (i : ℤ) : ∃ s t, (i=0 → s=0) ∧
      (|i| ≤ 2 → Mark k (d+s) t ∧ cost k (d+s) t=cost k d r+24*m*i) := by
    by_cases a : i=0
    · subst i;exact ⟨0,r,fun _ ↦ rfl,fun _ ↦ by simpa using center⟩
    by_cases g : |i| ≤ 2
    · obtain ⟨u,v,t,x⟩ := all i g
      exact ⟨u-d,v,fun h ↦ (a h).elim,fun _ ↦ by rw [show d+(u-d)=u by ring];exact ⟨t,x⟩⟩
    exact ⟨0,0,fun _ ↦ rfl,fun h ↦ (g h).elim⟩
  choose s t ht using points
  let z i := Z k d r (s i) (t i)
  have step (i : ℤ) (ip : |i| ≤ 2) :
      hit k d (24*d*r) (24*m) (-24*m*d) 0 i (s i) (t i) (z i) :=
    identity ((ht i).2 ip).1 ((ht i).2 ip).2
  have origin := step 0 (by decide)
  rw [(ht 0).1 rfl] at origin
  refine impossible p ok (by linarith only [lo]) (by linarith only [hi]) origin ?_
  intro i ip
  obtain ⟨a,x⟩ := (ht i).2 ip
  have q := shift p m0 mh center a ip x
  rw [add_sub_cancel_left] at q
  exact ⟨s i,q,step i ip⟩

end A366724.Horizontal
#print axioms A366724.Horizontal.obstruction
