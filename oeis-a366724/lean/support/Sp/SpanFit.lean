import SpanMap

namespace A366724.Beam
open Series

def unit : ℤ := 10^70
theorem unit_pos : 0 < unit := by decide +kernel
theorem unit_real : 0 < (unit:ℝ) := by exact_mod_cast unit_pos

structure Chart where
  a : ℕ
  b : ℕ
  q : Poly

def norm (t y : ℝ) :=
  -4*y^3+6*(t^2+1)*y^2-(12*t^2+4)*y+(t^4+6*t^2+1)

def Chart.arg (s : Chart) : Poly := [s.a,1]
def Chart.err (s : Chart) :=
  let t := s.arg *ₚ s.arg
  scale (-4) (s.q *ₚ s.q *ₚ s.q) +ₚ
    scale (6*unit) ((t +ₚ [1]) *ₚ s.q *ₚ s.q) +ₚ
    scale (-unit^2) ((scale 12 t +ₚ [4]) *ₚ s.q) +ₚ
    scale (unit^3) (t *ₚ t +ₚ scale 6 t +ₚ [1])

def Chart.valid (s : Chart) :=
  let w : ℤ := s.b-s.a
  let t := s.arg *ₚ s.arg
  let q := scale unit (s.q *ₚ s.q)
  decide (s.q.length ≤ 8) &&
  positive w (scale 3 s.q +ₚ scale (-4*unit) t) &&
  positive w (scale (2*unit) t +ₚ scale (-1) s.q) &&
  positive w (q +ₚ scale (-100000000) s.err) &&
  positive w (q +ₚ scale 100000000 s.err)

noncomputable def approx (s : Chart) (t : ℝ) := val (t-s.a) s.q/unit

theorem err_eq (s : Chart) (t : ℝ) :
    val (t-s.a) s.err=(unit:ℝ)^3*norm t (approx s t) := by
  have u := unit_real
  simp only [Chart.err,Chart.arg,Series.sum,factor,prod,val,Int.cast_mul,Int.cast_pow,
    Int.cast_neg,Int.cast_one,Int.cast_ofNat,Int.cast_natCast,norm,approx]
  field_simp
  ring

structure Fits (t y : ℝ) : Prop where
  low : 4*t^2 ≤ 3*y
  high : y ≤ 2*t^2
  close : 100000000* |norm t y| ≤ y^2

theorem certified {s : Chart} (h : s.valid=true) {t : ℝ} (a : s.a ≤ t) (b : t < s.b) :
    Fits t (approx s t) := by
  simp only [Chart.valid,Bool.and_eq_true] at h
  obtain ⟨⟨⟨⟨_,u⟩,v⟩,w⟩,f⟩ := h
  have y := sub_nonneg.mpr a
  have z : t-s.a < ((s.b-s.a:ℤ):ℝ) := by push_cast;linarith only [b]
  have r := pos_on u y z
  have p := pos_on v y z
  have l := pos_on w y z
  have m := pos_on f y z
  have q := unit_real
  have k : val (t-s.a) s.q=unit*approx s t := by
    unfold approx
    rw [mul_div_cancel₀ _ q.ne']
  simp only [Series.sum,factor,prod,Chart.arg,val,k,err_eq,Int.cast_mul,Int.cast_neg,
    Int.cast_one,Int.cast_ofNat,Int.cast_natCast] at r p l m
  refine ⟨?_,?_,?_⟩
  · apply le_of_mul_le_mul_left _ q;linarith only [r]
  · apply le_of_mul_le_mul_left _ q;linarith only [p]
  rcases le_total 0 (norm t (approx s t)) with g|g
  · rw [abs_of_nonneg g]
    apply le_of_mul_le_mul_left _ (pow_pos q 3)
    linarith only [l]
  rw [abs_of_nonpos g]
  apply le_of_mul_le_mul_left _ (pow_pos q 3)
  linarith only [m]

end A366724.Beam
#print axioms A366724.Beam.certified
