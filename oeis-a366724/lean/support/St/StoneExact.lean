import StoneRecover

namespace A366724.Stone
variable {a b c g : ℤ}

def P (a : ℤ) := (a-1)*(a^3+3*a^2-10*a+72)
def der (a : ℤ) := 2*a^3+3*a^2-13*a+41

theorem center (a : ℤ) : f (2*a+1)=16*P a+1863 ∧ d (2*a+1)=4*der a := by
  unfold f Wedge.poly d Wedge.slope der P
  constructor <;> ring

theorem parity (a : ℤ) : IsCoprime (der a) (2:ℤ) := by
  apply IsCoprime.symm
  apply co Nat.prime_two
  intro s
  have k : 2 ∣ a*(a-1) := by
    by_cases h : 2 ∣ a
    · exact dvd_mul_of_dvd_left h _
    exact dvd_mul_of_dvd_right (by omega : 2 ∣ a-1) _
  have z : (2:ℤ) ∣ 41 := by
    rw [show 41=der a-(2*(a^3-5*a)+3*(a*(a-1))) by unfold der;ring]
    exact dvd_sub s (dvd_add (dvd_mul_right _ _) (dvd_mul_of_dvd_right k _))
  contradiction

theorem forward (h : P a+P c=2*P b)
    (x : g ∣ der a) (y : g ∣ der b) (z : g ∣ der c) :
    g ∣ b-a ∧ g ∣ c-b := by
  have p : f (2*a+1)+f (2*c+1)=2*f (2*b+1) := by
    rw [(center a).1,(center c).1,(center b).1]
    linear_combination 16*h
  have q := (parity a).of_isCoprime_of_dvd_left x
  obtain ⟨l,r⟩ := down p q (by rw [(center a).2];exact dvd_mul_of_dvd_right x _)
    (by rw [(center b).2];exact dvd_mul_of_dvd_right y _)
    (by rw [(center c).2];exact dvd_mul_of_dvd_right z _)
  rw [show 2*b+1-(2*a+1)=2*(b-a) by ring] at l
  rw [show 2*c+1-(2*b+1)=2*(c-b) by ring] at r
  exact ⟨q.dvd_of_dvd_mul_left l,q.dvd_of_dvd_mul_left r⟩

theorem transfer (w : g ∣ b-a) (x : g ∣ der a) : g ∣ der b := by
  rw [show der b=der a+(b-a)*(2*(b^2+b*a+a^2)+3*(b+a)-13) by unfold der;ring]
  exact dvd_add x (dvd_mul_of_dvd_left w _)

theorem equivalent (h : P a+P c=2*P b) :
    (g ∣ der a ∧ g ∣ der b ∧ g ∣ der c) ↔
    (g ∣ der a ∧ g ∣ b-a ∧ g ∣ c-b) := by
  constructor
  · rintro ⟨u,v,w⟩
    exact ⟨u,forward h u v w⟩
  rintro ⟨u,v,w⟩
  exact ⟨u,transfer v u,transfer w (transfer v u)⟩

def common (a b c : ℤ) := Int.gcd (Int.gcd a b) c

theorem factor : g ∣ (common a b c:ℤ) ↔ (g ∣ a ∧ g ∣ b ∧ g ∣ c) := by
  constructor
  · intro h
    have x : g ∣ (a.gcd b:ℤ) := h.trans (Int.gcd_dvd_left _ _)
    exact ⟨x.trans (Int.gcd_dvd_left _ _),x.trans (Int.gcd_dvd_right _ _),
      h.trans (Int.gcd_dvd_right _ _)⟩
  rintro ⟨x,y,z⟩
  exact Int.dvd_coe_gcd (Int.dvd_coe_gcd x y) z

theorem exact_gcd (h : P a+P c=2*P b) :
    common (der a) (der b) (der c)=common (der a) (b-a) (c-b) := by
  apply Nat.dvd_antisymm
  · apply Int.ofNat_dvd.mp
    rw [factor,← equivalent h,← factor]
  apply Int.ofNat_dvd.mp
  rw [factor,equivalent h,← factor]

end A366724.Stone
#print axioms A366724.Stone.parity
#print axioms A366724.Stone.exact_gcd
