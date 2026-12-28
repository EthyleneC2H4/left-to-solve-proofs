import FiberStep
namespace A366724.Fiber

def M : ℤ := 10^40
def denom : ℤ := 10^9
def lft : ℤ := 1189207115
def rgt : ℤ := 1189207116

def weight : List ℤ → ℤ
  | [] => 0
  | x::xs => |x|+weight xs

def headCoef : List ℤ → ℤ
  | [] => 0
  | [x] => x
  | _::y::xs => headCoef (y::xs)

def mainCap (p : List ℤ) : ℤ := M*headCoef p-weight p

structure Cone (b c : ℤ) : Prop where
  bh : M ≤ b
  cl : lft*b ≤ denom*c
  cr : denom*c ≤ rgt*b

variable {p : List ℤ} {n j l d : ℕ} {b c : ℤ}

theorem M1 : 1 ≤ M := by decide +kernel
theorem Q1 : 0 < denom := by decide
theorem L0 : 0 ≤ lft := by decide
theorem R0 : 0 ≤ rgt := by decide

theorem Cone.limits (h : Cone b c) : 1 ≤ b ∧ 0 ≤ c ∧ c ≤ 2*b := by
  have s := M1.trans h.bh
  have f := h.cl
  have g := h.cr
  unfold lft denom rgt at *
  norm_num at f g
  omega

theorem weight_pos (p : List ℤ) : 0 ≤ weight p := by
  induction p with
  | nil => exact le_rfl
  | cons a p ih => exact add_nonneg (abs_nonneg a) ih

theorem column (bh : M ≤ b) (len : p.length = n+1) :
    |ev b p| ≤ weight p*b^n ∧ mainCap p*b^n ≤ M*ev b p := by
  have mb := M1
  have bp := mb.trans bh
  have b0 : 0 ≤ b := by omega
  induction n generalizing p with
  | zero =>
    obtain _|⟨x,_|⟨y,p⟩⟩ := p
    · simp at len
    · simp [ev,weight,mainCap,headCoef,abs_nonneg]
    simp at len
  | succ n ih =>
    obtain _|⟨x,_|⟨y,p⟩⟩ := p
    · simp at len
    · simp at len
    have len' : (y::p).length=n+1 := by simpa using len
    obtain ⟨u,v⟩ := ih len'
    have t := mul_le_mul_of_nonneg_left u b0
    have w := mul_le_mul_of_nonneg_left v b0
    have z := pow_le_pow_right₀ bp (show 1 ≤ n+1 by omega)
    rw [pow_one] at z
    have a := mul_le_mul_of_nonneg_left z (abs_nonneg x)
    have d := mul_le_mul_of_nonneg_left bh (abs_nonneg x)
    have e := mul_le_mul_of_nonneg_right (neg_le_abs x) (show 0 ≤ M by omega)
    have l := mul_le_mul_of_nonneg_left bp (abs_nonneg x)
    constructor
    · rw [ev,weight]
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul,abs_of_nonneg b0,pow_succ]
      rw [pow_succ] at a
      linarith only [t,a,l]
    · unfold mainCap at w ⊢
      rw [headCoef,ev,weight,pow_succ]
      rw [pow_succ] at a
      linarith only [w,a,d,e]

def leading (p : List ℤ) (j : ℕ) :=
  if 0 ≤ mainCap p then mainCap p*lft^j else mainCap p*rgt^j

theorem term (h : Cone b c) (len : p.length = n+1) (dj : d=n+j) (jl : j+l=3) :
    |ev b p*c^j| ≤ weight p*2^j*b^d ∧
    leading p j*denom^l*b^d ≤ M*denom^3*(ev b p*c^j) := by
  obtain ⟨b1,c0,ct⟩ := h.limits
  have bp : 0 ≤ b := by omega
  obtain ⟨u,v⟩ := column h.bh len
  constructor
  · rw [abs_mul,abs_of_nonneg (pow_nonneg c0 _)]
    have m := mul_le_mul u (pow_le_pow_left₀ c0 ct j) (pow_nonneg c0 _)
      (mul_nonneg (weight_pos _) (pow_nonneg bp _))
    rw [mul_pow] at m
    rw [dj,pow_add]
    linarith only [m]
  have q := Q1
  have L := L0
  have r := mul_le_mul_of_nonneg_right v (show 0 ≤ (denom*c)^j by positivity)
  have e : leading p j*b^d ≤ M*ev b p*(denom*c)^j := by
    refine le_trans ?_ r
    rw [leading,dj,pow_add]
    split
    · rename_i pos
      have t := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (mul_nonneg L bp) h.cl j)
        (mul_nonneg pos (pow_nonneg bp n))
      rw [mul_pow lft] at t
      linarith only [t]
    · rename_i neg
      have t := mul_le_mul_of_nonpos_left (pow_le_pow_left₀ (mul_nonneg q.le c0) h.cr j)
        (mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge neg) (pow_nonneg bp n))
      rw [mul_pow rgt] at t
      linarith only [t]
  rw [mul_pow] at e
  have m := mul_le_mul_of_nonneg_right e (pow_nonneg q.le l)
  rw [← jl,pow_add]
  linarith only [m]

end A366724.Fiber
#print axioms A366724.Fiber.term
