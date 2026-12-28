import FlexNoise
import FlexFee
import FlexDeck

namespace A366724.Flex
open Seven (Token change cost tailX projected)
open Nine (width vel delta linear Eight dot tab U V)

structure Chain (k b d r : ℤ) (s t : ℤ → ℤ) : Prop where
  pk : 22000 ≤ k
  dc : Span k d
  bp : 0 ≤ b ∧ 10*b ≤ 121*k^2
  center : Token k d r
  zero : s 0=0
  tokens : ∀ i, |i| ≤ 4 → Token (k+i) (d+s i) (t i)
  hits : ∀ i, |i| ≤ 4 → cost (k+i) (d+s i) (t i)=cost k d r + change k b i

variable {k b d r a i j : ℤ} {s t : ℤ → ℤ} {q : Part}

namespace Chain
variable (p : Chain k b d r s t)
include p

theorem short (ip : |i| ≤ 4) : |s i| ≤ 30 := by
  have h := jump p.pk ip p.dc p.bp p.center (p.tokens i ip) (p.hits i ip)
  rwa [add_sub_cancel_left] at h

theorem strip (pt : Spot q k d) (ip : |i| ≤ 4) (jp : |j| ≤ 4)
    (l : 0 ≤ 10000*vel b d - width k d*a)
    (h : 10000*vel b d - width k d*a < width k d) :
    reach q i (s i) j (s j) a := by
  have kp := p.pk
  have ix := abs_le.mp ip
  have sx := abs_le.mp (p.short ip)
  obtain ⟨dl,du⟩ := p.dc
  have ht := (p.tokens i ip).2.2.2
  have tt := (p.tokens j jp).2.2.1
  have a0 := mul_le_mul_of_nonneg_left (show t i-t j ≤ k-d+34 by omega)
    (show 0 ≤ 24*d by omega)
  have b0 : 24*d*(t i-t j) ≤ width k d+816*k := by
    unfold width
    linarith only [a0,du,kp]
  have ci := (noise kp ip (p.short ip) p.dc (p.tokens i ip)).2
  have cj := (noise kp jp (p.short jp) p.dc (p.tokens j jp)).1
  have line : width k d*(s i-s j)-vel b d*(i-j)-6*k^2*(i^2-j^2) ≤ width k d+12616*k := by
    linarith only [linear (p.hits i ip),linear (p.hits j jp),ci,cj,b0]
  have jt := abs_le.mp jp
  have frac := (mul_le_mul_of_nonneg_right (show i-j ≤ 8 by omega) l).trans
    (mul_le_mul_of_nonneg_left h.le (by decide))
  have w := wide p.dc
  have r0 := mul_le_mul_of_nonneg_right kp (by omega : 0 ≤ k)
  unfold reach
  apply le_of_mul_le_mul_left _ (by linarith only [w,show 0 < k^2 by positivity] : 0 < width k d)
  linarith only [frac,line,hi_approx pt (i^2-j^2),w,r0,kp]

theorem shapes (pt : Spot q k d) : Nine.sites.map s ∈ table q := by
  obtain ⟨_,a,b,l,u⟩ := speed p.pk p.dc p.bp
  exact member q a b p.zero (fun _ _ x y ↦ p.strip pt x y l u)

theorem ceiling (ip : |i| ≤ 4) : 0 ≤ t i ∧ t i ≤ k-d+8 := by
  have kp := p.pk
  obtain ⟨dl,du⟩ := p.dc
  obtain ⟨b1,b2⟩ := p.bp
  have ww := wide p.dc
  have ix := abs_le.mp ip
  have ti := (p.tokens i ip).2.2
  have ei := (noise kp ip (p.short ip) p.dc (p.tokens i ip)).1
  have v : |vel b d| ≤ 7*k^2 := by
    have f := pow_le_pow_left₀ (by omega : 0 ≤ 66*k) dl 2
    have u := pow_le_pow_left₀ (by omega : 0 ≤ 100*d) du 2
    unfold vel
    rw [abs_le]
    constructor <;> linarith only [b1,b2,f,u,sq_nonneg k]
  have iv := Seven.I.times v (le_refl |i|)
  have sh : 7*|i| ≤ 6*i^2+3 := by
    have r := sq_nonneg (12*|i|-7)
    rw [← sq_abs i]
    linarith only [r]
  have step := mul_le_mul_of_nonneg_left sh (sq_nonneg k)
  have lo := p.center.2.2.2
  have u : -width k d ≤ 24*d*(t i-r) := by
    unfold width
    have t0 := ti.1
    linarith only [mul_le_mul_of_nonneg_left (show d-k ≤ t i-r by omega)
      (show 0 ≤ d by omega)]
  have a : -3 ≤ s i := by
    apply le_of_mul_le_mul_left _ (by linarith only [ww,show 0 < k^2 by positivity] : 0 < width k d)
    linarith only [u,ei,linear (p.hits i ip),neg_le_abs (vel b d*i),iv,step,ww,
      mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega),kp]
  omega

end Chain
end A366724.Flex
#print axioms A366724.Flex.Chain.shapes
#print axioms A366724.Flex.Chain.ceiling
