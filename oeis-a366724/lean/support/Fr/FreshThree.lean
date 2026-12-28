import FreshForce
namespace A366724.Fresh
open Contact Secant

variable {a m d p q r w : ℕ}

def raw (m d : ℕ) := (m+d)*m*(m+d+m)

theorem identities (e : Hit a m d) :
    raw m d=common m d^3*pack m d ∧ 0 < pack m d := by
  have g := decomp m d
  obtain ⟨h,k⟩ := decomposed m d
  constructor
  · unfold raw pack
    rw [show common m d^3*(U m d*factor m d 1*factor m d 2)=
        common m d*factor m d 1*(common m d*U m d)*(common m d*factor m d 2) by ring,
      h,k,g.1]
  have b := e.up
  unfold pack factor
  positivity

theorem spare {p q : ℕ} (f : ¬p ∣ common m d) (g : ¬q ∣ common m d) :
    (¬p ∣ m ∧ ¬q ∣ m) ∨ (¬p ∣ m+d ∧ ¬q ∣ m+d) ∨ (¬p ∣ m+d+m ∧ ¬q ∣ m+d+m) := by
  have t {b : ℕ} (u : ¬b ∣ common m d) :
      (b ∣ m → ¬b ∣ m+d ∧ ¬b ∣ m+d+m) ∧ (b ∣ m+d → ¬b ∣ m+d+m) := by
    have k (a : b ∣ m) (l : b ∣ m+d) :=
      u (Nat.dvd_gcd ((Nat.dvd_add_iff_right a).mpr l) a)
    exact ⟨fun a ↦ ⟨k a,fun b ↦ k a ((Nat.dvd_add_iff_left a).mpr b)⟩,
      fun a b ↦ k ((Nat.dvd_add_iff_right a).mpr b) a⟩
  have h := t f
  have k := t g
  tauto

theorem clear_three (e : Hit a m d) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
    (f : ¬p ∣ common m d) (g : ¬q ∣ common m d)
    (t : ¬r ∣ raw m d) (s : 0 < w)
    (v : total a m d ∣ p*q*r*w) : 10*(m+d) < 1272*w := by
  have k {x : ℕ} (l : x ∣ raw m d) (u : ¬p ∣ x) (y : ¬q ∣ x)
      {n : ℕ} (b : x ∣ n*total a m d) (np : 0 < n) : x ≤ n*w := by
    have cop : x.Coprime (p*q*r) := by
      apply Nat.Coprime.symm
      exact Nat.coprime_mul_iff_left.mpr ⟨Nat.coprime_mul_iff_left.mpr
        ⟨hp.coprime_iff_not_dvd.mpr u,hq.coprime_iff_not_dvd.mpr y⟩,
        hr.coprime_iff_not_dvd.mpr (fun j ↦ t (j.trans l))⟩
    have a0 := b.trans (mul_dvd_mul (dvd_refl n) v)
    rw [mul_left_comm] at a0
    exact Nat.le_of_dvd (Nat.mul_pos np s) (cop.dvd_of_dvd_mul_left a0)
  rcases spare f g with ⟨x,y⟩|⟨x,y⟩|⟨x,y⟩
  · have j := k ((dvd_mul_left _ _).trans (dvd_mul_right _ _)) x y
      ((Solution.secondDiv e).trans (dvd_of_eq (relate _ _ _))) (by decide)
    have h := e.right
    omega
  · have j := k ((dvd_mul_right _ _).trans (dvd_mul_right _ _)) x y
      ((firstDiv a m d).trans (dvd_of_eq (relate _ _ _))) (by decide)
    omega
  have l := Solution.pairDiv e
  rw [relate,← mul_assoc] at l
  have j := k (dvd_mul_left _ _) x y l (by decide)
  omega

end A366724.Fresh
#print axioms A366724.Fresh.clear_three
