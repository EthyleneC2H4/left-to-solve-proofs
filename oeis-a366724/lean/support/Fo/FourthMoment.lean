import FourthError
namespace A366724.Fourth
variable {x a b c d l r s z : ℝ}

structure Window (x l s r : ℝ) : Prop where
  first : |l-u x| ≤ 5*x^7
  second : |s-v x| ≤ 4*x^8
  third : |r-w x| ≤ 4096*x^9

theorem combine (xp : 0 < x) (cap : 8192*x ≤ 1)
    (zp : 0 ≤ z) (zu : z ≤ 4*x^6)
    (a1 : |a-recenter z 0| ≤ 512*x^9)
    (b1 : |b-recenter z x| ≤ 512*x^9)
    (c1 : |c-recenter z (2*x)| ≤ 512*x^9)
    (d1 : |d-recenter z (3*x)| ≤ 512*x^9) :
    Window x (c-b) (b+c-a-d) (d-3*c+3*b-a) := by
  obtain ⟨p1,p2,p3⟩ := stencil x
  obtain ⟨u1,u2,u3⟩ := bias x
  have f := mul_le_mul_of_nonneg_right cap (pow_nonneg xp.le 7)
  have g := mul_le_mul_of_nonneg_right cap (pow_nonneg xp.le 8)
  have i := mul_le_mul_of_nonneg_right zu xp.le
  have j := mul_le_mul_of_nonneg_right zu (sq_nonneg x)
  have l1 := congrArg (fun t : ℝ ↦ z*t) u1
  have l2 := congrArg (fun t : ℝ ↦ z*t) u2
  have l3 := congrArg (fun t : ℝ ↦ z*t) u3
  unfold recenter at a1 b1 c1 d1
  rw [abs_le] at a1 b1 c1 d1
  constructor
  · rw [abs_le]
    constructor <;> linarith only [p1,l1,c1.1,c1.2,b1.1,b1.2,f,g,i,j,
      mul_nonneg zp xp.le,mul_nonneg zp (sq_nonneg x),pow_nonneg xp.le 7,pow_nonneg xp.le 8]
  · rw [abs_le]
    constructor <;> linarith only [p2,l2,c1.1,c1.2,b1.1,b1.2,a1.1,a1.2,d1.1,d1.2,g,j,
      mul_nonneg zp (sq_nonneg x),pow_nonneg xp.le 8]
  rw [abs_le]
  constructor <;> linarith only [p3,l3,c1.1,c1.2,b1.1,b1.2,a1.1,a1.2,d1.1,d1.2]

theorem close (xp : 0 < x) (cap : 8192*x ≤ 1) (f : Window x l s r) :
    |s| ≤ 2*x^2 ∧ |r| ≤ 2*x^3 := by
  obtain ⟨_,v1,w1⟩ := sizes xp cap
  have y := pow_le_pow_left₀ (by positivity) cap 6
  have g := mul_le_mul_of_nonneg_right y (sq_nonneg x)
  have h := mul_le_mul_of_nonneg_right y (pow_nonneg xp.le 3)
  have a := abs_le.mp f.second
  have b := abs_le.mp f.third
  rw [abs_le] at v1 w1
  constructor
  · rw [abs_le]
    constructor <;> linarith only [a.1,a.2,v1.1,v1.2,g,pow_nonneg xp.le 8]
  rw [abs_le]
  constructor <;> linarith only [b.1,b.2,w1.1,w1.2,h,pow_nonneg xp.le 9]

end A366724.Fourth
#print axioms A366724.Fourth.combine
#print axioms A366724.Fourth.close
