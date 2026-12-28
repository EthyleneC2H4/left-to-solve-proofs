import RafterCore

/- TimberAlgebra -/
section
namespace A366724.Timber
open Finset 
noncomputable section

open Rafter
variable {a b x y u v z m n d T M : ℤ}

def cu (a b x y : ℤ) := x^3+a*x*y^2+b*y^3
def der (a x y : ℤ) := 3*x^2+a*y^2
def up (a b x y : ℤ) := x^4-2*a*x^2*y^2-8*b*x*y^3+a^2*y^4
def low (a b x y : ℤ) := 4*y*cu a b x y
def s (a b x y : ℤ) := 4*a^2*y^2+6*a*x^2-9*b*x*y
def t (a b x y : ℤ) := -9*(2*a*x-3*b*y)
def lead (a b x y : ℤ) := 4*y*(s a b x y)^2
def trail (a b x y : ℤ) :=
  8*x*(s a b x y)^2+2*s a b x y*t a b x y*der a x y+(t a b x y)^2*cu a b x y
def factor (a b : ℤ) := 4*(disc a b)^2

theorem base (a b x y : ℤ) :
    disc a b*y^4=s a b x y*der a x y+t a b x y*cu a b x y := by
  unfold disc s der t cu
  ring

theorem upper (a b x y : ℤ) : up a b x y=(der a x y)^2-8*x*cu a b x y := by
  unfold up der cu
  ring

theorem eliminate (a b x y : ℤ) :
    factor a b*y^9=lead a b x y*up a b x y+trail a b x y*low a b x y := by
  rw [show factor a b*y^9=4*y*(disc a b*y^4)^2 by unfold factor;ring,base,upper]
  unfold lead trail low
  ring

theorem cop (h : IsCoprime x y) : IsCoprime y (up a b x y) := by
  rw [show up a b x y=x^4+y*(-2*a*x^2*y-8*b*x*y^2+a^2*y^3) by unfold up;ring]
  exact h.symm.pow_right.add_mul_left_right _

theorem common (h : IsCoprime x y) (r : d ∣ up a b x y) (l : d ∣ low a b x y) :
    d ∣ factor a b := by
  have v := (cop h).of_isCoprime_of_dvd_right r
  apply (v.symm.pow_right (n:=9)).dvd_of_dvd_mul_right
  rw [eliminate]
  exact dvd_add (dvd_mul_of_dvd_right r _) (dvd_mul_of_dvd_right l _)

end
end A366724.Timber
#print axioms A366724.Timber.base
#print axioms A366724.Timber.upper
#print axioms A366724.Timber.eliminate
#print axioms A366724.Timber.cop
#print axioms A366724.Timber.common
end

/- TimberMagnitude -/
section
namespace A366724.Timber
open Finset 
noncomputable section

open Rafter
variable {a b x y u v z m n d T M : ℤ}

theorem tri (a b c : ℤ) : |a+b+c| ≤ |a|+|b|+|c| :=
  (abs_add_le _ _).trans (add_le_add_left (abs_add_le _ _) _)

theorem size_one (p : Small T a b) (h : |x| ≤ M) (v : |y| ≤ M) :
    |s a b x y| ≤ 19*T^4*M^2 ∧ |t a b x y| ≤ 45*T^3*M ∧
    |der a x y| ≤ 4*T^2*M^2 ∧ |cu a b x y| ≤ 3*T^3*M^3 := by
  have a₁ := p.first
  have b₁ := p.last
  have l : 1 ≤ T := by have := p.lo;omega
  have t3 : T^3 ≤ T^4 := pow_le_pow_right₀ l (by decide)
  have t2 : T^2 ≤ T^3 := pow_le_pow_right₀ l (by decide)
  have e : 1 ≤ T^2 := one_le_pow₀ l
  have f : 1 ≤ T^3 := one_le_pow₀ l
  have t₀ : 0 ≤ T := by omega
  have u := (abs_nonneg x).trans h
  refine ⟨?_,?_,?_,?_⟩
  · unfold s
    rw [sub_eq_add_neg]
    apply le_trans (tri _ _ _)
    simp only [abs_mul,abs_pow,abs_neg]
    simp only [abs_of_pos (by decide : (0:ℤ) < 4),abs_of_pos (by decide : (0:ℤ) < 6),abs_of_pos (by decide : (0:ℤ) < 9)]
    calc
      _ ≤ 4*(T^2)^2*M^2+6*T^2*M^2+9*T^3*M*M := by gcongr
      _ ≤ _ := by
        linarith only [mul_le_mul_of_nonneg_right (t2.trans t3) (sq_nonneg M),
          mul_le_mul_of_nonneg_right t3 (sq_nonneg M)]
  · unfold t
    rw [abs_mul,abs_neg,abs_of_pos (by decide : (0:ℤ)<9)]
    calc
      _ ≤ 9*(|2*a*x|+|3*b*y|) := by gcongr;exact abs_sub _ _
      _ ≤ 9*(2*T^2*M+3*T^3*M) := by simp only [abs_mul];norm_num;gcongr
      _ ≤ _ := by linarith only [mul_le_mul_of_nonneg_right t2 u]
  · unfold der
    apply le_trans (abs_add_le _ _)
    simp only [abs_mul,abs_pow]
    simp only [abs_of_pos (by decide : (0:ℤ) < 3)]
    calc
      _ ≤ 3*M^2+T^2*M^2 := by gcongr
      _ ≤ _ := by linarith only [mul_le_mul_of_nonneg_right e (sq_nonneg M)]
  unfold cu
  apply le_trans (tri _ _ _)
  simp only [abs_mul,abs_pow]
  calc
    _ ≤ M^3+T^2*M*M^2+T^3*M^3 := by gcongr
    _ ≤ _ := by
      linarith only [mul_le_mul_of_nonneg_right t2 (show 0 ≤ M^3 by positivity),
        mul_le_mul_of_nonneg_right f (show 0 ≤ M^3 by positivity)]

