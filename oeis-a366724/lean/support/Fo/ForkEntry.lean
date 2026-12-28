import ForkRestore
namespace A366724.Fork

def certify (a u v g : ℤ) (p : ℚ) : Prop :=
  ∃ r : ℤ, 0 < r ∧ r ∣ 3*v ∧ 2*a+1=r*p.num ∧ g=r*p.den ∧
    r^3 * base u v p.num p.den =
      29*r*(v*p.num+(v^2-2*u^2)*p.den)-192*v

variable {a u v g : ℤ}

theorem closes (h : 0 < v) (p : ℚ) (r : certify a u v g p) : AP a u v g := by
  obtain ⟨t,_,_,e,f,k⟩ := r
  have l : plane u v (Z a u v g) g=0 := by
    rw [identity]
    unfold Z
    rw [e,f,homogeneous,k]
    ring
  have b := translate a u v g
  rw [l,mul_zero] at b
  exact sub_eq_zero.mp ((mul_eq_zero.mp b).resolve_left (by positivity))

theorem recorded (p : 0 < g) (l : 0 < v) (h : AP a u v g) {q : ℚ}
    (e : fraction a g=q) : certify a u v g q := by
  obtain ⟨r,f,x,y⟩ := numerator p e
  obtain ⟨u,v⟩ := residue p l h x y
  exact ⟨r,f,u,x,y,v⟩

theorem exact_cf (p : 0 < a) (h : Ray u v g) (l : 6 ≤ u)
    {t : ℝ} (r : limit u v t) :
    AP a u v g ↔ ∃ n : ℕ, certify a u v g ((direction u v t).convergent n) := by
  constructor
  · intro f
    obtain ⟨n,e⟩ := converges p h f l r
    exact ⟨n,recorded h.gp h.vp f e⟩
  rintro ⟨n,e⟩
  exact closes h.vp _ e

theorem cf_ray (up : 6 ≤ u) (vp : 0 < v) (side : 10*v < 43*u) :
    ∃ t : ℝ, limit u v t ∧ (∀ y : ℝ, limit u v y → t=y) ∧
      ∀ a g : ℤ, 0 < a → 0 < g → 100 ≤ u*g →
      (AP a u v g ↔ ∃ n : ℕ, certify a u v g ((direction u v t).convergent n)) := by
  have p : 0 < u := by omega
  have x : (0:ℝ) < u := by exact_mod_cast p
  have y : (0:ℝ) < v := by exact_mod_cast vp
  obtain ⟨t,r⟩ := exists_limit x y
  exact ⟨t,r,fun _ ↦ unique_limit x y r,
    fun _ _ a b c ↦ exact_cf a ⟨p,vp,b,side,c⟩ up r⟩

end A366724.Fork
#check @A366724.Fork.cf_ray
#print axioms A366724.Fork.cf_ray
#print axioms A366724.Fork.exact_cf
