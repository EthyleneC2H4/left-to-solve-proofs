import ContactUpper
namespace A366724.Secant
open A366724.Moving A366724.Contact
variable {a h u m d : ℤ}

def J (a h u : ℤ) := h^2+h*u+u^2+A a*(h+u)+B a
def K (a h u : ℤ) := C a-h*u*(A a+h+u)

theorem divide (a h u t : ℤ) :
    R a t = (t-h)*(t-u)*(t+A a+h+u) + J a h u*t + K a h u := by
  unfold R J K
  ring

theorem first (a h u : ℤ) : R a h=J a h u*h+K a h u := by
  simpa using divide a h u h

theorem last (a h u : ℤ) : R a u=J a h u*u+K a h u := by
  simpa using divide a h u u

theorem identity (e : Point a (m+d) (m+d+m)) :
    d*K a (m+d) (m+d+m) = (2*m^2-d^2)*J a (m+d) (m+d+m) := by
  unfold Point at e
  rw [first a (m+d) (m+d+m),last a (m+d) (m+d+m)] at e
  linear_combination -e

theorem overlap (a h u : ℤ) :
    (2*a+h+1)*(2*a+u+1)*(2*a+h+u+1)-96 =
    (2*a+1)*J a h u - K a h u := by
  unfold J K A B C
  ring

theorem square_sum (a h u : ℤ) :
    (2*a+h+1)^2+(2*a+u+1)^2+(2*a+h+u+1)^2-29=2*J a h u := by
  unfold J A B
  ring

theorem size (ha : 1 ≤ a) (hh : 1 ≤ h) (hm : 1 ≤ m) :
    3*(a+h)^2 < J a h (h+m) := by
  obtain ⟨x,px,rfl⟩ := exists_nonneg_add_of_le ha
  obtain ⟨y,py,rfl⟩ := exists_nonneg_add_of_le hh
  obtain ⟨z,pz,rfl⟩ := exists_nonneg_add_of_le hm
  unfold J A B
  rw [← sub_pos]
  ring_nf
  positivity

def target : ℕ := 224443
def line (a : ℤ) := 58*a-259

theorem base_identity (a : ℤ) :
    (target:ℤ) = (-348*a^2-2076*a+731)*B a+(522*a+2853)*C a := by
  unfold target B C
  push_cast
  ring

theorem linear (a : ℤ) : line a = (2*a+1)*B a-3*C a := by
  unfold line B C
  ring

theorem double (a : ℤ) :
    58^3*C a = 384*(target:ℤ)+line a*(4*target+3456*line a+4*line a^2) := by
  unfold line target C
  push_cast
  ring

theorem prime : Nat.Prime target := by unfold target;norm_num

end A366724.Secant
#print axioms A366724.Secant.identity
#print axioms A366724.Secant.size
#print axioms A366724.Secant.double
#print axioms A366724.Secant.prime
