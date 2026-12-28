import GlyphTwo
import Mathlib.Tactic.GCongr
namespace A366724.Rowan.Glyph

def Has (a : Bin) (x : ℚ) := (a.lo:ℚ) ≤ S*x ∧ S*x ≤ a.hi

theorem pos : (0:ℚ) < S := by exact_mod_cast scale_pos

variable {x y u v d e : ℚ} {a b c l h r t : ℕ}

theorem floor (a b : ℕ) : ((a/b:ℕ):ℚ)*b ≤ a := by
  exact_mod_cast Nat.div_mul_le_self a b

theorem ceil (a : ℕ) (bp : 0 < b) : (a:ℚ) ≤ (rise a b:ℚ)*b := by
  have g := Nat.mod_lt a bp
  have q := Nat.mod_add_div a b
  have u : a ≤ rise a b*b := by rw [rise,add_mul,one_mul,mul_comm];omega
  exact_mod_cast u

theorem bracket (rp : 0 < r) (e₀ : x*d=y)
    (le : (l:ℚ) ≤ y) (he : y ≤ h) (re : (r:ℚ) ≤ d) (te : d ≤ t) :
    ((l/t:ℕ):ℚ) ≤ x ∧ x ≤ rise h r := by
  have dp : 0 < d := lt_of_lt_of_le (by exact_mod_cast rp) re
  constructor
  · apply le_of_mul_le_mul_right _ dp
    rw [e₀]
    exact (mul_le_mul_of_nonneg_left te (by positivity)).trans ((floor l t).trans le)
  apply le_of_mul_le_mul_right _ dp
  rw [e₀]
  exact he.trans ((ceil h rp).trans (mul_le_mul_of_nonneg_left re (by positivity)))

theorem limit {n m : ℕ} {x : ℚ} (xp : 0 ≤ x) (s : (n:ℚ)-m ≤ x) :
    ((n-m:ℕ):ℚ) ≤ x := by
  rcases le_total m n with a|a
  · rwa [Nat.cast_sub a]
  simpa only [Nat.sub_eq_zero_of_le a,Nat.cast_zero] using xp

theorem diff (a b : ℕ) : (a:ℚ)-b ≤ ((a-b:ℕ):ℚ) := by
  rcases le_total b a with w|w
  · rw [Nat.cast_sub w]
  rw [Nat.sub_eq_zero_of_le w,Nat.cast_zero]
  exact sub_nonpos.mpr (by exact_mod_cast w)

theorem plus_le (_u₀ : 0 ≤ u) (u₁ : u ≤ v) : plus (S:ℚ) u ≤ plus (S:ℚ) v := by
  generalize S=s
  unfold plus
  gcongr

theorem minus_le (u₀ : 0 ≤ u) (u₁ : u ≤ v) : minus (S:ℚ) u ≤ minus (S:ℚ) v := by
  generalize S=s
  unfold minus
  gcongr

theorem same_le (x₀ : 0 ≤ x) (x₁ : x ≤ y) (u₀ : 0 ≤ u) (u₁ : u ≤ v) :
    same (S:ℚ) x u ≤ same (S:ℚ) y v := by
  have yp := x₀.trans x₁
  have vp := u₀.trans u₁
  generalize S=s
  unfold same
  gcongr

theorem same_pos (a b : ℕ) : 0 < same S a b := by
  have p := scale_pos
  generalize S=s at *
  unfold same
  positivity

theorem same_nat (a b : ℕ) : ((same S a b:ℕ):ℚ)=same (S:ℚ) (a:ℚ) (b:ℚ) := by
  generalize S=s
  unfold same
  push_cast
  rfl

theorem exact_bin (p : 0 < b) : Has (exactBin a b) ((a:ℚ)/b) := by
  unfold Has exactBin
  generalize S=s
  simp only
  apply bracket (d:=(b:ℚ)) (y:=((a*s:ℕ):ℚ)) p
  · push_cast; field_simp
  · exact le_rfl
  · exact le_rfl
  · exact le_rfl
  exact le_rfl

end A366724.Rowan.Glyph
#print axioms A366724.Rowan.Glyph.bracket
#print axioms A366724.Rowan.Glyph.exact_bin

