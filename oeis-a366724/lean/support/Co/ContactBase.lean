import MoveBase
namespace A366724.Contact
open A366724.Moving

def bend (a m d : ℤ) := 7*m^2+(3*A a+12*d)*m+B a+3*A a*d+6*d^2

def kernel (a m d : ℤ) : Prop := d*R a d=2*m^2*bend a m d

theorem reflected {a m d : ℕ} :
    P a+P (a+(m+d)+m)=2*P (a+(m+d)) ↔ kernel a m d := by
  unfold kernel P R bend A B C
  push_cast
  constructor <;> intro h <;> linear_combination -h

def lead (a : ℤ) := 2*B a^4-6*A a*C a*B a^2-7*C a^2*B a+9*A a^2*C a^2

def conic (a m d : ℤ) :=
  2*B a^3*C a*d - 4*B a^4*m^2 - 6*A a*C a*B a^2*m*d + lead a*d^2

def z (a m d : ℤ) :=
  -6*A a*B a^2*d + (9*A a^2-7*B a)*(C a*d+2*B a*m^2)

def e3 (a m : ℤ) := 6*A a*m^3
def e4 (a m d : ℤ) := 14*m^4+6*A a*m^2*d-B a*d^2
def e5 (a m d : ℤ) := 24*m^3*d+12*m^2*d^2-A a*d^3-d^4

theorem expand {a m d : ℤ} (h : kernel a m d) :
    C a*d-2*B a*m^2 = e3 a m + e4 a m d + e5 a m d := by
  unfold kernel bend R at h
  unfold e3 e4 e5
  linear_combination h

theorem identity {a m d : ℤ} (h : kernel a m d) :
    conic a m d = z a m d * e3 a m +
      (z a m d-6*A a*B a^2*m)*e4 a m d +
      (2*B a^3-6*A a*B a^2*m+z a m d)*e5 a m d := by
  have p := expand h
  unfold conic lead z e3 e4 e5
  unfold e3 e4 e5 at p
  linear_combination
    (2*B a^3-6*A a*B a^2*m-6*A a*B a^2*d+
      (9*A a^2-7*B a)*(C a*d+2*B a*m^2))*p

end A366724.Contact
#print axioms A366724.Contact.reflected
#print axioms A366724.Contact.identity
