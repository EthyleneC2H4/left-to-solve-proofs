import DyadicFour
import LadUniform
import TrioPath
import NormPath
namespace A366724.Dyadic
open Trio
variable {v K k s m x i : ℕ} {a b c H R E u w y : ℤ} {p : ℕ → ℕ}

def square (k : ℕ) := 4*Bend.core k
def excess (d k : ℕ) := (date d:ℤ)-square k^2
def fee (v K : ℕ) : ℤ := 16*(Bend.err v:ℤ)*K
def slope (m s : ℕ) : ℤ := 384*(s:ℤ)*m

theorem square_eq (k : ℕ) : square k=(mid k:ℤ)^2-29 := by
  unfold square mid Bend.core
  push_cast
  ring

theorem block (hv : 3 ≤ v) (f : Cross.located v x k) (e : k ≤ K) :
    0 ≤ excess x k ∧ excess x k ≤ fee v K := by
  obtain ⟨a,b⟩ := Bend.side hv f
  have l : (date x:ℤ)=16*(Bend.stamp x:ℤ) := by unfold date Bend.stamp;push_cast;ring
  unfold excess square fee
  rw [l]
  have q : (k:ℤ) ≤ K := by exact_mod_cast e
  have g := mul_le_mul_of_nonneg_left q (Int.natCast_nonneg (Bend.err v))
  constructor <;> linarith only [a,b,g]

theorem center_size (big : 2048 ≤ K) (top : k ≤ K) (lo : K^4 < 16*(k+2)^4) :
    (K:ℤ)^2 ≤ 2*square k ∧ square k ≤ 5*(K:ℤ)^2 := by
  have l : K < 2*(k+2) := by
    by_contra! h
    have f := Nat.pow_le_pow_left h 4
    rw [mul_pow] at f
    exact lo.not_ge f
  have y : (K:ℤ) ≤ 2*(k:ℤ)+4 := by omega
  have z : (k:ℤ) ≤ K := by omega
  have e : (10:ℤ) ≤ k := by omega
  have g := pow_le_pow_left₀ (Int.natCast_nonneg K) y 2
  have j := pow_le_pow_left₀ (Int.natCast_nonneg k) z 2
  have p := mul_nonneg (show (0:ℤ) ≤ k-10 by omega) (Int.natCast_nonneg k)
  unfold square Bend.core
  constructor <;> linarith only [g,j,e,p]

theorem sample (hv : 3 ≤ v) (path : Cross.path v x m p) (last : K=p (v+1))
    (big : 2048 ≤ K) (wide : v+1 ≤ 16*s) (pos : 1 ≤ i) (stop : i*s ≤ v+1) :
    Point K (date x) (fee v K) ((i:ℤ)*slope m s)
      (square (p (i*s))) (excess (x+i*s*m) (p (i*s))) := by
  have grow : s ≤ i*s := by simpa using Nat.mul_le_mul_right s pos
  have y : p (i*s) ≤ K := (Cross.path_mono path stop le_rfl).trans_eq last.symm
  have q := Bend.compare hv path last stop (by decide : 1 ≤ 1) (by decide : 1 ≤ 16)
    (by omega)
  rw [one_mul] at q
  obtain ⟨f,g⟩ := center_size big y q
  obtain ⟨u,w⟩ := block hv (path _ stop) y
  refine ⟨f,g,?_,u,w⟩
  unfold slope excess date
  push_cast
  ring

theorem combine {A B C : ℕ}
    (q : Point (K:ℤ) R E H (square A) u)
    (j : Point (K:ℤ) R E (2*H) (square B) w)
    (l : Point (K:ℤ) R E (4*H) (square C) y) :
    Three K R E H (square A) (square B) (square C) u w y
      (2*square A-square C) ((mid A:ℤ)*mid C-square B) := by
  refine ⟨q,j,l,rfl,?_,?_,?_⟩
  · rw [square_eq A,square_eq C]
    ring
  · rw [add_comm,sub_add_cancel]
    positivity
  exact ⟨4*Bend.core A-2*Bend.core C,by unfold square;ring⟩

end A366724.Dyadic
#print axioms A366724.Dyadic.block
#print axioms A366724.Dyadic.sample
#print axioms A366724.Dyadic.combine
