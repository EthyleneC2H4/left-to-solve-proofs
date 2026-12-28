import VinePath
import BendBase
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Int.ModEq
import Mathlib.Data.ZMod.Basic

/- SpireForms -/
section
namespace A366724.Spire
open Finset 
noncomputable section

variable {a b c d r x y z e i j h k F G p q L : ℤ}

theorem quadratic (u v : ℤ) : (u+v)^2 ≤ 2*u^2+2*v^2 := by
  linarith only [sq_nonneg (u-v)]

theorem enclosed (l : 0 ≤ a) (u : 0 ≤ b) (t : a ≤ e) (v : b ≤ e) :
    (a-b)^2 ≤ e^2 := by
  have w := mul_nonneg (show 0 ≤ e+(a-b) by omega) (show 0 ≤ e-(a-b) by omega)
  linarith only [w]

theorem flank (w : 0 ≤ y) (s : y ≤ L)
    (f : p*L=F+G) (t : G^2 ≤ e^2) :
    p^2*y^2 ≤ 2*F^2+2*e^2 := by
  have k := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ w s 2) (sq_nonneg p)
  rw [← mul_pow p L,f] at k
  linarith only [k,quadratic F G,t]

theorem pair_size (w : 0 < r) (wp : 0 < y) (xp : 0 ≤ x) (zp : 0 ≤ z)
    (e₁ : (x-y)*(x+y)=F+a) (e₂ : (z-r*y)*(z+r*y)=r*(-F+b))
    (ta : a^2 ≤ e^2) (tb : b^2 ≤ e^2) :
    (x-y)^2*y^2 ≤ 2*F^2+2*e^2 ∧ (z-r*y)^2*y^2 ≤ 2*F^2+2*e^2 := by
  refine ⟨flank wp.le (by omega) e₁ ta,?_⟩
  have n : 0 ≤ r*y := by positivity
  have b₁ := flank (F:=r*(-F)) n (show r*y ≤ z+r*y by omega)
    (p:=z-r*y) (G:=r*b) (e:=r*e) (by rw [e₂,mul_add])
    (by rw [mul_pow,mul_pow];exact mul_le_mul_of_nonneg_left tb (sq_nonneg r))
  apply le_of_mul_le_mul_left _ (show 0 < r^2 by positivity)
  linarith only [b₁]

theorem curvature (wp : 0 < y) (g : 2 ≤ r)
    (v : 2*(r+1)*e ≤ y)
    (n : p+q ≠ 0)
    (k : |r*p^2+q^2+2*r*y*(p+q)| ≤ r*(r+1)*e) :
    3*r*y ≤ 2*(r*p^2+q^2) := by
  rw [abs_le] at k
  have h := mul_le_mul_of_nonneg_left v (by omega : 0 ≤ r)
  have z : 0 < r*y := by positivity
  by_cases b : p+q < 0
  · have s := mul_le_mul_of_nonneg_left (by omega : p+q ≤ -1) z.le
    linarith only [s,k,h]
  have s := mul_le_mul_of_nonneg_left (by omega : 1 ≤ p+q) z.le
  linarith only [s,k,h,z,mul_nonneg (by omega : 0 ≤ r) (sq_nonneg p),sq_nonneg q]

theorem cubic_bound (w : 2 ≤ r) (u : 0 < y)
    (m : 2*e ≤ y) (o : 0 ≤ e)
    (h : 3*r*y ≤ 2*(r*p^2+q^2))
    (v : p^2*y^2 ≤ 2*F^2+2*e^2) (t : q^2*y^2 ≤ 2*F^2+2*e^2) :
    y^3 ≤ 4*F^2 := by
  have a := mul_le_mul_of_nonneg_right h (sq_nonneg y)
  have b := mul_le_mul_of_nonneg_left v (by omega : 0 ≤ r)
  have c := mul_le_mul_of_nonneg_right w (show 0 ≤ F^2+e^2 by positivity)
  have g : y^3 ≤ 2*(F^2+e^2) := by
    apply le_of_mul_le_mul_left _ (show 0 < r by omega)
    linarith only [a,b,c,t]
  have k := pow_le_pow_left₀ (by omega : 0 ≤ 2*e) m 2
  have l : y^2 ≤ y^3 := pow_le_pow_right₀ (by omega) (by decide)
  linarith only [g,k,l]