end
end A366724.Timber
#print axioms A366724.Timber.tri
#print axioms A366724.Timber.size_one
end

/- TimberBound -/
section
namespace A366724.Timber
open Finset 
noncomputable section

open Rafter
variable {a b x y u v z m n d T M : ℤ}

theorem factors (p : Small T a b) :
    0 < factor a b ∧ factor a b ≤ T^14 := by
  have l := p.lo
  have t : 0 < T := by omega
  have a' := p.valid
  have b' := disc_bound t.le p.first p.last
  have b₂ := pow_le_pow_left₀ (abs_nonneg (disc a b)) b' 2
  rw [sq_abs] at b₂
  unfold factor
  refine ⟨by positivity,?_⟩
  calc
    _ ≤ 4*(31*T^6)^2 := by gcongr
    _ = 3844*T^12 := by ring
    _ ≤ T^2*T^12 := mul_le_mul_of_nonneg_right (by nlinarith only [l]) (by positivity)
    _ = _ := by ring

theorem size_two (p : Small T a b) (h : |x| ≤ M) (v : |y| ≤ M) :
    |lead a b x y|+|trail a b x y| ≤ T^12*M^5 := by
  obtain ⟨u,w,z,l⟩ := size_one p h v
  have g := p.lo
  have t₀ : 1 ≤ T := by omega
  have pn : 0 ≤ T := by omega
  have j := (abs_nonneg x).trans h
  unfold lead trail
  refine le_trans (add_le_add_right (tri _ _ _) _) ?_
  simp only [abs_mul,abs_pow]
  simp only [abs_of_pos (by decide : (0:ℤ) < 4),abs_of_pos (by decide : (0:ℤ) < 8),abs_of_pos (by decide : (0:ℤ) < 2)]
  calc
    _ ≤ 4*M*(19*T^4*M^2)^2+
        (8*M*(19*T^4*M^2)^2+2*(19*T^4*M^2)*(45*T^3*M)*(4*T^2*M^2)+
         (45*T^3*M)^2*(3*T^3*M^3)) := by gcongr
    _ ≤ 17247*T^9*M^5 := by
      linarith only [mul_le_mul_of_nonneg_right
        (pow_le_pow_right₀ t₀ (show 8 ≤ 9 by decide)) (show 0 ≤ M^5 by positivity)]
    _ ≤ T^3*T^9*M^5 := by
      have y : 17247 ≤ T^3 := le_trans (by decide : (17247:ℤ) ≤ 128^3)
        (pow_le_pow_left₀ (by decide) g 3)
      gcongr
    _ = _ := by ring

end
end A366724.Timber
#print axioms A366724.Timber.factors
#print axioms A366724.Timber.size_two
end

/- TimberFar -/
section
namespace A366724.Timber
open Finset 
noncomputable section

open Rafter
variable {a b x y u v z m n d T M : ℤ}

