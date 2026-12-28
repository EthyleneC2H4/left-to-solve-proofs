import ContactSize
import ContactPigeon
namespace A366724.Contact
open A366724.Moving Finset
variable {a m d n M k i j : ℕ}

def piece (m d i : ℕ) :=
  if i=0 then common m d else if i=1 then T m d else if i=2 then U m d
  else factor m d (i-2)

theorem p0 (m d : ℕ) : piece m d 0=common m d := rfl
theorem p1 (m d : ℕ) : piece m d 1=T m d := rfl
theorem p2 (m d : ℕ) : piece m d 2=U m d := rfl

theorem pk (m d : ℕ) (l : 3 ≤ i) : piece m d i=factor m d (i-2) := by
  rw [piece,if_neg (by omega),if_neg (by omega),if_neg (by omega)]

def mass (n m d : ℕ) := d*m* ∏ i ∈ range n, (d+(i+1)*m)
def Interval (n M : ℕ) : Prop := 0 < M ∧ ∀ i : ℕ, 0 < i → i ≤ n → i ∣ M

theorem sub (hi : i < n+3) : piece m d i ∣ mass n m d := by
  unfold mass
  rcases (show i=0 ∨ i=1 ∨ i=2 ∨ 3 ≤ i by omega) with e|e|e|e
  · rw [e,p0]
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (Nat.gcd_dvd_left _ _) _) _
  · rw [e,p1]
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (Nat.div_dvd_of_dvd (Nat.gcd_dvd_left _ _)) _) _
  · rw [e,p2]
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (Nat.div_dvd_of_dvd (Nat.gcd_dvd_right _ _)) _) _
  rw [pk m d e]
  apply dvd_mul_of_dvd_right
  have f : factor m d (i-2) ∣ d+(i-3+1)*m := by
    rw [show i-3+1=i-2 by omega,← raw]
    exact dvd_mul_left _ _
  exact f.trans (dvd_prod_of_mem (fun t ↦ d+(t+1)*m) (mem_range.mpr (by omega : i-3 < n)))

namespace Hit
variable (h : Hit a m d)
include h

theorem bound (i : ℕ) : m ≤ (10*a)^17*piece m d i^7 := by
  obtain ⟨p,q,r,t⟩ := h.all_large
  rcases (show i=0 ∨ i=1 ∨ i=2 ∨ 3 ≤ i by omega) with e|e|e|e
  · rwa [e,p0]
  · rwa [e,p1]
  · rwa [e,p2]
  rw [pk m d e]
  exact t _ (by omega)

theorem separate (u : Interval n M) (l : i < j) (r : j < n+3) :
    (piece m d i).gcd (piece m d j) ∣ overlap a*M := by
  have t : M ∣ overlap a*M := dvd_mul_left _ _
  have b : 2*(B a).natAbs ∣ overlap a*M :=
    dvd_mul_of_dvd_left (dvd_mul_right _ _) _
  have c : (C a).natAbs ∣ overlap a*M :=
    dvd_mul_of_dvd_left (dvd_mul_left _ _) _
  rcases (show j=1 ∨ j=2 ∨ 3 ≤ j by omega) with q|q|q
  · rw [q,p1,show i=0 by omega,p0]
    exact h.gt.trans b
  · rw [q,p2]
    rcases (show i=0 ∨ i=1 by omega) with s|s
    · rw [s,p0];exact h.gu.trans c
    rw [s,p1,h.ut.symm.gcd_eq_one]
    exact one_dvd _
  rw [pk m d q]
  have w := u.2 (j-2) (by omega) (by omega)
  rcases (show i=0 ∨ i=1 ∨ i=2 ∨ 3 ≤ i by omega) with e|e|e|e
  · rw [e,p0]
    apply (h.gf _).trans
    rw [mul_comm (j-2)]
    exact mul_dvd_mul (dvd_mul_left _ _) w
  · rw [e,p1]
    exact (h.tf _).trans (w.trans t)
  · rw [e,p2,(h.uf _).gcd_eq_one]
    exact one_dvd _
  rw [pk m d e]
  exact (h.ff (by omega : i-2 < j-2)).trans ((u.2 _ (by omega) (by omega)).trans t)

end Hit
end A366724.Contact
#print axioms A366724.Contact.Hit.separate
#print axioms A366724.Contact.Hit.bound
