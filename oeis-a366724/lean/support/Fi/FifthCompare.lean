import FifthWindow
import FifthError
namespace A366724.Fifth
variable {x y z a b c d A B C D e : ℝ}

def Fits (e a b : ℝ) : Prop := |a| ≤ 3 ∧ |a-b| ≤ e

theorem atom (he : e ≤ 1) (p : Fits e a A) (r : Fits e b B) :
    -(7*e) ≤ a*b-A*B ∧ a*b-A*B ≤ 7*e := by
  have z : |A| ≤ 4 := by
    obtain ⟨h,k⟩ := abs_le.mp p.1
    obtain ⟨u,v⟩ := abs_le.mp p.2
    rw [abs_le]
    constructor <;> linarith only [h,k,u,v,he]
  exact abs_le.mp ((Fourth.dev p.2 r.2 z r.1).trans (by linarith))

set_option maxHeartbeats 1000000 in
theorem compare (he : 0 ≤ e) (lim : e ≤ 1)
    (p : Fits e a A) (r : Fits e b B) (t : Fits e c C) (s : Fits e d D) :
    |energy a b c d - energy A B C D| ≤ 200000*e := by
  have aa := atom lim p p
  have ab := atom lim p r
  have ac := atom lim p t
  have ad := atom lim p s
  have bb := atom lim r r
  have bc := atom lim r t
  have bd := atom lim r s
  have cc := atom lim t t
  have cd := atom lim t s
  have dd := atom lim s s
  unfold energy
  rw [abs_le]
  constructor <;> linarith only [he,aa.1,aa.2,ab.1,ab.2,ac.1,ac.2,ad.1,ad.2,bb.1,bb.2,
    bc.1,bc.2,bd.1,bd.2,cc.1,cc.2,cd.1,cd.2,dd.1,dd.2]

theorem evaluate (xp : 0 < x) (cap : 10^10*x ≤ 1) (zp : 0 ≤ z) (zu : z ≤ 4*x^6)
    (p : Fits (err z x) a (weighted z 0)) (r : Fits (err z x) b (weighted z x))
    (t : Fits (err z x) c (weighted z (2*x))) (s : Fits (err z x) d (weighted z (3*x))) :
    31704*x^10-14702000*z*x^2 ≤ 100000*energy a b c d ∧
    100000*energy a b c d ≤ 31709*x^10-14698000*z*x^2 := by
  have u := small xp cap zp
  have l : err z x ≤ 1 := by
    have g : x ≤ 1 := by linarith
    have f := mul_le_mul_of_nonneg_right zu (sq_nonneg x)
    linarith only [u,f,pow_le_one₀ xp.le g (n:=10),pow_le_one₀ xp.le g (n:=8)]
  have w : |energy a b c d-energyAt (weighted z) x| ≤ 200000*err z x :=
    compare (by unfold err;positivity) l p r t s
  obtain ⟨w1,w2⟩ := abs_le.mp w
  obtain ⟨j,k⟩ := model xp cap zp zu
  constructor <;> linarith only [w1,w2,u,j,k,mul_nonneg zp (sq_nonneg x),pow_nonneg xp.le 10]

end A366724.Fifth
#print axioms A366724.Fifth.evaluate
