import SpanMargin
import SpanBlock

namespace A366724.Beam
variable {t s : ℝ} {c : Chart} {r d b i : ℕ}

theorem plan_limits : ∀ c ∈ plan, 4 ≤ c.a ∧ c.b ≤ 2048 := by decide +kernel

theorem Zone.limit (e : Zone t s d) (j : t*d=2*r+d) (k : r ≤ 100000) :
    1 ≤ d ∧ d ≤ 57143 := by
  have a : 1 ≤ d := by exact_mod_cast e.dp
  have z : 7*(d:ℝ) ≤ 4*r := by
    have h := mul_le_mul_of_nonneg_right e.window.1 (Nat.cast_nonneg (α:=ℝ) d)
    linarith only [j,h]
  have w : 7*d ≤ 4*r := by exact_mod_cast z
  omega

theorem index_low (j : t*d=2*r+d) (a : (c.a:ℝ) ≤ t) : start c d ≤ r := by
  have q : c.a*d ≤ 2*r+d := by
    exact_mod_cast (mul_le_mul_of_nonneg_right a (Nat.cast_nonneg (α:=ℝ) d)).trans_eq j
  unfold start
  rw [Nat.sub_mul,one_mul];omega

theorem Zone.upper (e : Zone t s d) (j : t*d=2*r+d) (k : r ≤ 100000)
    (a : t < c.b) : r < stop c d := by
  have u := (e.limit j k).1
  have p : 0 < (d:ℝ) := by exact_mod_cast u
  have g : 2*r+d < c.b*d := by exact_mod_cast j.symm.trans_lt (mul_lt_mul_of_pos_right a p)
  have z : ((2:ℝ)*r+d)*((2:ℝ)*r+d) ≤ 1500001*d := by
    rw [← j]
    have y := mul_le_mul_of_nonneg_right e.range.1 (sq_nonneg (d:ℝ))
    linarith only [y,mul_le_mul_of_nonneg_right e.yhi p.le,p]
  have m : 2*r+d ≤ Nat.sqrt (1500001*d) :=
    Nat.le_sqrt.mpr (by exact_mod_cast z)
  unfold stop
  rw [Nat.sub_mul,one_mul];omega

theorem Zone.active (e : Zone t s d) (a : t < c.b) : 180000 ≤ 3*c.b^2*d := by
  have g := pow_le_pow_left₀ (show 0 ≤ t by linarith only [e.tp]) a.le 2
  have q : (180000:ℝ) ≤ 3*(c.b:ℝ)^2*d := by
    linarith only [e.ylo,mul_le_mul_of_nonneg_right g (Nat.cast_nonneg (α:=ℝ) d),
      mul_le_mul_of_nonneg_right e.range.2 (Nat.cast_nonneg (α:=ℝ) d)]
  exact_mod_cast q

theorem convert_arg (u : 0 < d) (h : 4 ≤ c.a) (e : t*d=2*r+d)
    (v : r=start c d+i) : angle c d i=t := by
  have y := offset_id (c:=c) (by omega) d i
  rw [← v] at y
  have k : (c.a:ℝ)*d+argument c d i=2*r+d := by exact_mod_cast y
  unfold angle
  field_simp
  linarith only [k,e]

theorem will_check (h : all d=true) (e : Zone t s d)
    (j : t*d=2*r+d) (y : (d:ℝ)*s=2*b+1) (k : r ≤ 100000) : verify r d b=true := by
  obtain ⟨a,l⟩ := e.limit j k
  obtain ⟨c,u,g,f,v⟩ := available passed (by
    exact_mod_cast (show 4 ≤ t by linarith only [e.window.1])) e.window.2.1
  obtain ⟨p,q⟩ := plan_limits c u
  have z := index_low j f
  have w := e.upper j k v
  have s0 := e.active v
  have m := List.all_eq_true.mp h c u
  rw [run,if_pos (show good c d=true by simp [good,s0,z.trans_lt w]),
    Bool.and_eq_true,decide_eq_true_eq] at m
  let i := r-start c d
  have u1 : r=start c d+i := by unfold i;omega
  have z1 : i < len c d := by unfold len;omega
  have val : Region c d := ⟨g,p,q,a,by omega,m.1.1⟩
  have ang := convert_arg a p j u1
  have y0 := val.near z1 (ang.symm ▸ e) y
  have chk := m.2
  rw [val.assembled] at chk
  rw [u1]
  exact select val.num m.1.2 (fun _ l ↦ val.space l m.1.2) z1 y0.1 y0.2 chk

end A366724.Beam
#print axioms A366724.Beam.will_check

