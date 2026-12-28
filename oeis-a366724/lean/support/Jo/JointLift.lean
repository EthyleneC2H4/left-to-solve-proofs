import JointCore
namespace A366724.Joint

def Extended (n r : ℕ) :=
  ∃ a b : ℕ, ∃ t : ℤ,
    pair t (r*a^n) ∧ (↑(48/r):ℤ)*b^n=chord t (r*a^n)

theorem Extended.model {n r : ℕ} (h : Extended n r) : Model n r := by
  obtain ⟨a,b,t,u,v⟩ := h
  exact ⟨a,b,elimination u v⟩

theorem lift {t m n w : ℕ} (e : pair t m) (p : 0 < m) (o : ¬2 ∣ t+m)
    (h : quartic ((t:ℤ)-m)=384*(w:ℤ)^n) : ∃ r ∈ units, Extended n r := by
  have z : (m:ℤ)*chord (t:ℤ) m=48*(w:ℤ)^n := by linarith only [h,factor e]
  have a : 0 ≤ chord (t:ℤ) m := by
    apply nonneg_of_mul_nonneg_right _ (by exact_mod_cast p : (0:ℤ) < m)
    rw [z];positivity
  let g := (chord (t:ℤ) m).toNat
  have b : (g:ℤ)=chord (t:ℤ) m := Int.toNat_of_nonneg a
  have l : m.gcd g ∣ 4 := by
    have j := joint e
    rwa [← b,Int.gcd_natCast_natCast] at j
  rw [← b] at z
  obtain ⟨a,c,u,v,y,d,k,f,r,s⟩ := prepare l o b
    (show m*g=48*w^n by exact_mod_cast z)
  obtain ⟨i,j,z1⟩ := three r s
  have p1 : a*3 ∈ units := by rcases d with rfl|rfl|rfl <;> decide
  have p2 : a ∈ units := by rcases d with rfl|rfl|rfl <;> decide
  obtain ⟨w1,w2⟩ : 48/(a*3)=c ∧ 48/a=c*3 := by
    rcases d with rfl|rfl|rfl <;> norm_num <;> omega
  have finish (t0 : ℕ) (h : m=t0*i^n) (v : g=48/t0*j^n) : Extended n t0 := by
    have m0 : (m:ℤ)=t0*(i:ℤ)^n := by exact_mod_cast h
    have g0 : (g:ℤ)=(↑(48/t0):ℤ)*j^n := by exact_mod_cast v
    exact ⟨i,j,t,by rwa [← m0],by rwa [← m0,← g0]⟩
  rcases z1 with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact ⟨_,p1,finish _ (by rw [k,mul_assoc]) (by rw [w1,f])⟩
  exact ⟨_,p2,finish _ k (by rw [w2,f,mul_assoc])⟩

end A366724.Joint
#print axioms A366724.Joint.lift
