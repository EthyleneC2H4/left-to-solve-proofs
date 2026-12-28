import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/- AuraFilter -/
section
namespace A366724.Aura
open Finset 
noncomputable section

variable {d n k j r i l a b m v x K : ℕ} {w y z t : ℝ} {u : ℕ → ℕ}

def tailF {R : Type} (f : ℕ → R) (i : ℕ) := f (i+1)

def comb {R : Type} [CommRing R] (c : R) : ℕ → (ℕ → R) → R
  | 0, f => f 1-c*f 0
  | n+1, f => c^(2*n+1)*comb c n (tailF f)-comb c n f

section
variable {R : Type} [CommRing R] (c a : R) (f g : ℕ → R)

theorem comb_sub (n : ℕ) :
    comb c n (fun i ↦ f i-g i)=comb c n f-comb c n g := by
  induction n generalizing f g with
  | zero => rw [comb,comb,comb];ring
  | succ n ih =>
    rw [comb,comb,comb]
    rw [show tailF (fun i ↦ f i-g i)=fun i ↦ tailF f i-tailF g i from rfl,
      ih,ih]
    ring

theorem comb_mul (n : ℕ) :
    comb c n (fun i ↦ a*f i)=a*comb c n f := by
  induction n generalizing f with
  | zero => rw [comb,comb];ring
  | succ n ih =>
    rw [comb,comb]
    rw [show tailF (fun i ↦ a*f i)=fun i ↦ a*tailF f i from rfl,ih,ih]
    ring

end

theorem comb_cast (f : ℕ → ℤ) (n : ℕ) :
    comb (d:ℝ) n (fun i ↦ (f i:ℝ))=(comb (d:ℤ) n f:ℤ) := by
  induction n generalizing f with
  | zero => simp only [comb,Int.cast_sub,Int.cast_mul,Int.cast_natCast]
  | succ n ih =>
    rw [comb,comb]
    push_cast
    rw [show tailF (fun i ↦ (f i:ℝ))=fun i ↦ ((tailF f i:ℤ):ℝ) from rfl,ih,ih]

theorem stays (n : ℕ) (f : ℕ → ℤ) (h : (d:ℤ) ∣ comb (d:ℤ) n f) :
    (d:ℤ) ∣ f 1 := by
  induction n with
  | zero =>
    rw [comb] at h
    exact (dvd_sub_left (dvd_mul_right _ _)).mp h
  | succ n ih =>
    apply ih
    rw [comb] at h
    exact (dvd_sub_right (dvd_mul_of_dvd_left (dvd_pow_self (d:ℤ) (by omega : 2*n+1 ≠ 0)) _)).mp h

def toll (d : ℕ) : ℕ → ℕ
  | 0 => 1+d
  | n+1 => (d^(2*n+1)+1)*toll d n

theorem toll_pos (d n : ℕ) : 0 < toll d n := by
  induction n with
  | zero => simp [toll]
  | succ n ih => rw [toll];positivity

theorem bound (d : ℕ) (f : ℕ → ℝ) (h : ∀ i ≤ n+1, |f i| ≤ y) :
    |comb (d:ℝ) n f| ≤ toll d n*y := by
  induction n generalizing f with
  | zero =>
    rw [comb,toll]
    push_cast
    refine (abs_sub _ _).trans ?_
    rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) d),add_mul,one_mul]
    exact add_le_add (h 1 (by decide)) (mul_le_mul_of_nonneg_left (h 0 (by decide)) (by positivity))
  | succ n ih =>
    rw [comb,toll]
    push_cast
    refine (abs_sub _ _).trans ?_
    rw [abs_mul,abs_of_nonneg (by positivity : 0 ≤ (d:ℝ)^(2*n+1)),mul_assoc,add_mul,one_mul]
    exact add_le_add (mul_le_mul_of_nonneg_left (ih _ (fun i l ↦ h (i+1) (by omega)))
      (by positivity)) (ih _ (fun i l ↦ h i (by omega)))

