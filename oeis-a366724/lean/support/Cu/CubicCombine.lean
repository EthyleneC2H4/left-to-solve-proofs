import CubicTerm
namespace A366724.Jet
open Series
variable {T : Type} {R : Type} [CommRing R]

def lin (v : T → R) : List (ℤ × T) → R
  | [] => 0
  | (a,i)::t => a*v i+lin v t

def pol (v : T → Poly) : List (ℤ × T) → Poly
  | [] => []
  | (a,i)::t => scale a (v i) +ₚ pol v t

def cost : List (ℤ × T) → ℕ
  | [] => 0
  | (a,_)::t => a.natAbs+cost t

def dot (a b : Vec R) := a 0*b 0+a 1*b 1+a 2*b 2+a 3*b 3

theorem real_lin (v : T → ℤ) (p : List (ℤ × T)) :
    ((lin v p:ℤ):ℝ)=lin (fun i ↦ (v i:ℝ)) p := by
  induction p with
  | nil => simp [lin]
  | cons q p ih =>
    obtain ⟨a,i⟩ := q
    rw [lin,lin,Int.cast_add,Int.cast_mul,ih]
    simp

theorem real_pol (v : T → Poly) (p : List (ℤ × T)) (x : ℝ) :
    val x (pol v p)=lin (fun i ↦ val x (v i)) p := by
  induction p with
  | nil => simp [lin,pol,val]
  | cons q p ih =>
    obtain ⟨a,i⟩ := q
    rw [pol,lin,sum,factor,ih]

theorem near {x y : T → ℝ} {z : ℝ} (q : ∀ i, 10^95*|x i-y i| ≤ z^2)
    (p : List (ℤ × T)) :
    10^95*|lin x p-lin y p| ≤ cost p*z^2 := by
  induction p with
  | nil => simp [lin,cost]
  | cons c p ih =>
    obtain ⟨a,i⟩ := c
    rw [lin,lin,cost,Nat.cast_add]
    have w : (a.natAbs:ℝ)=|(a:ℝ)| := by
      rw [← Int.cast_natCast (R:=ℝ),Int.natCast_natAbs,Int.cast_abs]
    rw [w,show (a:ℝ)*x i+lin x p-(a*y i+lin y p)=
      a*(x i-y i)+(lin x p-lin y p) by ring]
    apply (mul_le_mul_of_nonneg_left (abs_add_le _ _) (by positivity : (0:ℝ) ≤ 10^95)).trans
    rw [abs_mul]
    linarith only [ih,mul_le_mul_of_nonneg_left (q i) (abs_nonneg (a:ℝ))]

theorem evaluate {h g : T → ℝ} {p : T → Vec ℝ} {q : T → ℝ}
    {s : Vec ℝ} {u v : ℝ} (r : ∀ i, q i=u*h i+v*g i-dot s (p i))
    (l : List (ℤ × T)) :
    lin q l=u*lin h l+v*lin g l-dot s (fun j ↦ lin (fun i ↦ p i j) l) := by
  induction l with
  | nil => simp [lin,dot]
  | cons c l ih =>
    obtain ⟨a,i⟩ := c
    simp only [dot,lin,r,ih]
    ring

end A366724.Jet
#print axioms A366724.Jet.near
#print axioms A366724.Jet.evaluate
