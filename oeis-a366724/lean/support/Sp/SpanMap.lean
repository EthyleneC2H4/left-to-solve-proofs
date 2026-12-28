import SeriesBase
namespace A366724.Beam
open Series

def inflate : ℕ → Poly
  | 0 => [1]
  | n+1 => inflate n *ₚ [1,1]

def changeVar (w : ℤ) : Poly → Poly
  | [] => []
  | c::p => scale c (inflate (p.length+1)) +ₚ (0::scale w (changeVar w p))

def positive (w : ℤ) (p : Poly) := (changeVar w p).all (fun t ↦ decide (0 ≤ t))

theorem inflate_spec (z : ℝ) (n : ℕ) : val z (inflate n)=(1+z)^n := by
  induction n with
  | zero => simp [inflate,val]
  | succ n ih => simp [inflate,prod,ih,val,pow_succ]

theorem change_spec (w : ℤ) (p : Poly) (z : ℝ) (h : 0 < 1+z) :
    val z (changeVar w p)=(1+z)^p.length*val (w*z/(1+z)) p := by
  induction p with
  | nil => simp [changeVar,val]
  | cons c p ih =>
    rw [changeVar,Series.sum,factor,inflate_spec,val,factor,ih,val,List.length_cons,pow_succ,Int.cast_zero]
    field_simp
    ring

theorem nonneg (p : Poly) (z : ℝ) (h : 0 ≤ z)
    (f : p.all (fun t ↦ decide (0 ≤ t))=true) : 0 ≤ val z p := by
  induction p with
  | nil => simp [val]
  | cons c p ih =>
    rw [List.all_cons,Bool.and_eq_true,decide_eq_true_eq] at f
    exact add_nonneg (by exact_mod_cast f.1 : 0 ≤ (c:ℝ)) (mul_nonneg h (ih f.2))

theorem pos_on {w : ℤ} {p : Poly} (s : positive w p=true) {x : ℝ} (a : 0 ≤ x) (b : x < w) :
    0 ≤ val x p := by
  let z := x/(w-x)
  have d : 0 < (w:ℝ)-x := sub_pos.mpr b
  have g : 0 ≤ z := div_nonneg a d.le
  have h := nonneg _ z g s
  have f : 0 < 1+z := by positivity
  have r : w*z/(1+z)=x := by
    apply (div_eq_iff f.ne').mpr
    unfold z
    field_simp
    ring
  rw [change_spec _ _ _ f,r] at h
  exact nonneg_of_mul_nonneg_right h (pow_pos f _)

end A366724.Beam
#print axioms A366724.Beam.pos_on
