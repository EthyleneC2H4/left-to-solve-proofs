import Circle
namespace A366724.RowTest
open Local

variable {k j l m u L : ℕ} {rev : Bool}

def stride (k : ℕ) (rev : Bool) (j : ℕ) : ℕ :=
  if rev then j else k+1-j

theorem stride_dvd (g : Grid k m rev L) (hm : 1 ≤ m)
    (hj : 2 ≤ j) (jk : j < k) (le : Local.span k (j+1) ≤ L)
    (b : 2*m ≤ j*(k+1-j)) : stride k rev j ∣ m := by
  have lo : Local.span k j ≤ L := (Local.span_mono k (Nat.le_succ j)).trans le
  let t := L-Local.span k j
  let y := Local.span k j+t%m
  have e : L=y+m*(t/m) := by
    have h := Nat.mod_add_div t m
    unfold y
    unfold t at *
    omega
  have a : Local.span k j ≤ y := Nat.le_add_right _ _
  have c : y+m ≤ Local.span k (j+1) := by
    have := Nat.mod_lt t hm
    rw [span_step]
    unfold y
    omega
  have d := Local.span_ge_k (k:=k) hj
  have pc : y ≡ L [MOD m] :=
    (Nat.modEq_iff_dvd' (by omega)).mpr ⟨t/m,by omega⟩
  have qc : y+m ≡ L [MOD m] := by
    exact (Nat.modEq_iff_dvd' (by omega)).mpr ⟨t/m-1,by rw [Nat.mul_sub,mul_one];omega⟩
  have f : Seen k rev j y :=
    ⟨hj,jk,a,by omega,g y (by omega) (by omega) pc⟩
  have h : Seen k rev j (y+m) :=
    ⟨hj,jk,by omega,c,g (y+m) (by omega) (by omega) qc⟩
  have top := seen_cap h
  obtain ⟨r,_,pr⟩ := seen_hit f
  obtain ⟨s,_,ps⟩ := seen_hit h
  cases rev
  · simp only [row,orient,stride,Bool.false_eq_true,↓reduceIte] at pr ps ⊢
    exact ⟨s-r,by rw [mul_comm, Nat.sub_mul]; omega⟩
  simp only [row,orient,stride,↓reduceIte] at pr ps ⊢
  rw [show k+1-(k+1-j)=j by omega] at pr ps
  exact ⟨r-s,by rw [mul_comm,Nat.sub_mul];omega⟩

def base (k : ℕ) (rev : Bool) (j : ℕ) := if rev then j else k-1-j

theorem wide (g : Grid k m rev L) (hm : 1 ≤ m)
    (hj : 2 ≤ j) (jk : j+2 < k)
    (b : 2*m ≤ j*(k-1-j)) (c : 2*m < (base k rev j)^3) :
    L < Local.span k (j+3) := by
  by_contra! le
  have dv (i : ℕ) (a : j ≤ i) (z : i ≤ j+2) : stride k rev i ∣ m :=
    stride_dvd g hm (by omega) (by omega)
      ((Local.span_mono k (show i+1 ≤ j+3 by omega)).trans le)
      (b.trans (Nat.mul_le_mul a (by omega)))
  have r := dv j le_rfl (by omega)
  have s := dv (j+1) (by omega) (by omega)
  have q := dv (j+2) (by omega) le_rfl
  cases rev
  · simp only [stride,base,Bool.false_eq_true,↓reduceIte] at r s q c
    rw [show k+1-(j+2)=k-1-j by omega] at q
    rw [show k+1-(j+1)=k-1-j+1 by omega] at s
    rw [show k+1-j=k-1-j+2 by omega] at r
    exact three_divisors hm c q s r
  exact three_divisors hm c r s q

inductive Ruler where
  | full
  | broad (j : ℕ)
  | frames (C : ℕ) (w : Frame) (ws : List Frame)

namespace Ruler
def limit (k : ℕ) : Ruler → ℕ
  | full => area k (k+1)+1
  | broad j => area k (j+3)
  | frames C _ _ => C

def ok (k : ℕ) (rev : Bool) (l u : ℕ) : Ruler → Bool
  | full => true
  | broad j => decide (2 ≤ j ∧ j+2 < k ∧ 2*u ≤ j*(k-1-j) ∧ 2*u < (base k rev j)^3)
  | frames C w ws => march k rev l u C w w ws

theorem bound {a : Ruler} (h : a.ok k rev l u)
    (g : Grid k m rev L) (top : L ≤ Local.span k (k+1))
    (hm : 1 ≤ m) (lm : l ≤ m) (mu : m ≤ u) :
    L < a.limit k := by
  cases a with
  | full => rw [limit,area_eq le_rfl];omega
  | broad j =>
    rw [ok,decide_eq_true_eq] at h
    obtain ⟨a,b,c,d⟩ := h
    rw [limit,area_eq (by omega)]
    exact wide g hm a b (by omega) (by omega)
  | frames C w ws => exact circle g hm lm mu h
end Ruler
end A366724.RowTest
#print axioms A366724.RowTest.Ruler.bound
