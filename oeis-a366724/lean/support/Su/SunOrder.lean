import SunLimit
namespace A366724.Sun
noncomputable section
open Filter Topology

def place (n k : ℕ) := ((k:ℝ)+1)/(n+1)
def price (x : Signal) (p : ℝ → ℝ) (n : ℕ) := W n x (fun k ↦ p (place n k))
def Along (x : Signal) (a : ℝ) (p : ℝ → ℝ) : Prop := Tendsto (price x p) atTop (𝓝 a)

variable {x : Signal} {p q : ℝ → ℝ} {a b : ℝ}

theorem monomial (x : Signal) (i : ℕ) : Along x (x i) (fun t ↦ t^i) :=
  converge _ _ (by norm_num) _

theorem Along.plus (f : Along x a p) (g : Along x b q) :
    Along x (a+b) (fun t ↦ p t+q t) := by
  unfold Along at *
  refine (f.add g).congr ?_
  intro n
  exact (add _ _ _ _).symm

theorem Along.const_mul (f : Along x a p) (r : ℝ) :
    Along x (r*a) (fun t ↦ r*p t) := by
  unfold Along at *
  refine ((tendsto_const_nhds (x:=r)).mul f).congr ?_
  intro n
  exact (scale _ _ _ _).symm

theorem Along.minus (f : Along x a p) (g : Along x b q) :
    Along x (a-b) (fun t ↦ p t-q t) := by
  simpa only [neg_one_mul,sub_eq_add_neg] using f.plus (g.const_mul (-1))

theorem Along.adjust (f : Along x a p) (e : ∀ t, p t=q t) : Along x a q :=
  (funext e : p=q) ▸ f

theorem Along.bound (f : Along x a p) (g : Along x b q) (s : positive x)
    (le : ∀ t : ℝ, 0 ≤ t → t ≤ 1 → p t ≤ q t) : a ≤ b := by
  unfold Along at *
  apply le_of_tendsto_of_tendsto f g
  apply Eventually.of_forall
  intro n
  apply mono s
  intro k h
  apply le
  · unfold place;positivity
  unfold place
  exact (div_le_one (by positivity)).mpr (add_le_add_left (by exact_mod_cast h) _)

def Sounds (x y : Signal) (p r : ℝ → ℝ) := ∀ i, Along x (y i) (fun t ↦ p t*r t^i)

def left (y : Signal) : Signal := fun i ↦ 2*y (i+1)-y i

namespace Sounds
variable {r : ℝ → ℝ} {y : Signal}

theorem start (s : Sounds x y p r) : Along x (y 0) p := by simpa using s 0

theorem delay (s : Sounds x y p r) : Sounds x (turn y) (fun t ↦ p t*r t) r := by
  intro i
  apply (s (i+1)).adjust
  intro t
  rw [pow_succ]
  ring

theorem invert (s : Sounds x y p r) : Sounds x (decay y) (fun t ↦ p t*(1-r t)) r := by
  intro i
  apply ((s i).minus (s (i+1))).adjust
  intro t
  rw [pow_succ]
  ring

theorem twist (s : Sounds x y p r) : Sounds x (left y) (fun t ↦ p t*(2*r t-1)) r := by
  intro i
  apply (((s (i+1)).const_mul 2).minus (s i)).adjust
  intro t
  rw [pow_succ]
  ring

theorem rewriteLaw (s : Sounds x y p r) (e : ∀ t, p t=q t) : Sounds x y q r :=
  (funext e : p=q) ▸ s

end Sounds
end
end A366724.Sun
#print axioms A366724.Sun.Along.bound
#print axioms A366724.Sun.Sounds.twist