theorem leading (p : Small T a b) (v : 0 < y) (l : 4*T*y ≤ |x|) :
    |x|^4 ≤ 2*|up a b x y| := by
  have t := p.lo
  have h : 0 < T := by omega
  have ew : 4*(T*y) ≤ |x| := by linarith
  have ka : 16*(|a| * y^2) ≤ |x|^2 := by
    have m := mul_le_mul_of_nonneg_right p.first (sq_nonneg y)
    linarith only [m,pow_le_pow_left₀ (by positivity) ew 2]
  have kb : 64*(|b| * y^3) ≤ |x|^3 := by
    have m := mul_le_mul_of_nonneg_right p.last (show 0 ≤ y^3 by positivity)
    linarith only [m,pow_le_pow_left₀ (by positivity) ew 3]
  have ea : 2*a*x^2*y^2 ≤ 2*|a| * |x|^2*y^2 := by
    refine le_trans (le_abs_self _) (le_of_eq ?_)
    rw [abs_mul,abs_mul,abs_mul,abs_pow,abs_pow,abs_of_pos v,abs_of_pos (by decide : (0:ℤ)<2)]
  have eb : 8*b*x*y^3 ≤ 8*|b| * |x| * y^3 := by
    refine le_trans (le_abs_self _) (le_of_eq ?_)
    rw [abs_mul,abs_mul,abs_mul,abs_pow,abs_of_pos v,abs_of_pos (by decide : (0:ℤ)<8)]
  have ez : (|x|)^4=x^4 := by rw [← abs_pow,abs_of_nonneg (by positivity)]
  have u := le_abs_self (up a b x y)
  change x^4-2*a*x^2*y^2-8*b*x*y^3+a^2*y^4 ≤ _ at u
  linarith only [ea,eb,ez,u,mul_le_mul_of_nonneg_right ka (sq_nonneg |x|),
    mul_le_mul_of_nonneg_right kb (abs_nonneg x),show 0 ≤ a^2*y^4 by positivity,
    show 0 ≤ |x|^4 by positivity]

theorem clash (p : Small T a b) (l : T^16 ≤ M) (u : M^4 ≤ 2*factor a b*M) :
    False := by
  have g := p.lo
  have T1 : 1 < T := by omega
  have mp : 0 < M := lt_of_lt_of_le (by positivity) l
  have q : M^3 ≤ 2*T^14 := by
    apply le_of_mul_le_mul_right _ mp
    linarith only [u,mul_le_mul_of_nonneg_right (factors p).2 mp.le]
  have v : 2*T^14 < T^48 := calc
    _ ≤ T*T^14 := by gcongr;omega
    _ = T^15 := by ring
    _ < T^48 := pow_lt_pow_right₀ T1 (by decide)
  have j := pow_le_pow_left₀ (by positivity) l 3
  rw [← pow_mul] at j
  exact (not_lt.mpr j) (q.trans_lt v)

end
end A366724.Timber
#print axioms A366724.Timber.leading
#print axioms A366724.Timber.clash
end

/- TimberNear -/
section
namespace A366724.Timber
open Finset 
noncomputable section

open Rafter
variable {a b x y u v z m n d T M : ℤ}

theorem lower_bound (p : Small T a b) (h : |x| ≤ M) (v : 0 < y) (z : y ≤ M)
    (u : |up a b x y| ≤ factor a b*M) (w : |low a b x y| ≤ factor a b*M) :
    y^9 ≤ T^12*M^6 := by
  have g := (factors p).1
  have m := v.trans_le z
  have l : |y| ≤ M := by rwa [abs_of_pos v]
  apply le_of_mul_le_mul_left _ g
  calc
    _ = |lead a b x y*up a b x y+trail a b x y*low a b x y| := by
      rw [← eliminate,abs_of_pos (by positivity)]
    _ ≤ |lead a b x y*up a b x y|+|trail a b x y*low a b x y| := abs_add_le _ _
    _ ≤ |lead a b x y| * (factor a b*M)+|trail a b x y| * (factor a b*M) := by
      rw [abs_mul,abs_mul];gcongr
    _ = (|lead a b x y|+|trail a b x y|)*(factor a b*M) := (add_mul _ _ _).symm
    _ ≤ T^12*M^5*(factor a b*M) := mul_le_mul_of_nonneg_right (size_two p h l) (by positivity)
    _ = _ := by ring

