import SpanRound
namespace A366724.Beam
open Series

structure Region (c : Chart) (d : ℕ) : Prop where
  valid : c.valid=true
  left : 4 ≤ c.a
  right : c.b ≤ 2048
  dp : 0 < d
  cap : d ≤ 100000
  num : len c d ≤ 32768

def argument (c : Chart) (d i : ℕ) := 2*i+parity c d
noncomputable def angle (c : Chart) (d i : ℕ) : ℝ := c.a+(argument c d i:ℝ)/d
def sample (c : Chart) (d i : ℕ) := (value d (argument c d i) 0 c.q).toNat

variable {c : Chart} {d r i : ℕ}

theorem offset_id (a : 1 ≤ c.a) (d i : ℕ) :
    c.a*d+argument c d i=2*(start c d+i)+d := by
  have t : (c.a-1)*d=c.a*d-d := by rw [Nat.sub_mul,one_mul]
  have y : d ≤ c.a*d := Nat.le_mul_of_pos_left _ a
  unfold argument parity start
  omega

theorem Region.bounded (h : Region c d) (s : i < len c d) :
    argument c d i ≤ 65536 ∧ c.a ≤ angle c d i ∧ angle c d i < c.b := by
  have y := h.num
  have z := offset_id (show 1 ≤ c.a by have := h.left;omega) d i
  have q := h.dp
  have a : 4 ≤ c.a := h.left
  have g : 1 ≤ c.b := by
    unfold len stop start at s
    by_contra! t
    rw [show c.b=0 by omega] at s
    simp at s
  have l : (c.b-1)*d=c.b*d-d := by rw [Nat.sub_mul,one_mul]
  have f := Nat.le_mul_of_pos_left d g
  have t : c.a*d+argument c d i < c.b*d := by unfold len stop at s;omega
  refine ⟨by unfold argument parity;omega,?_,?_⟩
  · unfold angle
    exact le_add_of_nonneg_right (by positivity)
  have v : (c.a:ℝ)*d+argument c d i < c.b*d := by exact_mod_cast t
  unfold angle
  field_simp
  linarith only [v]

theorem Region.deg (h : Region c d) : c.q.length ≤ 8 := by
  have y := h.valid
  simp only [Chart.valid,Bool.and_eq_true,decide_eq_true_eq] at y
  exact y.1.1.1.1

theorem Region.close (h : Region c d) (s : i < len c d) :
    let q := approx c (angle c d i)
    let u := q*d*S-(value d (argument c d i) 0 c.q:ℝ)
    0 ≤ u ∧ u ≤ T := by
  have g := rounding (k:=0) (p:=c.q) h.dp (h.bounded s).1 (by simp [h.deg])
  simp only [pow_zero,mul_one] at g
  have w : (c.q.length:ℝ)*weight ≤ T := by
    exact_mod_cast ((Nat.mul_le_mul_right weight h.deg).trans (by decide +kernel : 8*weight ≤ T))
  simp only [approx,angle,add_sub_cancel_left]
  rw [show (val ((argument c d i:ℝ)/d) c.q/(unit:ℝ))*d*S=
      val ((argument c d i:ℝ)/d) c.q*d*S/unit by ring]
  exact ⟨g.1,g.2.trans w⟩

end A366724.Beam
#print axioms A366724.Beam.Region.close
