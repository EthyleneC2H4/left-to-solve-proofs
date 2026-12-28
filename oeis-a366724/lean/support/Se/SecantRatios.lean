import SecantBlocks
namespace A366724.Secant
open A366724.Contact
variable {a m d p q i j w : ℕ}

theorem restrict {u v : ℕ} (hu : 0 < u) (hv : 0 < v)
    (cop : v.Coprime u) (t : u*(v+1*u)*(v+2*u) ∣ 48) :
    u=1 ∧ (v=1 ∨ v=2) := by
  have g := Nat.le_of_dvd (by decide) t
  have p : u < 3 := by
    by_contra! bad
    have z := Nat.mul_le_mul (Nat.mul_le_mul bad (show 4 ≤ v+1*u by omega))
      (show 7 ≤ v+2*u by omega)
    omega
  have k : v < 6 := by
    by_contra! bad
    have z := Nat.mul_le_mul (Nat.mul_le_mul hu (show 7 ≤ v+1*u by omega))
      (show 8 ≤ v+2*u by omega)
    omega
  have f : ∀ a : Fin 3, ∀ b : Fin 6, 0 < a.val → 0 < b.val → b.val.Coprime a.val →
      a.val*(b.val+1*a.val)*(b.val+2*a.val) ∣ 48 →
      a.val=1 ∧ (b.val=1 ∨ b.val=2) := by decide +kernel
  exact f ⟨u,p⟩ ⟨v,k⟩ hu hv cop t

theorem two_scales (hp : p.Prime) (hq : q.Prime) (e : Hit a m d)
    (z : total a m d ∣ p^2*q) :
    (d=m ∨ d=2*m) ∧ (m=p ∨ m=2*p) ∧ q > 6250 := by
  obtain ⟨y,yp,r,w⟩ := Solution.square_pair e hp hq z
  have k : pack m d ∣ 48 := by
    have j := (dvd_mul_left _ _).trans w
    rw [mul_comm 24] at j
    have l : pack m d ∣ (pack m d).gcd (V m d)*24 :=
      dvd_gcd_mul_of_dvd_mul j
    exact l.trans (mul_dvd_mul (Solution.packed_coprime e) (dvd_refl 24))
  obtain ⟨u,v⟩ := restrict e.up (Solution.vp e) e.primitive k
  have c : y ≤ 2 := by
    have t := Nat.le_of_dvd (Nat.mul_pos (by decide) (Solution.vp e)) w
    unfold pack factor at t
    rcases v with l|l
    · rw [u,l] at t
      nlinarith only [t]
    rw [u,l] at t
    nlinarith only [t]
  obtain ⟨a1,b1,_⟩ := decomp m d
  rw [u,mul_one] at a1
  have f := (Solution.prime_times e hp hq z).2.2.2
  have t := Filters.beyond e
  refine ⟨?_,?_,by omega⟩
  · rcases v with l|l <;> rw [l] at b1 <;> omega
  rcases (show y=1 ∨ y=2 by omega) with l|l <;> rw [l] at r <;> omega

theorem cube_case {b c k : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b-Q a=24*(k:ℤ)) (r : Q c-Q b=24*(k:ℤ))
    (hp : p.Prime) (hq : q.Prime) (z : k ∣ p^2*q) :
    (b-a=2*(c-b) ∨ b-a=3*(c-b)) ∧ (c-b=p ∨ c-b=2*p) ∧ q > 6250 := by
  obtain ⟨d,m,rfl,rfl,e,rfl⟩ := recover ha ab bc l r
  obtain ⟨u,v,w⟩ := two_scales hp hq e z
  exact ⟨by omega,by omega,w⟩

end A366724.Secant
#check @A366724.Secant.cube_case
#print axioms A366724.Secant.two_scales
#print axioms A366724.Secant.cube_case
