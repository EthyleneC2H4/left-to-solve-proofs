import HorizonNorm
import Mathlib.Algebra.Polynomial.Degree.Domain

/-! A homogeneous layer with a possibly zero coefficient. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

variable {R : Type} [CommRing R] {p q : R[X]} {m n : ℕ} {a b : R}

/-- At most the indicated degree, with the indicated coefficient. -/
structure Layer (f : R[X]) (k : ℕ) (x : R) : Prop where
  le : f.natDegree ≤ k
  atK : f.coeff k = x

namespace Layer

theorem of_lt (v : p.natDegree < m) : Layer p m 0 :=
  ⟨v.le,coeff_eq_zero_of_natDegree_lt v⟩
theorem raise (h : Layer p m a) (v : m < n) : Layer p n 0 :=
  of_lt (h.le.trans_lt v)
theorem actual (v : p.natDegree ≤ m) : Layer p m (p.coeff m) := ⟨v,rfl⟩
theorem reindex (h : Layer p m a) (e : m=n) : Layer p n a := e ▸ h
theorem rep (h : Layer p m a) (e : a=b) : Layer p m b := e ▸ h
theorem zero (i : ℕ) : Layer (0:R[X]) i 0 := ⟨by simp,by simp⟩
theorem const (r : R) : Layer (C r) 0 r := ⟨by simp,by simp⟩
theorem monom (r : R) (k : ℕ) : Layer (C r*X^k) k r :=
  ⟨(natDegree_C_mul_le _ _).trans (natDegree_X_pow_le _),by simp⟩
theorem var [Nontrivial R] : Layer (X:R[X]) 1 1 := ⟨by simp,by simp⟩
theorem add (u : Layer p m a) (v : Layer q m b) : Layer (p+q) m (a+b) :=
  ⟨(natDegree_add_le _ _).trans (max_le u.le v.le),by rw [coeff_add,u.atK,v.atK]⟩
theorem sub (u : Layer p m a) (v : Layer q m b) : Layer (p-q) m (a-b) :=
  ⟨(natDegree_sub_le _ _).trans (max_le u.le v.le),by rw [coeff_sub,u.atK,v.atK]⟩
theorem mul (u : Layer p m a) (v : Layer q n b) : Layer (p*q) (m+n) (a*b) :=
  ⟨natDegree_mul_le.trans (Nat.add_le_add u.le v.le),
    by rw [coeff_mul_add_eq_of_natDegree_le u.le v.le,u.atK,v.atK]⟩
theorem sq (u : Layer p m a) : Layer (p^2) (m+m) (a^2) := by
  rw [pow_two,pow_two];exact u.mul u
theorem cmul (u : Layer p m a) (t : R) : Layer (C t*p) m (t*a) :=
  ((const t).mul u).reindex (zero_add m)
theorem down (h : Layer p (m+1) 0) : p.natDegree ≤ m := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro i hi
  rcases (Nat.succ_le_of_lt hi).eq_or_lt with z|z
  · rw [← z,h.atK]
  exact coeff_eq_zero_of_natDegree_lt (h.le.trans_lt z)
theorem full (u : Layer p m a) (e : a ≠ 0) : p.natDegree=m := by
  apply le_antisymm u.le
  exact le_natDegree_of_ne_zero (u.atK.symm ▸ e)
theorem ne (u : Layer p m a) (e : a ≠ 0) : p ≠ 0 := by
  intro w
  apply e
  rw [← u.atK,w,coeff_zero]

variable [IsDomain R]
theorem peel (u : Layer p m a) (e : a ≠ 0) (v : (p*q).natDegree ≤ m+n) :
    q.natDegree ≤ n := by
  by_cases w : q=0
  · simp [w]
  rw [natDegree_mul (u.ne e) w,u.full e] at v
  exact Nat.le_of_add_le_add_left v
theorem cancel (u : Layer p m a) (e : a ≠ 0) (v : Layer (p*q) (m+n) (a*b)) :
    Layer q n b := by
  have z := u.peel e v.le
  refine ⟨z,mul_left_cancel₀ e ?_⟩
  rw [← v.atK,coeff_mul_add_eq_of_natDegree_le u.le z,u.atK]

end Layer
end
end A366724.Horizon
#print axioms A366724.Horizon.Layer.cancel