theorem large (p : Small T a b) (v : 0 < y) (l : T^16 ≤ max |x| y)
    (u : |up a b x y| ≤ factor a b*max |x| y) (w : |low a b x y| ≤ factor a b*max |x| y) :
    False := by
  have g := p.lo
  have T1 : 1 < T := by omega
  have mp : 0 < max |x| y := lt_of_lt_of_le v (le_max_right _ _)
  rcases le_or_gt (4*T*y) |x| with e|e
  · have z : y ≤ |x| := le_trans (le_mul_of_one_le_left v.le (by omega : 1 ≤ 4*T)) e
    apply clash p l
    rw [max_eq_left z] at u ⊢
    linarith only [u,leading p v e]
  have t : max |x| y ≤ T^2*y := by
    apply max_le
    · exact e.le.trans (mul_le_mul_of_nonneg_right (by nlinarith) v.le)
    exact le_mul_of_one_le_left v.le (one_le_pow₀ T1.le)
  have h := lower_bound p (le_max_left _ _) v (le_max_right _ _) u w
  have a : max |x| y ^3 ≤ T^30 := by
    apply le_of_mul_le_mul_right _ (show 0 < max |x| y ^6 by positivity)
    have z := pow_le_pow_left₀ mp.le t 9
    rw [mul_pow] at z
    linarith only [z,mul_le_mul_of_nonneg_left h (show 0 ≤ T^18 by positivity)]
  have b := pow_le_pow_left₀ (by positivity) l 3
  rw [← pow_mul] at b
  exact (not_lt.mpr (b.trans a)) (pow_lt_pow_right₀ T1 (by decide))

end
end A366724.Timber
#print axioms A366724.Timber.lower_bound
#print axioms A366724.Timber.large
end

/- TimberHeight -/
section
namespace A366724.Timber
open Finset 
noncomputable section

open Rafter
variable {a b x y u v z m n d T M : ℤ}

theorem cannot (p : Small T a b) (v : 0 < y) (c : IsCoprime x y)
    (l : T^16 ≤ max |x| y) : low a b x y ≠ 0 := by
  intro h
  have j := common c (dvd_refl (up a b x y)) (by rw [h];exact dvd_zero _)
  have f := (factors p).1
  have t := norm_le j f.ne'
  rw [abs_of_pos f] at t
  have k : 1 ≤ max |x| y := le_trans (show 1 ≤ y by omega) (le_max_right _ _)
  apply large p v l (t.trans (le_mul_of_one_le_right f.le k))
  rw [h,abs_zero]
  exact mul_nonneg f.le (by omega)

theorem red (z : ℚ) : IsCoprime z.num (z.den:ℤ) := by
  rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast]
  exact z.reduced

theorem high (p : Small T a b) (s t : ℚ) (l : T^16 ≤ height s)
    (eq : up a b s.num s.den*(t.den:ℤ)=low a b s.num s.den*t.num) :
    height s < height t := by
  let H := up a b s.num s.den
  let J := low a b s.num s.den
  have sp : (0:ℤ) < s.den := by exact_mod_cast s.den_pos
  have tp : (0:ℤ) < t.den := by exact_mod_cast t.den_pos
  have y₁ : (t.den:ℤ) ∣ J := (red t).symm.dvd_of_dvd_mul_right (by
    change _ ∣ low a b s.num s.den*t.num;rw [← eq];exact dvd_mul_left _ _)
  obtain ⟨k,g⟩ := y₁
  have o : H=t.num*k := by
    apply mul_right_cancel₀ tp.ne'
    change H*(t.den:ℤ)=J*t.num at eq
    rw [eq,g];ring
  have f := (factors p).1
  have k₀ := norm_le (common (red s) (show k ∣ H by rw [o];exact dvd_mul_left _ _)
    (show k ∣ J by rw [g];exact dvd_mul_left _ _)) f.ne'
  rw [abs_of_pos f] at k₀
  by_contra! bad
  apply large p sp l
  · change |H| ≤ factor a b*height s
    rw [o,abs_mul,mul_comm]
    exact mul_le_mul k₀ ((le_max_left _ _).trans bad) (abs_nonneg _) f.le
  change |J| ≤ factor a b*height s
  rw [g,abs_mul,abs_of_pos tp,mul_comm]
  exact mul_le_mul k₀ ((le_max_right _ _).trans bad) tp.le f.le

end
end A366724.Timber
#print axioms A366724.Timber.cannot
#print axioms A366724.Timber.red
#print axioms A366724.Timber.high
end

/- TimberDouble -/
section
namespace A366724.Timber
open Finset 
noncomputable section

open Rafter
variable {a b x y u v z m n d T M : ℤ}

def Point (a b : ℤ) (X : ℚ) : Prop := ∃ Y : ℚ, Y^2=X^3+a*X+b

variable {X Y : ℚ}

theorem clear (h : Y^2=X^3+a*X+b) :
    (low a b X.num X.den:ℚ)=4*Y^2*(X.den:ℚ)^4 ∧
    (up a b X.num X.den:ℚ)=(X^4-2*a*X^2-8*b*X+a^2)*(X.den:ℚ)^4 := by
  unfold low cu up
  push_cast
  rw [h,← Rat.den_mul_eq_num X]
  constructor <;> ring

