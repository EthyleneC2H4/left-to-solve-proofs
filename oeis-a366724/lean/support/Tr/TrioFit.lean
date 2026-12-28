import TrioLoad
namespace A366724.Trio
variable {x y w d a b c z : ℕ} {p q r : ℤ} {h : Const}

def fit (h : Const) (a b z : ℕ) (p q r : ℤ) : Prop :=
  0 < a ∧ 0 < z ∧ z^5 ≤ a^3 ∧ (p+q+r)%2=1 ∧
    (32*(a:ℤ)*z)*b*residue h p q r+(h.t:ℤ)*(|q|+|r|)*(512*z+a) < 32*(a:ℤ)*z*h.t

theorem integer (o : Odd x ∧ Odd y ∧ Odd w) (h : (p+q+r)%2=1) :
    1 ≤ |(p:ℝ)*x+q*y+r*w| := by
  obtain ⟨⟨i,e⟩,⟨j,f⟩,⟨k,g⟩⟩ := o
  have a : 1 ≤ |p*(x:ℤ)+q*y+r*w| := by
    rw [e,f,g]
    push_cast
    rw [show p*(2*(i:ℤ)+1)+q*(2*(j:ℤ)+1)+r*(2*(k:ℤ)+1)=
      2*(p*i+q*j+r*k)+(p+q+r) by ring]
    exact Int.add_one_le_of_lt (abs_pos.mpr (by omega))
  exact_mod_cast a

theorem test (validity : valid h) (g : fit h a b z p q r) (l : a ≤ x) (u : x ≤ b)
    (s : Target x y w d) : False := by
  obtain ⟨ap,zp,lo,odd,ec⟩ := g
  have tp := validity.1
  have t := coeff validity p q r
  obtain ⟨fy,fw⟩ := fees s lo l
  have amount := integer s.odds odd
  have sum := double (T:=((p:ℝ)+q*root 2+r*root 3)*x)
    (le_refl |(q:ℝ)*(y-root 2*x)|) (le_refl |(r:ℝ)*(w-root 3*x)|)
  rw [show ((p:ℝ)+q*root 2+r*root 3)*x+q*(y-root 2*x)+r*(w-root 3*x)=
       p*x+q*y+r*w by ring,abs_mul,abs_mul,abs_mul,
       abs_of_nonneg (Nat.cast_nonneg x : (0:ℝ) ≤ x)] at sum
  have tx : (h.t:ℝ)*|p+q*root 2+r*root 3| *x ≤ (residue h p q r:ℝ)*b := by
    have z0 := mul_nonneg (Nat.cast_nonneg h.t : (0:ℝ) ≤ h.t)
      (abs_nonneg ((p:ℝ)+q*root 2+r*root 3))
    exact mul_le_mul t (by exact_mod_cast u) (by positivity) (z0.trans t)
  have bound : (32*(a:ℝ)*z)*b*residue h p q r+(h.t:ℝ)*(|q|+|r|:ℝ)*(512*z+a) <
      32*(a:ℝ)*z*h.t := by exact_mod_cast ec
  have t1 := mul_le_mul_of_nonneg_left (amount.trans sum)
    (by positivity : 0 ≤ 32*(a:ℝ)*z*h.t)
  have t2 := mul_le_mul_of_nonneg_left tx (by positivity : 0 ≤ 32*(a:ℝ)*z)
  have t3 := mul_le_mul_of_nonneg_left fy (by positivity : 0 ≤ (h.t:ℝ)*|q|)
  have t4 := mul_le_mul_of_nonneg_left fw (by positivity : 0 ≤ (h.t:ℝ)*|r|)
  push_cast at t3 t4 bound
  linarith only [t1,t2,t3,t4,bound]

def Empty (a b : ℕ) : Prop :=
  ∀ x y w d : ℕ, Target x y w d → a ≤ x → x ≤ b → False

theorem band (s : valid h) (ok : fit h a b z p q r) : Empty a b :=
  fun _ _ _ _ t l u ↦ test s ok l u t

theorem fuse (u : Empty a b) (v : Empty b c) : Empty a c := by
  intro x y w d t l h
  rcases le_total x b with h0|h0
  · exact u _ _ _ _ t l h0
  exact v _ _ _ _ t h0 h

end A366724.Trio
#print axioms A366724.Trio.band
#print axioms A366724.Trio.fuse
