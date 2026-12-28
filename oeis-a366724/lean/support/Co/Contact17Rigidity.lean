import Contact17Lattice
namespace A366724.Jet
variable {a b d i j : ℤ} {u z : ℝ}

theorem vanish {k : ℤ} (h : |(k:ℝ)| < 1) : k=0 := by
  have v : |k| < 1 := by exact_mod_cast h
  rw [abs_lt] at v
  omega

theorem diophantine (dd : |d| ≤ 18)
    (h : |b3*i-a3*shift*d| < 1/10000) : i=0 ∧ d=0 := by
  rw [abs_lt] at h
  unfold b3 a3 shift at h
  push_cast at h
  have zero : 28393440150343*i-115269814662889223927894850*d=0 := by
    apply vanish
    push_cast
    rw [abs_lt]
    constructor <;> linarith only [h]
  let t := 24338672936957*i-98808538300696888325986943*d
  have w : d=28393440150343*t := by
    unfold t
    linarith only [zero]
  have e : t=0 := by
    rw [abs_le] at dd
    rcases lt_trichotomy t 0 with p|p|p
    · have v : t ≤ -1 := Int.le_sub_one_of_lt p
      linarith only [v,w,dd]
    · exact p
    · have v : 1 ≤ t := Int.add_one_le_of_lt p
      linarith only [v,w,dd]
  rw [e,mul_zero] at w
  exact ⟨by linarith only [zero,w],w⟩

structure Narrow (u z : ℝ) : Prop where
  zp : 0 < z
  top : 10^150*z ≤ 1
  up : 1 ≤ 10^21*u
  low : 10^100*(u*z) ≤ 1
  high : 10^150*(u^3*z^2) ≤ 1

theorem sizes (h : Narrow u z) (ha : |a| ≤ 9) (hb : |b| ≤ 9) (hd : |d| ≤ 18) :
    |z*P a b| ≤ 1/10^120 ∧ |z*Q a b| ≤ 1/10^120 ∧ |z*shift*d| ≤ 1/10^120 := by
  have pa : |(a:ℝ)| ≤ 9 := by exact_mod_cast ha
  have pb : |(b:ℝ)| ≤ 9 := by exact_mod_cast hb
  have pd : |(d:ℝ)| ≤ 18 := by exact_mod_cast hd
  have r := mul_le_mul_of_nonneg_left pa h.zp.le
  have s := mul_le_mul_of_nonneg_left pb h.zp.le
  have k := mul_le_mul_of_nonneg_left pd h.zp.le
  rw [← abs_of_pos h.zp,← abs_mul,abs_of_pos h.zp,abs_le] at r s k
  unfold P Q shift
  push_cast
  simp only [abs_le]
  exact ⟨⟨by linarith only [r,s,h.top],by linarith only [r,s,h.top]⟩,
    ⟨by linarith only [r,s,h.top],by linarith only [r,s,h.top]⟩,
    ⟨by linarith only [k,h.top],by linarith only [k,h.top]⟩⟩

end A366724.Jet
#print axioms A366724.Jet.diophantine
#print axioms A366724.Jet.sizes
