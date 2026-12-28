import WispMono

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

structure Stream (f g l r : Poly) (x y u v : ℂ → ℂ) : Prop where
  xx : Short x
  yy : Short y
  mu : AnalyticAt ℂ u 0
  mv : AnalyticAt ℂ v 0
  localEq : ∀ᶠ z in 𝓝 0, Orchid.At f g l r x y u v z

variable {x y u v : ℂ → ℂ} {p f g l r : Poly}

theorem flow_order (s : Stream f g l r x y u v) (p : Poly) :
    analyticOrderAt (deriv (line p x y)) 0 ≤ analyticOrderAt (line (cross p f g) x y) 0 := by
  let t := line (px p) x y*u-line (py p) x y*v
  have a : AnalyticAt ℂ t 0 :=
    ((regular _ s.xx.reg s.yy.reg).mul s.mu).sub ((regular _ s.xx.reg s.yy.reg).mul s.mv)
  have e : line (cross p f g) x y =ᶠ[𝓝 0] deriv (line p x y)*t :=
    s.localEq.mono fun _ k ↦ k.factor p
  rw [analyticOrderAt_congr e,analyticOrderAt_mul (regular _ s.xx.reg s.yy.reg).deriv a]
  exact le_self_add

theorem sum_order (s : Stream f g l r x y u v) {t : Polynomial ℚ} {a b : Poly}
    (e : C t=p*a+cross p f g*b) (z : line p x y 0=0) :
    analyticOrderAt (deriv (line p x y)) 0 ≤
      analyticOrderAt (fun z ↦ aeval (x z) t) 0 := by
  rw [← line_C t x y,e,line_add,line_mul,line_mul]
  apply le_trans _ le_analyticOrderAt_add
  rw [analyticOrderAt_mul (regular _ s.xx.reg s.yy.reg) (regular _ s.xx.reg s.yy.reg),
    analyticOrderAt_mul (regular _ s.xx.reg s.yy.reg) (regular _ s.xx.reg s.yy.reg)]
  have h := (regular p s.xx.reg s.yy.reg).analyticOrderAt_deriv_add_one
  simp only [z,sub_zero] at h
  exact le_min ((le_self_add.trans_eq h).trans le_self_add)
    ((flow_order s p).trans le_self_add)

theorem one (s : Stream f g l r x y u v) {t : Polynomial ℚ} {a b : Poly}
    (e : C t=p*a+cross p f g*b) (n : t ≠ 0) :
    analyticOrderAt (line p x y) 0 ≤ ((2*rootsAt t (x 0)+1:ℕ):ℕ∞) := by
  by_cases z : line p x y 0=0
  · have l := (sum_order s e z).trans (mono s.xx n)
    have w := (regular p s.xx.reg s.yy.reg).analyticOrderAt_deriv_add_one
    simp only [z,sub_zero] at w
    rw [← w,Nat.cast_succ]
    exact add_le_add_left l 1
  rw [analyticOrderAt_eq_zero.mpr (Or.inr z)]
  exact zero_le

end
end A366724.Wisp
#print axioms A366724.Wisp.flow_order
#print axioms A366724.Wisp.one