end
end A366724.Aura
#print axioms A366724.Aura.comb_sub
#print axioms A366724.Aura.comb_mul
#print axioms A366724.Aura.comb_cast
#print axioms A366724.Aura.stays
#print axioms A366724.Aura.bound
end

/- AuraBasis -/
section
namespace A366724.Aura
open Finset 
noncomputable section

variable {d n k j r i l a b m v x K : ℕ} {w y z t : ℝ} {u : ℕ → ℕ}

def node (d w : ℝ) (i : ℕ) := w/(d^i)^2
def basis (d w : ℝ) (k i : ℕ) := d^i*node d w i^k

theorem vanishes {D : ℝ} (h : 1 ≤ D) (e : k ≤ n) :
    comb D n (basis D w k)=0 := by
  have t : D≠0 := by linarith
  induction n generalizing w with
  | zero =>
    rw [show k=0 by omega]
    simp [comb,basis]
  | succ n ih =>
    rw [comb]
    rcases eq_or_lt_of_le e with f|f
    · have a : (fun i ↦ D^(2*n+1)*tailF (basis D w k) i)=basis D w k := by
        funext i
        rw [f]
        unfold tailF basis node
        rw [pow_succ D i,mul_pow,← div_div,div_pow (w/(D^i)^2),← pow_mul D 2]
        rw [show 2*(n+1)=2*n+1+1 by omega,pow_succ D (2*n+1)]
        field_simp
      rw [← comb_mul,a,sub_self]
    have g : tailF (basis D w k)=fun i ↦ D*basis D (w/D^2) k i := by
      funext i
      unfold tailF basis node
      rw [pow_succ D i,mul_pow,mul_comm ((D^i)^2),← div_div]
      ring
    rw [g,comb_mul,ih (by omega),ih (by omega),mul_zero,mul_zero,sub_zero]

def moment (d w : ℝ) (f : ℕ → ℝ) (k j i : ℕ) :=
  d^i*(node d w i)^k*(f i)^j

def expansion (d w : ℝ) (f : ℕ → ℝ) :=
  ∀ i : ℕ, 0 ≤ 1+f i ∧ (1+f i)^2=1+node d w i

theorem small {D : ℝ} {f : ℕ → ℝ} (p : expansion D w f) (i : ℕ) :
    |f i| ≤ |node D w i| := by
  obtain ⟨a,b⟩ := p i
  have h : node D w i=(2+f i)*f i := by linarith only [b]
  rw [h,abs_mul]
  apply le_mul_of_one_le_left (abs_nonneg _)
  exact le_trans (by linarith only [a]) (le_abs_self _)

theorem tail_bound {D : ℝ} {f : ℕ → ℝ} (h : 1 ≤ D)
    (p : expansion D w f) (e : k+j=n+1) (i : ℕ) :
    |moment D w f k j i| ≤ |w|^(n+1) := by
  have l : 1 ≤ D^i := one_le_pow₀ h
  have v : 0 < D^i := by linarith
  unfold moment
  rw [abs_mul,abs_mul,abs_of_pos v,abs_pow,abs_pow]
  calc
    _ ≤ D^i*|node D w i|^k*|node D w i|^j := 
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) (small p i) j) (by positivity)
    _ = D^i*|node D w i|^(n+1) := by rw [mul_assoc,← pow_add,e]
    _ ≤ _ := by
      rw [node,abs_div,abs_of_pos (by positivity : 0 < (D^i)^2),div_pow,
        ← mul_div_assoc,div_le_iff₀ (by positivity),mul_comm (D^i)]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      rw [← pow_mul]
      exact le_self_pow₀ l (by omega)

end
end A366724.Aura
#print axioms A366724.Aura.vanishes
#print axioms A366724.Aura.small
#print axioms A366724.Aura.tail_bound
end

/- AuraMoment -/
section
namespace A366724.Aura
open Finset 
noncomputable section

variable {d n k j r i l a b m v x K : ℕ} {w y z t : ℝ} {u : ℕ → ℕ}