theorem doubling (h : Y^2=X^3+a*X+b) (s : Y≠0) :
    ∃ Z, Point a b Z ∧
    up a b X.num X.den*(Z.den:ℤ) = low a b X.num X.den*Z.num := by
  let m := (3*X^2+(a:ℚ))/(2*Y)
  let Z := m^2-2*X
  have w : m*(2*Y)=3*X^2+a := div_mul_cancel₀ _ (by positivity)
  have g : 4*Y^2*Z=X^4-2*a*X^2-8*b*X+a^2 := by
    have k := congrArg (fun t : ℚ ↦ t^2) w
    change (m*(2*Y))^2=(3*X^2+a)^2 at k
    unfold Z
    linear_combination k-8*X*h
  refine ⟨Z,⟨m*(X-Z)-Y,?_⟩,?_⟩
  · have t : m^2=Z+2*X := by unfold Z;ring
    linear_combination h-(X-Z)*w+(X-Z)^2*t
  apply Int.cast_injective (α:=ℚ)
  obtain ⟨u,v⟩ := clear h
  rw [Int.cast_mul,Int.cast_mul,v,u,Int.cast_natCast,← Rat.den_mul_eq_num Z,← g]
  ring

theorem next (p : Small T a b) (h : Point a b X) (l : T^16 ≤ height X) :
    ∃ Z, Point a b Z ∧ height X < height Z := by
  obtain ⟨Y,t⟩ := h
  have y := cannot p (by exact_mod_cast X.den_pos : (0:ℤ) < X.den) (red X) l
  have s : Y ≠ 0 := by
    intro v
    have w := (clear t).1
    rw [v] at w
    norm_num at w
    exact y w
  obtain ⟨Z,w,e⟩ := doubling t s
  exact ⟨Z,w,high p X Z l e⟩

end
end A366724.Timber
#print axioms A366724.Timber.clear
#print axioms A366724.Timber.doubling
#print axioms A366724.Timber.next
end

/- TimberInfinite -/
section
namespace A366724.Timber
open Finset 
noncomputable section

open Rafter
variable {a b x y u v z m n d T M : ℤ}

theorem infinite (p : Small T a b) {X : ℚ} (v : Point a b X) (l : T^16 ≤ height X) :
    Set.Infinite {r : ℚ | Point a b r} := by
  have g (n : ℕ) : ∃ Z, Point a b Z ∧ T^16 + n ≤ height Z := by
    induction n with
    | zero => exact ⟨X,v,by simpa using l⟩
    | succ n ih =>
      obtain ⟨Y,v₁,m⟩ := ih
      obtain ⟨Z,z,t⟩ := next p v₁ (by omega)
      exact ⟨Z,z,by omega⟩
  intro h
  obtain ⟨c,w⟩ := (h.image height).bddAbove
  obtain ⟨Z,k,m⟩ := g (c.natAbs+1)
  have r : height Z ≤ c := w ⟨Z,k,rfl⟩
  have a := show 0 ≤ T^16 by positivity
  omega

open Fork Plumb

def row (u v : ℤ) :=
  {X : ℚ | Point (Rafter.left (A u v) (C v))
    (Rafter.right (A u v) (B u v) (C v) (D v)) X}

theorem member (p : 0 < x) (h : Ray u v z) (k : AP x u v z) : location x u v z ∈ row u v := by
  obtain ⟨Y,w⟩ := coordinate p h k
  refine ⟨Y,?_⟩
  unfold affine invI invJ at w
  unfold Rafter.left Rafter.right invI invJ
  push_cast
  linear_combination w

theorem necessary (p : 0 < x) (h : Ray u v z) (k : AP x u v z)
    (b : (128*u)^128 ≤ z) : (row u v).Infinite :=
  infinite (ready (shape h) (Rafter.check h)) (member p h k) (wide p h k b)

theorem small_den (p : 0 < x) (h : Ray u v z) (k : AP x u v z)
    (l : u ≤ 5) (b : 2^4096 ≤ z) : (row u v).Infinite := by
  apply necessary p h k
  have g := h.up
  calc
    _ ≤ ((2:ℤ)^10)^128 := by
      apply pow_le_pow_left₀ (by positivity)
      norm_num
      omega
    _ ≤ (2:ℤ)^4096 := by rw [← pow_mul];exact pow_le_pow_right₀ (by decide) (by decide)
    _ ≤ _ := b

end
end A366724.Timber
#print axioms A366724.Timber.infinite
#print axioms A366724.Timber.member
#print axioms A366724.Timber.necessary
#print axioms A366724.Timber.small_den
end
