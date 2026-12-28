import BraceStencil

/- BraceNear -/
section
namespace A366724.Brace
open Finset 
noncomputable section

variable {B d r : ℕ} {u z x y t K m : ℝ}

def amount (B d : ℕ) := 10^30+1000000*4^d*B^2

theorem amount_floor (B d : ℕ) : (10:ℝ)^30 ≤ amount B d := by
  exact_mod_cast (show 10^30 ≤ amount B d by unfold amount;omega)

theorem toll (B d : ℕ) (a : 0<z) :
    10^30*z ≤ Lyric.scaleAt (amount B d) 3 z ∧
    1000000*4^d*(B:ℝ)^2*z ≤ Lyric.scaleAt (amount B d) 3 z ∧
    2*z ≤ Lyric.scaleAt (amount B d) 3 z := by
  have b := amount_floor B d
  have h : 1000000*4^d*(B:ℝ)^2 ≤ amount B d := by unfold amount;push_cast;linarith
  unfold Lyric.scaleAt
  constructor
  · linarith only [a,mul_le_mul_of_nonneg_right b a.le]
  constructor <;> linarith only [a,mul_le_mul_of_nonneg_right b a.le,
    mul_le_mul_of_nonneg_right h a.le]

theorem capture (hw : 1 ≤ B) (d₀ : 1 ≤ d) (r₀ : 3 ≤ r)
    (y₀ : 1≤y) (z₀ : 0<z) (old : 1≤y*(10^10*3*z)^5)
    (small : y*(Lyric.scaleAt (amount B d) 3 z)^r ≤ 1) :
    Zone B d r (1/(2*y)) z := by
  let v := Lyric.scaleAt (amount B d) 3 z
  change y*v^r≤1 at small
  obtain ⟨a,b,t⟩ := toll B d z₀
  have w : v≤1 := by
    by_contra! g
    have u := one_lt_pow₀ g (show r≠0 by omega)
    linarith only [small,u,le_mul_of_one_le_left (by linarith : 0≤v^r) y₀]
  have l : 10^30*z≤1 := a.trans w
  refine ⟨by exact_mod_cast hw,r₀,d₀,z₀,b.trans w,?_,?_⟩
  · rw [le_div_iff₀ (by positivity)]
    have g : 2*z^r ≤ v^r := calc
      _ ≤ 2^r*z^r := mul_le_mul_of_nonneg_right
        (le_self_pow₀ (by norm_num) (by omega)) (by positivity)
      _ ≤ _ := by rw [←mul_pow];exact pow_le_pow_left₀ (by positivity) t _
    linarith only [small,mul_le_mul_of_nonneg_left g (by positivity : 0≤y)]
  rw [div_le_iff₀ (by positivity)]
  have g := pow_le_pow_left₀ (by positivity) l 2
  linarith only [old,mul_le_mul_of_nonneg_left g (show 0≤y*z^3 by positivity),
    show 0≤y*z^3 by positivity]

def paper (s : ℤ) (x : ℝ) := x^4-58*x^2+(768+192*(s:ℝ))*x-1095-576*s

theorem normalize {i s : ℤ} (q : y^4=384*x) (h : 0<y)
    (e : m=8*x*z) (g : paper s t=384*(x+i*m)) :
    equation i s (1/(2*y)) z (2*(1/(2*y))*t)=0 := by
  rw [e] at g
  unfold equation alpha beta
  unfold paper at g
  push_cast
  field_simp
  linear_combination 16*g-16*(1+8*(i:ℝ)*z)*q

end
end A366724.Brace
#print axioms A366724.Brace.amount_floor
#print axioms A366724.Brace.toll
#print axioms A366724.Brace.capture
#print axioms A366724.Brace.normalize
end

/- BraceEstimate -/
section
namespace A366724.Brace
open Finset 
noncomputable section

variable {B d r : ℕ} {u z x y t K m : ℝ}

def Four (x m : ℝ) : Prop := ∃ (s : Layout) (X : Fin 4 → ℤ),
    (∀ i, 0 ≤ X i) ∧ ∀ i, paper (s i).val (X i)=384*(x+i.val*m)

theorem reject (hw : 1 ≤ B) (d₀ : 1 ≤ d) (r₀ : 3 ≤ r)
    (form : Full B d r) (h : Lyric.Scale 3 K m x)
    (f : 48*3*m<K^4 → Four x m) :
    K^(4*r-1) < (Lyric.pay (amount B d) 3 m)^r := by
  have a : (1:ℝ)≤amount B d := by linarith only [amount_floor B d]
  apply lt_of_mul_lt_mul_left _ (show 0≤K by linarith only [h.start])
  rw [←pow_succ',Nat.sub_add_cancel (by omega),pow_mul]
  by_cases w : K^4 ≤ 48*3*m
  · exact Lyric.distant h w a (by omega)
  obtain ⟨e,t,l⟩ := Lyric.ground h (lt_of_not_ge w)
  have i := h.jump
  have m₀ := h.ini
  let z := m/(8*x)
  have c : 0<z := by unfold z;positivity
  have v : m=8*x*z := by unfold z;field_simp
  have q := h.start.trans t
  apply Lyric.final_size h e a (by omega) c l v
  by_contra! j
  have y := capture hw d₀ r₀ q c (Lyric.margin h t c v) j
  obtain ⟨s,X,k,b⟩ := f (lt_of_not_ge w)
  apply exclude y form s X k
  intro i
  exact normalize (Lyric.four (by positivity)) (by linarith only [q]) v (by
    simpa using b i)

end
end A366724.Brace
#print axioms A366724.Brace.reject
end
