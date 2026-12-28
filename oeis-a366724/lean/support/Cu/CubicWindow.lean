import Contact17Sizes
namespace A366724.Jet
open Series
variable {K S m t : ℕ} {x s : Vec ℤ}

def quartic (x : ℤ) := x^4 - 58*x^2 + 768*x

def Fits (K m t : ℕ) (x s : Vec ℤ) : Prop :=
  ∀ i, (0 ≤ x i ∧ x i ≤ 4*(K:ℤ)) ∧ (0 ≤ s i ∧ s i ≤ 9) ∧
    |quartic (x i) + 192*s i*x i - ((t:ℤ) + abscissa i*(192*m))| ≤ 100000

theorem Window.attach (h : Window K S m t) (p : Fits K m t x s)
    (q : Fine (root4 t) (192*m/root4 t^4)) (i : Index) :
    Point i (root4 t) (192*m/root4 t^4) (x i) (s i) := by
  obtain ⟨⟨xp,cap⟩,⟨sp,sb⟩,cost⟩ := p i
  have l : (x i:ℝ) ≤ 4*K := by exact_mod_cast cap
  have w : 0 ≤ (s i:ℝ) := by exact_mod_cast sp
  have v : (s i:ℝ) ≤ 9 := by exact_mod_cast sb
  refine ⟨q,by exact_mod_cast xp,l.trans (mul_le_mul_of_nonneg_left h.root.1
    (by norm_num)),?_,?_⟩
  · unfold fee
    rw [abs_le]
    constructor <;> linarith only [w,v]
  have e : (root4 t)^4*(1+(abscissa i:ℝ)*(192*m/root4 t^4)) =
      (t:ℝ)+abscissa i*(192*m) := by
    have y := q.yp
    conv => rhs;rw [← root4_pow t]
    field_simp
  unfold raw fee
  rw [e]
  have b : |((quartic (x i) + 192*s i*x i - ((t:ℤ) +
      abscissa i*(192*m)):ℤ):ℝ)| ≤ 100000 := by exact_mod_cast cost
  unfold quartic at b
  push_cast at b
  convert b using 2
  ring

theorem Window.conflict (h : Window K S m t) (p : Fits K m t x s)
    (far : 10^233*S < K) : K^14 < (10^17*S)^17 := by
  by_contra! no
  exact excludes (x:=x) (s:=s) (fun i ↦ (p i).2.1)
    (h.attach p (h.asymptotic far no))

end A366724.Jet
#print axioms A366724.Jet.Window.conflict
