import NineLine

namespace A366724.Nine
open Seven
variable {k b d r i j a : ℤ} {s t : ℤ → ℤ}

def high (x : ℤ) := max (10850*x) (11308*x)
def reach (x y u v a : ℤ) :=
  10000*(y-v)-(x-u)*a ≤ high (x^2-u^2)+10060

structure Match (k b d r : ℤ) (s t : ℤ → ℤ) : Prop where
  pk : 1000000 ≤ k
  dc : Period k d
  bp : 10*|b| ≤ 61*k^2
  center : Token k d r
  zero : s 0=0
  tokens : ∀ i, |i| ≤ 4 → Token (k+i) (d+s i) (t i)
  hits : ∀ i, |i| ≤ 4 → cost (k+i) (d+s i) (t i) = cost k d r+change k b i

theorem speed (kp : 1000000 ≤ k) (dc : Period k d) (bp : 10*|b| ≤ 61*k^2) :
    ∃ a : ℤ, -22000 ≤ a ∧ a ≤ 2300 ∧
      0 ≤ 10000*vel b d - width k d*a ∧ 10000*vel b d - width k d*a < width k d := by
  have wp : 0 < width k d := lt_of_lt_of_le (by positivity) (width_pos kp dc)
  obtain ⟨w,z⟩ := velocity kp dc bp
  let a := (10000*vel b d)/width k d
  have l := Int.emod_nonneg (10000*vel b d) wp.ne'
  have u := Int.emod_lt_of_pos (10000*vel b d) wp
  rw [Int.emod_def] at l u
  refine ⟨a,(Int.le_ediv_iff_mul_le wp).mpr w,?_,l,u⟩
  apply le_of_mul_le_mul_left _ wp
  unfold a
  linarith only [l,z]

theorem hi_approx (kp : 1000000 ≤ k) (dc : Period k d) (x : ℤ) :
    60000*k^2*x ≤ width k d*high x := by
  obtain ⟨a,b⟩ := accel dc
  have wp : 0 ≤ width k d := le_trans (by positivity) (width_pos kp dc)
  rcases le_total 0 x with z|z
  · exact (mul_le_mul_of_nonneg_right b z).trans ((by ring :
      11308*width k d*x=width k d*(11308*x)).le.trans (mul_le_mul_of_nonneg_left
        (le_max_right _ _) wp))
  exact (mul_le_mul_of_nonpos_right a z).trans ((by ring :
    10850*width k d*x=width k d*(10850*x)).le.trans (mul_le_mul_of_nonneg_left
      (le_max_left _ _) wp))

namespace Match
variable (q : Match k b d r s t)
include q

theorem short (ip : |i| ≤ 4) : |s i| ≤ 30 := by
  have h := disp q.pk ip q.dc q.bp q.center (q.tokens i ip) (q.hits i ip)
  rwa [add_sub_cancel_left] at h

theorem strip (ip : |i| ≤ 4) (jp : |j| ≤ 4)
    (l : 0 ≤ 10000*vel b d - width k d*a)
    (h : 10000*vel b d - width k d*a < width k d) :
    reach i (s i) j (s j) a := by
  have kp := q.pk
  have ix := abs_le.mp ip
  have sx := abs_le.mp (q.short ip)
  have ds := q.dc
  obtain ⟨dl,du⟩ := ds
  have ht := (q.tokens i ip).2.2.2
  have tt := (q.tokens j jp).2.2.1
  have t0 : t i-t j ≤ k-d+34 := by omega
  have a0 := mul_le_mul_of_nonneg_left t0 (show 0 ≤ 24*d by omega)
  have b0 : 24*d*(t i-t j) ≤ width k d+816*k := by
    unfold width
    linarith only [a0,du,kp]
  have ci := (abs_le.mp (error kp ip (q.short ip) q.dc (q.tokens i ip))).2
  have cj := (abs_le.mp (error kp jp (q.short jp) q.dc (q.tokens j jp))).1
  have line : width k d*(s i-s j)-vel b d*(i-j)-6*k^2*(i^2-j^2) ≤ width k d+16816*k := by
    linarith only [linear (q.hits i ip),linear (q.hits j jp),ci,cj,b0]
  have jt := abs_le.mp jp
  have frac := (mul_le_mul_of_nonneg_right (show i-j ≤ 8 by omega) l).trans
    (mul_le_mul_of_nonneg_left h.le (by decide))
  have w := width_pos kp q.dc
  have r0 := mul_le_mul_of_nonneg_right kp (by omega : 0 ≤ k)
  unfold reach
  apply le_of_mul_le_mul_left _ (lt_of_lt_of_le (by positivity : 0 < 5*k^2) w)
  linarith only [frac,line,hi_approx kp q.dc (i^2-j^2),w,r0,kp]

end Match
theorem limits (ip : |i| ≤ 4) (l : -22000 ≤ a) (h : a ≤ 2300)
    (p : reach i b 0 0 a) (q : reach 0 0 i b a) : -2 ≤ b ∧ b ≤ 27 := by
  obtain ⟨il,iu⟩ := abs_le.mp ip
  interval_cases i <;> norm_num [reach,high] at p q <;> omega

end A366724.Nine
#print axioms A366724.Nine.speed
#print axioms A366724.Nine.Match.strip
#print axioms A366724.Nine.limits