variable {f : ℕ → ℝ}

theorem twice (p : expansion y w f) (k j : ℕ) :
    (fun i ↦ 2*moment y w f k (j+1) i)=
    fun i ↦ moment y w f (k+1) j i-moment y w f k (j+2) i := by
  funext i
  unfold moment
  have a := (p i).2
  linear_combination y^i*node y w i^k*f i^j*a

theorem control (h : 1 ≤ d) (p : expansion d w f) (n k j : ℕ) (e : k+j ≤ n+1) :
    |comb (d:ℝ) n (moment d w f k j)| ≤ (toll d n:ℝ)*|w|^(n+1) := by
  have z : (1:ℝ) ≤ d := by exact_mod_cast h
  rcases eq_or_lt_of_le e with a|a
  · exact bound _ _ (fun i _ ↦ tail_bound z p a i)
  cases j with
  | zero =>
    have r : moment d w f k 0=basis d w k := by funext i;simp [moment,basis]
    rw [r,vanishes z (by omega),abs_zero]
    positivity
  | succ j =>
    have a₁ := control h p n (k+1) j (by omega)
    have a₂ := control h p n k (j+2) (by omega)
    have u := abs_sub (comb (d:ℝ) n (moment d w f (k+1) j))
      (comb (d:ℝ) n (moment d w f k (j+2)))
    rw [← comb_sub,← twice p,comb_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)] at u
    linarith only [u,a₁,a₂]
termination_by (n+1-(k+j),j)
decreasing_by all_goals omega

theorem exact_root (h : 1 ≤ d) (p : expansion d w f) (a : 0 ≤ y) :
    |comb (d:ℝ) n (fun i ↦ y*((d:ℝ)^i*(1+f i)))| ≤
      (toll d n:ℝ)*y*|w|^(n+1) := by
  have r : (fun i ↦ (d:ℝ)^i*(1+f i))=fun i ↦
      moment d w f 0 1 i - (-1)*basis d w 0 i := by
    funext i;simp only [moment,basis,pow_zero,pow_one];ring
  rw [comb_mul,r,comb_sub,comb_mul,vanishes (by exact_mod_cast h) (Nat.zero_le _),
    mul_zero,sub_zero,abs_mul,abs_of_nonneg a]
  rw [mul_comm (toll d n:ℝ),mul_assoc]
  exact mul_le_mul_of_nonneg_left (control h p n 0 1 (by omega)) a

end
end A366724.Aura
#print axioms A366724.Aura.twice
#print axioms A366724.Aura.control
#print axioms A366724.Aura.exact_root
end

/- AuraBridge -/
section
namespace A366724.Aura
open Finset 
noncomputable section

variable {d n k j r i l a b m v x K : ℕ} {w y z t : ℝ} {u : ℕ → ℕ}

variable {F : ℕ → ℝ} {g : ℕ → ℤ} {D E : ℝ}

theorem center (hd : 1 ≤ d) (hy : 0 < y) (p : ∀ i, 0 ≤ F i)
    (e : ∀ i, F i^2=y^2*((d:ℝ)^i)^2+D) :
    |comb (d:ℝ) n F| ≤ toll d n*y*(|D|/y^2)^(n+1) := by
  let f (i : ℕ) := F i/(y*(d:ℝ)^i)-1
  have pos : 0 < (d:ℝ) := by exact_mod_cast hd
  have eq (i : ℕ) : 1+f i=F i/(y*(d:ℝ)^i) := by unfold f;ring
  have t : expansion d (D/y^2) f := by
    intro i
    rw [eq]
    refine ⟨div_nonneg (p _) (by positivity),?_⟩
    rw [div_pow,e,node]
    field_simp
  have l := exact_root (n:=n) hd t hy.le
  rw [abs_div,abs_of_nonneg (sq_nonneg y)] at l
  have m : (fun i : ℕ ↦ y*((d:ℝ)^i*(1+f i)))=F := by
    funext i
    rw [eq,← mul_assoc]
    field_simp
  rwa [m] at l