end
end A366724.Spire
#print axioms A366724.Spire.quadratic
#print axioms A366724.Spire.flank
#print axioms A366724.Spire.pair_size
#print axioms A366724.Spire.curvature
#print axioms A366724.Spire.cubic_bound
end

/- SpireMeasure -/
section
namespace A366724.Spire
open Finset 
noncomputable section

variable {a b c d r x y z e i j h k F G p q L : ℤ}

theorem bend (wp : 0 < y) (w : 2 ≤ r) (o : 0 ≤ e)
    (v : 2*(r+1)*e ≤ y) (n : (x-y)+(z-r*y) ≠ 0)
    (e₁ : (x-y)*(x+y)=F+(j-r*i))
    (e₂ : (z-r*y)*(z+r*y)=r*(-F+(r*j-k)))
    (xp : 0 ≤ x) (zp : 0 ≤ z)
    (li : 0 ≤ i) (ui : i ≤ e) (lj : 0 ≤ j) (uj : j ≤ e)
    (lk : 0 ≤ k) (uk : k ≤ e) :
    y^3 ≤ 4*F^2 := by
  have h : 0 ≤ r := by omega
  have s : e ≤ r*e := le_mul_of_one_le_left o (by omega)
  have m : 2*(r*e) ≤ y := by linarith only [v,o]
  have w₁ := enclosed lj (mul_nonneg h li) (uj.trans s) (mul_le_mul_of_nonneg_left ui h)
  have w₂ := enclosed (mul_nonneg h lj) lk (mul_le_mul_of_nonneg_left uj h) (uk.trans s)
  obtain ⟨p,q⟩ := pair_size (by omega) wp xp zp e₁ e₂ w₁ w₂
  have t : |r*(x-y)^2+(z-r*y)^2+2*r*y*((x-y)+(z-r*y))| ≤ r*(r+1)*e := by
    rw [abs_le]
    constructor
    · linarith only [mul_nonneg (by positivity : 0 ≤ r*(r+1)) lj,
        mul_le_mul_of_nonneg_left ui (sq_nonneg r),mul_le_mul_of_nonneg_left uk h,
        congrArg (fun a ↦ r*a) e₁,e₂]
    have j₀ := mul_le_mul_of_nonneg_left uj (by positivity : 0 ≤ r*(r+1))
    linarith only [j₀,mul_nonneg (sq_nonneg r) li,mul_nonneg h lk,
      congrArg (fun a ↦ r*a) e₁,e₂]
  exact cubic_bound w wp m (mul_nonneg h o) (curvature wp w v n t) p q

theorem second_gap (h : 2 ≤ d) (pa : 0 ≤ a) (pb : 0 < b) (pc : 0 ≤ c)
    (o : 0 ≤ e) (v : 2*(d^2+1)*e ≤ b)
    (n : ¬d ∣ b)
    (r : d^2*x+z=(d^2+1)*y)
    (l : a^2 ≤ x) (u : x ≤ a^2+e)
    (m : b^2 ≤ y) (t : y ≤ b^2+e)
    (f : c^2 ≤ z) (g : z ≤ c^2+e) :
    b^3 ≤ 4*(d^2*x-y)^2 := by
  have k : 2 ≤ d^2 := by nlinarith
  apply bend (x:=d*a) (z:=d*c) (i:=x-a^2) (j:=y-b^2) (k:=z-c^2)
    pb k o v _ _ _ (by positivity) (by positivity) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega)
  · intro q
    exact n ⟨a+c-d*b,by linarith only [q]⟩
  · ring
  linear_combination d^2*r

theorem total_gap (p : 0 < b) (h : 0 ≤ y)
    (a : x^4 ≤ 2*y*b^2) (q : b^3 ≤ 4*(24*F)^2) :
    x^12 ≤ 42467328*y^3*F^4 := by
  have t := pow_le_pow_left₀ (by positivity) a 3
  have f := pow_le_pow_left₀ (by positivity) q 2
  linarith only [t,mul_le_mul_of_nonneg_left f (by positivity : 0 ≤ y^3)]

end
end A366724.Spire
#print axioms A366724.Spire.bend
#print axioms A366724.Spire.second_gap
#print axioms A366724.Spire.total_gap
end

/- SpireCosts -/
section
namespace A366724.Spire
open Finset 
noncomputable section

open Bend
variable {v i j l d m x K b c n t u₀ : ℕ} {u : ℕ → ℕ}

