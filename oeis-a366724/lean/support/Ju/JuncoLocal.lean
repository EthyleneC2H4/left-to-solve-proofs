import JuncoTable

namespace A366724.Junco
open Finset 
noncomputable section

variable {p i j k l n x y z v w r t h m q a b s e : ℕ}
variable {A B C D E H F G R U V : ℤ}

def every (f : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | n+1 => f n && every f n

theorem every_at {f : ℕ → Bool} (h : every f n=true) (i : ℕ) (e : i<n) : f i=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [every,Bool.and_eq_true] at h
    rcases Nat.lt_succ_iff.mp e |>.eq_or_lt with k|k
    · exact k.symm ▸ h.1
    exact ih h.2 k

def wp (q a b k l m i j : ℕ) :=
  (a*i^4+2*b*i^3*j+6*k*i^2*j^2+2*l*i*j^3+m*j^4+q-(i^2*j^2)%q)%q
def xp (q a b k l m i j : ℕ) :=
  ((b^2+a)*i^4+4*k*b*i^3*j+12*k^2*i^2*j^2+4*k*l*i*j^3+(l^2+m)*j^4+q-
    (4*a*k*i^4+4*a*l*i^3*j+(2*k+4*a*m+2*b*l)*i^2*j^2+4*b*m*i*j^3+4*k*m*j^4)%q)%q

def fail (p q a b k l m i j : ℕ) :=
  let z := wp q a b k l m i j
  ! (Ark.squares q).testBit z || (decide (z%p=0) && decide (xp p a b k l m i j=0))

def obstruct (p q a b k l m : ℕ) :=
  every (fun i ↦ every (fail p q a b k l m i) q) q
def first (q a b k l m : ℕ) :=
  decide ((a*m+3*k^2)%q=(b*l+k+209025574)%q)
def second (q a b k l m : ℕ) :=
  decide (((b^2+a)*m+4*k^3+a*l^2+181137341905445)%q=
    (4*a*k*m+k^2+2*b*k*l)%q)
def base (q a b k : ℕ) := (b^2+a+q-(4*a*k)%q)%q
def slotOk (q c a b k : ℕ) := c.testBit (a*q+base q a b k)
def checkLeaf (p q a b k l m : ℕ) :=
  !(first q a b k l m && second q a b k l m) || obstruct p q a b k l m

def checkAll (p q c a : ℕ) :=
  every (fun b ↦ every (fun k ↦ slotOk q c a b k ||
    every (fun l ↦ every (checkLeaf p q a b k l) q) q) q) q

theorem broken (g : checkAll p q r a=true) (j : b<q) (f : k<q)
    (d : l<q) (e : m<q) (c : first q a b k l m=true) (h : second q a b k l m=true)
    (s : obstruct p q a b k l m ≠ true) : slotOk q r a b k=true := by
  have w := every_at (every_at g b j) k f
  rcases Bool.or_eq_true_iff.mp w with w|w
  · exact w
  have u := every_at (every_at w l d) m e
  simp [checkLeaf,c,h,s] at u
def local16 : ℕ := 0x88808062403021800808084664130288008080406221300880080864460213
def local9 : ℕ := 0x26fa4820fb49203b693
def local5 : ℕ := 0x171c773

end
end A366724.Junco
#print axioms A366724.Junco.every_at
#print axioms A366724.Junco.broken