theorem lower (hd : 1 ≤ d) (p : 0 ≤ z)
    (e : z^2=y^2*((d:ℝ)^i)^2+D) (s : 2*|D| ≤ y^2) : y ≤ 2*z := by
  have m : 1 ≤ ((d:ℝ)^i)^2 := one_le_pow₀ (one_le_pow₀ (by exact_mod_cast hd))
  have h := mul_le_mul_of_nonneg_left m (sq_nonneg y)
  by_contra! t
  have k := pow_lt_pow_left₀ t (by positivity) (by decide : 2 ≠ 0)
  linarith only [k,s,h,e,neg_le_abs D,sq_nonneg z]

theorem cost_bound (hy : 0 < y) (p : 0 ≤ z) (t : y ≤ 2*z) (a : 0 ≤ w)
    (b : w^2 ≤ z^2) (c : z^2 ≤ w^2+E) : |z-w| ≤ 2*E/y := by
  have l : w ≤ z := le_of_pow_le_pow_left₀ (by decide : 2≠0) p b
  rw [abs_of_nonneg (sub_nonneg.mpr l),le_div_iff₀ hy]
  linarith only [mul_le_mul_of_nonneg_left t (sub_nonneg.mpr l),
    mul_nonneg a (sub_nonneg.mpr l),c]

theorem nonzero (n : ℕ) (h : ¬(d:ℤ) ∣ g 1) :
    (1:ℝ) ≤ |comb (d:ℝ) n (fun i ↦ (g i:ℝ))| := by
  have t : comb (d:ℤ) n g ≠ 0 := fun c ↦ h (stays n g (by rw [c];exact dvd_zero _))
  have a : 1 ≤ |comb (d:ℤ) n g| := by have := abs_pos.mpr t;omega
  rw [comb_cast]
  exact_mod_cast a

theorem compare (hd : 1 ≤ d) (hy : 0 < y) (p : ∀ i, 0 ≤ F i)
    (e : ∀ i, F i^2=y^2*((d:ℝ)^i)^2+D)
    (h : ¬(d:ℤ) ∣ g 1) (s : 2*|D| ≤ y^2)
    (a : ∀ i ≤ n+1, 0 ≤ (g i:ℝ) ∧ (g i:ℝ)^2 ≤ F i^2 ∧ F i^2 ≤ (g i:ℝ)^2+E) :
    1 ≤ toll d n*y*(|D|/y^2)^(n+1)+toll d n*(2*E/y) := by
  let u (i : ℕ) := (g i:ℝ)
  have f : ∀ i ≤ n+1, |F i-u i| ≤ 2*E/y := by
    intro i l
    obtain ⟨v,b,c⟩ := a i l
    exact cost_bound hy (p i) (lower hd (p i) (e i) s) v b c
  have t := bound d _ f
  rw [comb_sub] at t
  have m := abs_sub (comb (d:ℝ) n F) (comb (d:ℝ) n F-comb (d:ℝ) n u)
  rw [sub_sub_cancel] at m
  exact (nonzero n h).trans (m.trans (add_le_add (center hd hy p e) t))

end
end A366724.Aura
#print axioms A366724.Aura.center
#print axioms A366724.Aura.lower
#print axioms A366724.Aura.cost_bound
#print axioms A366724.Aura.nonzero
#print axioms A366724.Aura.compare
end

/- AuraGrowth -/
section
namespace A366724.Aura
open Finset 
noncomputable section

variable {d n k j r i l a b m v x K : ℕ} {w y z t : ℝ} {u : ℕ → ℕ}

variable {L C X E D : ℝ}