theorem maximum (p : 17 ≤ v) : 8*(v+1)^3*(err v)^2 ≤ 5^v := by
  induction v,p using Nat.le_induction with
  | base => decide
  | succ v l ih =>
    have h : 10*(v+1+1) ≤ 11*(v+1) := by omega
    have g : 4*err (v+1) ≤ 5*err v := by unfold err;nlinarith
    have r := Nat.mul_le_mul (Nat.pow_le_pow_left h 3) (Nat.pow_le_pow_left g 2)
    rw [pow_succ 5 v]
    linarith only [ih,r,Nat.zero_le ((v+1)^3*err v^2)]

theorem limit (b : 1000000 ≤ K) (p : 5^v ≤ K^2) :
    8*(v+1)^3*(err v)^2 ≤ K^2 := by
  rcases lt_or_ge v 17 with g|g
  · have a : v+1 ≤ 17 := by omega
    have h : err v ≤ err 16 := by unfold err;gcongr;omega
    have l := Nat.mul_le_mul (Nat.pow_le_pow_left a 3) (Nat.pow_le_pow_left h 2)
    have t := Nat.pow_le_pow_left b 2
    norm_num [err] at l
    norm_num [err]
    linarith only [l,t]
  exact (maximum g).trans p

theorem budget {Y L Z E : ℤ} (e : 1 ≤ E) (l : 1 ≤ L) (y : 0 < Y)
    (q : 8*L^3*E^2 ≤ Z^4) (t : Z^4 ≤ L*(Y^2+E)) :
    Z^4 ≤ 2*L*Y^2 ∧ 2*L*E ≤ Y := by
  have g : L*E ≤ L^3*E^2 := by
    exact mul_le_mul (show L ≤ L^3 by simpa using pow_le_pow_right₀ l (by decide : 1≤3))
      (show E ≤ E^2 by nlinarith) (by omega) (by positivity)
  have h : Z^4 ≤ 2*L*Y^2 := by linarith only [g,q,t,show 0 ≤ L*E by positivity]
  refine ⟨h,?_⟩
  have r : (2*L*E)^2 ≤ Y^2 := by
    apply le_of_mul_le_mul_left _ (show 0 < 2*L by positivity)
    linarith only [q,h]
  by_contra! n
  exact (pow_lt_pow_left₀ n y.le (by decide : 2≠0)).not_ge r

theorem pay (b : 1000000 ≤ K) (p : 5^v ≤ K^2) :
    8*((v:ℤ)+1)^3*((err v:ℤ)*K)^2 ≤ (K:ℤ)^4 := by
  have t : 8*((v:ℤ)+1)^3*(err v:ℤ)^2 ≤ (K:ℤ)^2 := by exact_mod_cast limit b p
  linarith only [mul_le_mul_of_nonneg_right t (sq_nonneg (K:ℤ))]

theorem pos (p : 3 ≤ n) : 0 < core n := by
  unfold core
  have t : (3:ℤ) ≤ n := by omega
  nlinarith

theorem samples (p : Cross.path v x m u) (hv : 3 ≤ v) (e : K=u (v+1)) (jv : j ≤ v+1) :
    core (u j)^2 ≤ (stamp (x+j*m):ℤ) ∧
      (stamp (x+j*m):ℤ) ≤ core (u j)^2+err v*(K:ℤ) := by
  have t := (Cross.path_mono p jv le_rfl).trans_eq e.symm
  obtain ⟨a,b⟩ := side hv (p j jv)
  exact ⟨a,b.trans (add_le_add_right (mul_le_mul_of_nonneg_left
    (by exact_mod_cast t : (u j:ℤ) ≤ K) (by positivity)) _)⟩

theorem input (p : Cross.path v x m u) (hv : 3 ≤ v) (e : K=u (v+1)) (jv : j ≤ v+1)
    (jp : 0 < j) (b : 1000000 ≤ K) (z : 5^v ≤ K^2) :
    (K:ℤ)^4 ≤ 2*(v+1:ℤ)*core (u j)^2 ∧ 2*(v+1:ℤ)*((err v:ℤ)*K) ≤ core (u j) := by
  have a := (box hv (p (v+1) le_rfl)).1
  rw [← e] at a
  have t := subscale (i:=v+1) (j:=j) (a:=1) (b:=v+1) (by nlinarith) (by omega) x m
  rw [one_mul] at t
  have u₀ : (K:ℤ)^4 ≤ (v+1:ℤ)*(stamp (x+j*m):ℤ) := by exact_mod_cast a.trans t
  have ep : 0 < err v := by unfold err;omega
  have kp : 0<K := by omega
  have es : 0 < (err v:ℤ)*K := by positivity
  apply budget (by omega) (by omega)
    (pos (hv.trans (Local.as_pos (p j jv)).2.1)) (pay b z)
  exact u₀.trans (mul_le_mul_of_nonneg_left (samples p hv e jv).2 (by positivity))

