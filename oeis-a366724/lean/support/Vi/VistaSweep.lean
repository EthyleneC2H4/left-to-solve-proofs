import VistaGrid
namespace A366724.Vista
variable {g : Grid} {a b c i j n t u v w : ℤ}

def each (p : ℤ → Bool) (z : ℤ) : ℕ → Bool
  | 0 => true
  | k+1 => p (z+k) && each p z k

def runs (p : ℤ → Bool) (u v : ℤ) := each p u (v-u).toNat

theorem pick {p : ℤ → Bool} (h : runs p u v=true) (s : u ≤ i) (r : i < v) :
    p i=true := by
  suffices ∀ k, each p u k=true → i < u+k → p i=true by
    exact this _ h (by omega)
  intro k
  induction k with
  | zero => intro _;omega
  | succ k ih =>
    intro f e
    rw [each,Bool.and_eq_true] at f
    by_cases t : i=u+k
    · rw [t];exact f.1
    exact ih f.2 (by omega)

def bot (g : Grid) := (g.c-g.d+1)/2
def top (g : Grid) := (g.j+g.c-g.d)/2+1
def side (g : Grid) := (g.lo+g.p-g.a+1)/2
def wall (g : Grid) := (g.hi+g.p-g.a)/2+1

def pass (g : Grid) (n u v : ℤ) :=
  runs (fun i ↦ runs (check g ((n+1)^4) i) (side g) (wall g)) u v

def Clean (g : Grid) (n u v : ℤ) : Prop :=
  ∀ i j, u ≤ i → i < v → side g ≤ j → j < wall g → check g ((n+1)^4) i j=true

theorem clean (h : pass g n u v=true) : Clean g n u v := by
  intro i j s t x y
  unfold pass at h
  have z := pick h s t
  exact pick z x y

theorem fuse (h : Clean g n u v) (k : Clean g n v w) : Clean g n u w := by
  intro i j a b
  rcases lt_or_ge i v with r|r
  · exact h i j a r
  exact k i j r b

def Exclude (n u v : ℤ) : Prop :=
  ∀ a b c : ℤ, 1 ≤ a → a ≤ n → u ≤ 2*b+1 → 2*b+1 ≤ v →
    1000 ≤ 2*b+1 → b ≤ c → a+c ≤ 2*b → poly a+poly c=2*poly b → False

theorem exclude (q : good (2*n+1) g) (h : Clean g n (bot g) (top g)) :
    Exclude n g.b g.t := by
  intro a b c f d l r e v s y
  have eq : Q (2*a+1)+Q (2*c+1)=2*Q (2*b+1) := by
    rw [translated,translated,translated]
    linear_combination 16*y
  obtain ⟨x,w,k,o,j,m,a₁,b₁⟩ := isolate q l r e (by omega) (by omega) (by omega) (by omega) eq
  obtain ⟨I,J,i₀,i₁,j₀,j₁,p,t⟩ := lattice q.2.2.2.1 a₁ b₁ k o j m
  have g₁ := h I J i₀ (by unfold top;omega) j₀ (by unfold wall;omega)
  exact rejected g₁ l r f (pow_le_pow_left₀ (by omega) (by omega) 4) y p t

theorem join (h : Exclude n u v) (k : Exclude n v w) : Exclude n u w := by
  intro a b c f s l r
  rcases le_total (2*b+1) v with p|p
  · exact h a b c f s l p
  exact k a b c f s p r

end A366724.Vista
#print axioms A366724.Vista.exclude
#print axioms A366724.Vista.join