theorem fork (hy : 0 < y)
    (h : 1 ≤ C*y*(|D|/y^2)^(n+1)+C*(2*E/y)) :
    y ≤ 4*C*E ∨ y^(2*n+1) ≤ 2*C*|D|^(n+1) := by
  by_cases e : 1 ≤ 2*(C*(2*E/y))
  · left
    rw [← mul_div_assoc,← mul_div_assoc,le_div_iff₀ hy] at e
    linarith only [e]
  right
  have k : 1 ≤ 2*(C*y*(|D|/y^2)^(n+1)) := by linarith only [h,e]
  rw [div_pow,← mul_div_assoc,← mul_div_assoc,le_div_iff₀ (by positivity),
    ← pow_mul,show 2*(n+1)=2*n+1+1 by omega,pow_succ y (2*n+1)] at k
  apply le_of_mul_le_mul_right _ hy
  linarith only [k]

theorem distant (hp : 1 ≤ X) (l : 1 ≤ L) (c : 1 ≤ C)
    (h : X^4 ≤ L*(y^2+|D|)) (f : y^2 ≤ 2*|D|) :
    X^(4*n+2) ≤ (4*L)^(2*n+2)*2*C*|D|^(n+1) := by
  have ll : 0 < L := by linarith
  have a : X^4 ≤ 4*L*|D| := by
    linarith only [h,mul_le_mul_of_nonneg_left f ll.le,mul_nonneg ll.le (abs_nonneg D)]
  have b := pow_le_pow_left₀ (by positivity) a (n+1)
  rw [← pow_mul,mul_pow (4*L)] at b
  apply le_trans (pow_le_pow_right₀ hp (by omega : 4*n+2 ≤ 4*(n+1)))
  apply b.trans
  refine mul_le_mul_of_nonneg_right ?_ (by positivity)
  have q := pow_le_pow_right₀ (show 1 ≤ 4*L by linarith) (show n+1 ≤ 2*n+2 by omega)
  have j : 1 ≤ 2*C := by linarith only [c]
  exact q.trans (by rw [mul_assoc];exact le_mul_of_one_le_right (by positivity) j)

theorem near (hp : 1 ≤ X) (l : 1 ≤ L) (hy : 0 < y)
    (h : X^4 ≤ L*(y^2+|D|)) (f : 2*|D| ≤ y^2)
    (u : 1 ≤ C*y*(|D|/y^2)^(n+1)+C*(2*(E*X)/y)) :
    X ≤ 8*L*C*E ∨ X^(4*n+2) ≤ (4*L)^(2*n+2)*2*C*|D|^(n+1) := by
  have v : X^2 ≤ 2*L*y := by
    by_contra! z
    have w := pow_lt_pow_left₀ z (by positivity) (by decide : 2≠0)
    linarith only [h,w,mul_le_mul_of_nonneg_left f (by positivity : 0 ≤ L),
      mul_le_mul_of_nonneg_right (show L ≤ L^2 by nlinarith) (sq_nonneg y),
      mul_nonneg (by positivity : 0 ≤ L) (sq_nonneg y)]
  rcases fork hy u with e|e
  · left
    apply le_of_mul_le_mul_right _ (by positivity : 0 < X)
    linarith only [v,mul_le_mul_of_nonneg_left e (by positivity : 0 ≤ L)]
  right
  have z := pow_le_pow_left₀ (by positivity) v (2*n+1)
  rw [← pow_mul,mul_pow,show 2*(2*n+1)=4*n+2 by omega] at z
  have g : (2*L)^(2*n+1) ≤ (4*L)^(2*n+2) :=
    (pow_le_pow_left₀ (by positivity) (by linarith only [l] : 2*L ≤ 4*L) (2*n+1)).trans
      (pow_le_pow_right₀ (by linarith only [l]) (by omega))
  refine z.trans ?_
  rw [show (4*L)^(2*n+2)*2*C*|D|^(n+1)=
    (4*L)^(2*n+2)*(2*C*|D|^(n+1)) by ring]
  exact mul_le_mul g e (by positivity) (by positivity)

end
end A366724.Aura
#print axioms A366724.Aura.fork
#print axioms A366724.Aura.distant
#print axioms A366724.Aura.near
end