end
end A366724.Spire
#print axioms A366724.Spire.maximum
#print axioms A366724.Spire.limit
#print axioms A366724.Spire.budget
#print axioms A366724.Spire.input
end

/- SpireBarrier -/
section
namespace A366724.Spire
open Finset 
noncomputable section

open Bend
variable {v i j l d m x K b c n t u₀ : ℕ} {u : ℕ → ℕ}

def clean (d : ℕ) := ∀ b : ℕ, ¬(d:ℤ) ∣ core b

theorem clean_even (h : 2 ∣ d) : clean d := by
  intro b g
  have l : (2:ℤ) ∣ core b := (show (2:ℤ) ∣ d by exact_mod_cast h).trans g
  obtain ⟨i,q⟩ := parity b
  omega

theorem clean_three (h : 3 ∣ d) : clean d := by
  intro b g
  have l : (3:ℤ) ∣ core b := (show (3:ℤ) ∣ d by exact_mod_cast h).trans g
  have t : (core b:ZMod 3)=0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mpr l
  have u : ∀ j : Fin 3, (j.val:ZMod 3)^2+j.val-7 ≠ 0 := by decide +kernel
  have r := u ⟨_,(b:ZMod 3).val_lt⟩
  rw [ZMod.natCast_zmod_val] at r
  apply r
  unfold core at t
  push_cast at t
  exact t

def diff (x m d i l : ℕ) : ℤ :=
  ((d:ℤ)^2-1)*(x+i*(m:ℤ)+1)-l*(m:ℤ)

def away (v x m K : ℕ) := ∀ i l d : ℕ, 1 ≤ l → 2 ≤ d → clean d →
    i+(1+d^2)*l ≤ v+1 →
    (K:ℤ)^12 ≤ 42467328*((v:ℤ)+1)^3*diff x m d i l^4

theorem escape (h : 3 ≤ v) (p : Cross.path v x m u)
    (e : K=u (v+1)) (b : 1000000 ≤ K) (z : 5^v ≤ K^2) : away v x m K := by
  intro i l d l₀ d₀ t q
  have w : 1+d^2 ≤ (1+d^2)*l := Nat.le_mul_of_pos_right _ l₀
  have a : i+l ≤ v+1 := by nlinarith
  obtain ⟨f,r⟩ := input p h e a (by omega) b z
  have g {j : ℕ} (u₁ : j ≤ v+1) : 0 < core (u j) :=
    pos (h.trans (Local.as_pos (p j u₁)).2.1)
  apply total_gap (g a) (by omega) f
  have l₁ := samples p h e (by omega : i ≤ v+1)
  have l₂ := samples p h e a
  have l₃ := samples p h e q
  have c : (d:ℤ)^2 ≤ v := by exact_mod_cast (show d^2 ≤ v by omega)
  have t₁ : 0 < (err v:ℤ)*K := by
    have ef : 0 < err v := by unfold err;omega
    have kp : 0<K := by omega
    positivity
  have t₂ : 2*((d:ℤ)^2+1)*((err v:ℤ)*K) ≤ core (u (i+l)) :=
    le_trans (mul_le_mul_of_nonneg_right (by linarith only [c]) t₁.le) r
  have t₃ : (d:ℤ)^2*(stamp (x+i*m):ℤ)+stamp (x+(i+(1+d^2)*l)*m)=
      ((d:ℤ)^2+1)*(stamp (x+(i+l)*m):ℤ) := by
    unfold stamp
    push_cast
    ring
  rw [show 24*diff x m d i l=(d:ℤ)^2*(stamp (x+i*m):ℤ)-stamp (x+(i+l)*m) by
    unfold diff stamp;push_cast;ring]
  exact second_gap (by omega : 2 ≤ (d:ℤ)) (g (by omega : i ≤ v+1)).le (g a) (g q).le
    t₁.le t₂ (t _) t₃ l₁.1 l₁.2 l₂.1 l₂.2 l₃.1 l₃.2

end
end A366724.Spire
#print axioms A366724.Spire.clean_even
#print axioms A366724.Spire.clean_three
#print axioms A366724.Spire.escape
end
