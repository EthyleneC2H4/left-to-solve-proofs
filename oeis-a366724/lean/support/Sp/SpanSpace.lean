import SpanPlace
namespace A366724.Beam
open Series

variable {c : Chart} {d r i : ℕ}

theorem Region.fit (h : Region c d) (s : i < len c d) :
    Fits (angle c d i) (approx c (angle c d i)) := by
  obtain ⟨_,a,b⟩ := h.bounded s
  exact certified h.valid a b

theorem Region.low (h : Region c d) (s : i < len c d) : 4 ≤ angle c d i :=
  le_trans (by exact_mod_cast h.left : (4:ℝ) ≤ c.a) (h.bounded s).2.1

theorem Region.room (h : Region c d) (s : i < len c d) :
    0 ≤ value d (argument c d i) 0 c.q ∧
    sample c d i ≤ 838860800000*S := by
  have r := (h.fit s).low
  have t := (h.fit s).high
  have p := h.low s
  have q : angle c d i ≤ 2048 :=
    ((h.bounded s).2.2.le.trans (by exact_mod_cast h.right : (c.b:ℝ) ≤ 2048))
  have y : 1 ≤ approx c (angle c d i) := by nlinarith only [r,p]
  have z : approx c (angle c d i) ≤ 8388608 := by nlinarith only [t,p,q]
  have dp : (1:ℝ) ≤ d := by exact_mod_cast h.dp
  have dc : (d:ℝ) ≤ 100000 := by exact_mod_cast h.cap
  have b := h.close s
  dsimp only at b
  have lo : (1:ℝ) ≤ approx c (angle c d i)*d := one_le_mul_of_one_le_of_one_le y dp
  have g := mul_le_mul z dc (by positivity) (by norm_num)
  have span : (T:ℝ) ≤ S := by exact_mod_cast (by decide +kernel : T ≤ S)
  have nonneg : 0 ≤ (value d (argument c d i) 0 c.q:ℝ) := by
    linarith only [span,b.2,mul_le_mul_of_nonneg_right lo S_pos.le]
  have fine : (value d (argument c d i) 0 c.q:ℝ) ≤ 838860800000*S := by
    linarith only [b.1,mul_le_mul_of_nonneg_right g S_pos.le]
  have nn : 0 ≤ value d (argument c d i) 0 c.q := by exact_mod_cast nonneg
  refine ⟨nn,?_⟩
  apply Int.ofNat_le.mp
  rw [sample,Int.toNat_of_nonneg nn]
  exact_mod_cast fine

theorem Region.real_sample (h : Region c d) (s : i < len c d) :
    |approx c (angle c d i)*d*S-sample c d i| ≤ (T:ℝ) := by
  rw [← Int.cast_natCast (R:=ℝ) (sample c d i),sample,Int.toNat_of_nonneg (h.room s).1]
  have a := h.close s
  exact (abs_of_nonneg a.1).le.trans a.2

theorem Region.assembled (h : Region c d) :
    word c d=stack (len c d) (sample c d) := by
  have y : parity c d ≤ 1 := by unfold parity;omega
  unfold word
  exact Beam.assembled h.num y (by simp [h.deg]) (fun i f ↦ (h.room f).1)

theorem Region.space (h : Region c d) (s : i < len c d) (a : 2*tol c d < S) :
    sample c d i+S+tol c d < B := by
  have r : 838860800000*S+S+S < B := by decide +kernel
  have y := (h.room s).2
  omega

end A366724.Beam
#print axioms A366724.Beam.Region.assembled
#print axioms A366724.Beam.Region.space
